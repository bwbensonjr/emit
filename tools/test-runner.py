#!/usr/bin/env python3
"""Run explicit validation profiles in bounded, isolated workspaces."""

import argparse
import concurrent.futures
from contextlib import contextmanager
import ctypes
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import platform
import re
import resource
import shutil
import signal
import subprocess
import sys
import tempfile
import threading
import time

sys.dont_write_bytecode = True

ROOT = Path(__file__).resolve().parent.parent
PROFILES = ("dev", "full", "compat", "source", "units", "reference", "conformance")
QUIET = {"quiet", "q", "0"}
VERBOSE = {"verbose", "v", "2"}
SEED_TIMINGS = {"seed_setup_seconds": None, "seed_snapshot_seconds": None,
                "seed_git_seconds": None, "seed_build_seconds": None,
                "seed_setup_cpu": None, "seed_build_cpu": None}


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def narrate(message, error=False):
    if error or os.environ.get("EMIT_VERBOSITY", "default") not in QUIET:
        print("test: " + message, file=sys.stderr, flush=True)


def cpu_times():
    own = resource.getrusage(resource.RUSAGE_SELF)
    children = resource.getrusage(resource.RUSAGE_CHILDREN)
    return own.ru_utime + children.ru_utime, own.ru_stime + children.ru_stime


def cpu_elapsed(start):
    user, system = cpu_times()
    return {"user_seconds": round(user - start[0], 3),
            "system_seconds": round(system - start[1], 3)}


@contextmanager
def measure_seconds(report, name, cpu=None):
    start = time.monotonic()
    if cpu is not None:
        cpu_start = cpu_times()
    try:
        yield
    finally:
        report[name] = round(time.monotonic() - start, 3)
        if cpu is not None:
            report[cpu] = cpu_elapsed(cpu_start)


def validation_environment():
    # Inherited Git hook/worktree variables must not redirect private fixture
    # Git operations back into the developer's repository or index.
    return {key: value for key, value in os.environ.items()
            if not key.startswith("GIT_") and key not in
            {"DESTDIR", "MAKEFLAGS", "MFLAGS", "MAKEOVERRIDES"}}


def workspace_environment(environment, target):
    env = environment.copy()
    locations = {"HOME": "home", "XDG_CACHE_HOME": "cache", "XDG_CONFIG_HOME": "config",
                 "XDG_DATA_HOME": "data", "XDG_STATE_HOME": "state", "TMPDIR": "tmp"}
    for key, directory in locations.items():
        path = target / directory
        path.mkdir(parents=True, exist_ok=True)
        env[key] = str(path)
    env["TMP"] = env["TEMP"] = env["TMPDIR"]
    env["EMIT_CACHE"] = str(target / "emit-cache")
    env.setdefault("EMIT_JOBS", os.environ.get("EMIT_TEST_CHILD_JOBS", "1"))
    return env


def session_members(session):
    """Find same-user session members, including GNU timeout's other groups."""
    if sys.platform == "darwin":
        library = ctypes.CDLL("/usr/lib/libproc.dylib", use_errno=True)
        library.proc_listpids.argtypes = [ctypes.c_uint32, ctypes.c_uint32,
                                         ctypes.c_void_p, ctypes.c_int]
        library.proc_listpids.restype = ctypes.c_int
        # PROC_UID_ONLY = 4. proc_listpids returns bytes, not a PID count.
        capacity = 1024
        while True:
            buffer = (ctypes.c_int * capacity)()
            size = library.proc_listpids(4, os.getuid(), buffer, ctypes.sizeof(buffer))
            if size < 0:
                raise OSError(ctypes.get_errno(), "cannot enumerate validation processes")
            if size < ctypes.sizeof(buffer):
                pids = list(buffer)[:size // ctypes.sizeof(ctypes.c_int)]
                break
            capacity *= 2
    elif sys.platform.startswith("linux"):
        pids = [int(path.name) for path in Path("/proc").iterdir() if path.name.isdigit()]
    else:
        raise RuntimeError("validation process cleanup requires macOS or Linux")
    members = set()
    for pid in pids:
        if not pid:
            continue
        try:
            if os.getsid(pid) == session:
                members.add(pid)
        except (ProcessLookupError, PermissionError):
            # Other users' Linux processes may be inaccessible; own children
            # must remain discoverable, checked before any command is started.
            continue
    return members


def signal_session(session, number):
    if session == os.getsid(0):
        raise RuntimeError("refusing to signal the validation runner's own session")
    members = session_members(session)
    if number == signal.SIGKILL:
        # Freeze before killing: otherwise a shell/timeout can fork between the
        # inventory and signal, leaving an orphan in a different process group.
        stopped = set()
        while members - stopped:
            for pid in members - stopped:
                try:
                    os.kill(pid, signal.SIGSTOP)
                except ProcessLookupError:
                    pass
            stopped.update(members)
            members = session_members(session)
        members |= stopped
    for pid in members:
        try:
            # Recheck membership so a recycled PID never targets another job.
            if os.getsid(pid) == session:
                os.kill(pid, number)
        except ProcessLookupError:
            pass


def registry(path):
    data = json.loads(path.read_text())
    if data.get("schema") != 1 or not data.get("suites"):
        raise ValueError("empty or unsupported suite registry")
    ids = [suite["id"] for suite in data["suites"]]
    if len(ids) != len(set(ids)):
        raise ValueError("duplicate suite identifier")
    for suite in data["suites"]:
        if not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", suite["id"]):
            raise ValueError("unsafe suite identifier: " + suite["id"])
        if not suite.get("command") or not isinstance(suite["command"], list):
            raise ValueError("empty command: " + suite["id"])
    return data


def select(data, profile, names):
    by_id = {suite["id"]: suite for suite in data["suites"]}
    if names:
        unknown = sorted(set(names) - by_id.keys())
        if unknown:
            raise ValueError("unknown suite: " + ", ".join(unknown))
        # Named selection is deliberately independent of a profile.
        suites = [by_id[name] for name in dict.fromkeys(names)]
    else:
        suites = [s for s in data["suites"] if profile in s["profiles"]]
    if not suites:
        raise ValueError("selection is empty: " + profile)
    return suites


def durations(path):
    """Expected seconds per suite id, or None when the file does not exist.

    The file only orders the work (design D3 of expand-registration-and-ci-scheduling):
    a missing one means registry order. A malformed one is an error, so a broken file
    cannot quietly turn the schedule off."""
    try:
        text = path.read_text()
    except FileNotFoundError:
        return None
    try:
        data = json.loads(text)
    except json.JSONDecodeError as error:
        raise ValueError("malformed durations file " + str(path) + ": " + str(error))
    seconds = data.get("seconds") if isinstance(data, dict) else None
    if not isinstance(seconds, dict) or data.get("schema") != 1 or not all(
            isinstance(value, (int, float)) and not isinstance(value, bool) and value >= 0
            for value in seconds.values()):
        raise ValueError("malformed durations file " + str(path) +
                         ": expected schema 1 and non-negative seconds per suite")
    return seconds


def schedule(suites, seconds):
    """The order to start SUITES in: suites with no recorded duration first, then the
    rest longest first. The sort is stable, so ties and unrecorded suites keep registry
    order. Only start order changes: the selection and the report are untouched."""
    if seconds is None:
        return list(suites)
    return sorted(suites, key=lambda s: (s["id"] in seconds, -seconds.get(s["id"], 0)))


def regeneration_hint(root):
    """Read local hints without creating one or triggering regeneration."""
    try:
        result = subprocess.run(
            [sys.executable, "tools/source-fingerprint.py", "--status"], cwd=root,
            env={**os.environ, "EMIT_VERBOSITY": "quiet"},
            capture_output=True, text=True, timeout=30, check=True)
        hint = json.loads(result.stdout)
        if hint.get("status") not in {"matching", "missing", "mismatch"}:
            raise ValueError("invalid fingerprint status")
        for key in ("source_digest", "bootstrap_digest", "toolchain_digest"):
            value = hint.get(key, "")
            if len(value) != 64 or any(c not in "0123456789abcdef" for c in value):
                raise ValueError("invalid " + key)
        return hint
    except (OSError, ValueError, TypeError, AttributeError, subprocess.SubprocessError) as error:
        return {"status": "missing", "reason": str(error)}


def native_feedback(hint, native=True):
    """Never imply that native execution exercised unregenerated source edits."""
    matching = native and hint.get("status") == "matching"
    return {
        "label": ("current-source-regenerated" if matching else
                  "committed-bootstrap-only" if native else "not-native-validation"),
        "regeneration_status": hint.get("status", "missing"),
        "current_source_regenerated": bool(matching),
        "claim": ("native behavior of explicitly regenerated compiler inputs; not an independent source proof"
                  if matching else "native behavior of committed bootstrap artifacts only"
                  if native else "source/unit/reference proof, not a native regression claim"),
        "next_steps": ([] if matching or not native else [
            "bash tools/test.sh units", "make regen", "bash tools/test.sh source"]),
    }


def same_proof_inputs(left, right):
    keys = ("source_digest", "bootstrap_digest", "toolchain_digest")
    if not isinstance(left, dict) or not isinstance(right, dict):
        return False
    return all(left.get(key) and left.get(key) == right.get(key) for key in keys)


def verified_invocation_proofs(results, identity):
    """Only expose completed, hash-bound proofs from this invocation for reuse."""
    proofs = {}
    for result in results:
        proof = result.get("proof", {})
        if (isinstance(proof, dict)
                and proof.get("proof") in {"source-consistency", "independent-host-fixed-point"}
                and result.get("status") == "passed" and proof.get("status") == "passed"
                and same_proof_inputs(proof, identity)):
            proofs[proof["proof"]] = proof
    return proofs


def changed_selection(data, profile, names, policy):
    if names or profile != "dev" or not policy or policy["docs_only"]:
        return select(data, profile, names)
    categories = set(policy["categories"])
    if categories & {"unknown", "infrastructure", "release"}:
        return select(data, "full", [])
    suites = select(data, "dev", [])
    extra = {
        "runtime": {"fixnum-overflow-traps", "fixnum-tagging", "indexed-access-bounds", "catchable-errors-kinds",
                    "dynamic-extent-call-cc", "io-ports-eof-object", "printer-cycles-char-names-trap-delivery",
                    "source-load-interaction-host", "custom-writers", "process-execution"},
        "host": {"cli-interface-help-final-value", "installation-diagnostics", "llvm-toolchain-discovery",
                 "native-build-configuration", "installed-layout-libraries-support-files", "custom-writers",
                 "user-library-root", "package-manager"},
        "library": {"import-sets-and-portable-sources", "runtime-and-macro-library-composition",
                    "explicit-artifact-format", "explicit-artifact-reuse", "module-vertical-slice-repl",
                    "custom-writers"},
        "compiler": {"binding-contexts-and-local-macros", "reader-datum-parity-vector-consts-rendering",
                     "custom-writers"},
    }
    ids = {suite["id"] for suite in suites}
    ids.update(name for category in categories for name in extra.get(category, set()))
    return [suite for suite in data["suites"] if suite["id"] in ids]


def snapshot(root, destination):
    """Copy the current Git input set, not ignored caches or a frozen commit."""
    names = subprocess.check_output(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard", "-z"],
        cwd=root, env=validation_environment()).decode().split("\0")
    destination.mkdir()
    for name in sorted(set(names) - {""}):
        source = root / name
        if not source.exists() and not source.is_symlink():
            continue
        target = destination / name
        target.parent.mkdir(parents=True, exist_ok=True)
        if source.is_symlink():
            if Path(os.readlink(source)).is_absolute() or not source.resolve().is_relative_to(root.resolve()):
                raise ValueError("snapshot refuses external symlink: " + name)
            target.symlink_to(os.readlink(source))
        elif source.is_file():
            shutil.copy2(source, target)
    return destination


def initialize_git(work):
    # Some fixtures intentionally query Git. No user hooks, signing, or identity.
    for args in (["init", "-q"], ["add", "--all"],
                 ["-c", "user.name=Emit validation", "-c", "user.email=validation@invalid",
                  "-c", "commit.gpgsign=false", "commit", "-qm", "validation snapshot"]):
        subprocess.run(["git", "-c", "core.hooksPath=/dev/null", "-c", "gc.auto=0",
                        "-c", "maintenance.auto=false", *args], cwd=work,
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
                       env=validation_environment())


def tree_digest(root):
    digest = hashlib.sha256()
    for path in sorted(root.rglob("*")):
        if path.is_symlink():
            content = b"link\0" + os.readlink(path).encode()
        elif path.is_file():
            content = path.read_bytes()
        else:
            continue
        digest.update(str(path.relative_to(root)).encode() + b"\0" + content + b"\0")
    return digest.hexdigest()


def restore_directory_times(source, target):
    with os.scandir(source) as entries:
        for entry in entries:
            if entry.is_dir(follow_symlinks=False):
                restore_directory_times(entry.path, target / entry.name)
    metadata = os.stat(source)
    os.utime(target, ns=(metadata.st_atime_ns, metadata.st_mtime_ns))


def clone_workspace(seed, target):
    if sys.platform != "darwin":
        return False
    clonefile = getattr(ctypes.CDLL(None), "clonefile", None)
    if clonefile is None:
        return False
    clonefile.argtypes = (ctypes.c_char_p, ctypes.c_char_p, ctypes.c_uint32)
    clonefile.restype = ctypes.c_int
    # CLONE_NOFOLLOW preserves the seed's relative symlinks. The resulting tree
    # has private inodes and shared data blocks until a worker writes them.
    if clonefile(os.fsencode(seed), os.fsencode(target), 1) != 0:
        return False
    # Directory mtime reflects the clone's entry creation. Match the full-copy
    # path while leaving regular file and symlink metadata to clonefile.
    try:
        restore_directory_times(seed, target)
    except OSError:
        return False
    return True


def prepare_workspace(seed, target, copy_only):
    if not copy_only and clone_workspace(seed, target):
        return "clone"
    # A failed clone can leave a partial tree. Start the full copy from scratch.
    if target.exists():
        shutil.rmtree(target)
    shutil.copytree(seed, target, symlinks=True, copy_function=shutil.copy2)
    return "copy"


class Executor:
    def __init__(self, work, jobs, copy_workspaces=False):
        self.work = work
        self.jobs = jobs
        self.copy_workspaces = copy_workspaces
        self.cancelled = threading.Event()
        self.lock = threading.Lock()
        self.processes = set()
        self.environment = validation_environment()
        self.telemetry = None
        self.interrupted = False
        if os.getpid() not in session_members(os.getsid(0)):
            raise RuntimeError("cannot enumerate own validation processes safely")

    def stop(self, *received_signal):
        if received_signal:
            self.interrupted = True
        self.cancelled.set()
        # Each command thread cleans its whole private session. Keep the signal
        # handler nonblocking and do not signal a parent before finding children.

    def command(self, argv, cwd, log, env):
        if self.cancelled.is_set():
            return 130
        with open(log, "wb") as output:
            process = subprocess.Popen(argv, cwd=cwd, env=env, stdout=output,
                                       stderr=subprocess.STDOUT, start_new_session=True)
            with self.lock:
                self.processes.add(process)
            deadline = None
            try:
                while True:
                    if self.cancelled.is_set():
                        if deadline is None:
                            signal_session(process.pid, signal.SIGTERM)
                            deadline = time.monotonic() + 2
                        elif time.monotonic() >= deadline:
                            signal_session(process.pid, signal.SIGKILL)
                    try:
                        return process.wait(timeout=0.2)
                    except subprocess.TimeoutExpired:
                        pass
            finally:
                # Also clean trailing children after normal shell exit. Private
                # sessions, not just groups, contain GNU timeout descendants.
                signal_session(process.pid, signal.SIGKILL)
                process.wait()
                with self.lock:
                    self.processes.discard(process)

    def suite(self, suite, seed):
        name = suite["id"]
        start = time.monotonic()
        log = self.work / (name + ".log")
        target = self.work / (name + ".workspace")
        result = {"id": name, "coverage": suite.get("coverage", []),
                  "log": str(log), "isolation": "workspace", "workspace_method": None,
                  "workspace_setup_seconds": None, "command_seconds": None, "cleanup_seconds": None}
        log.touch()
        if self.cancelled.is_set():
            return dict(result, status="cancelled", exit_code=130, seconds=0)
        narrate("run " + name + " -> " + str(log))
        try:
            readonly = suite.get("isolation") == "readonly"
            with measure_seconds(result, "workspace_setup_seconds"):
                if readonly:
                    target.mkdir()
                    result["isolation"] = "shared-readonly-source"
                    result["workspace_method"] = "shared-source"
                else:
                    result["workspace_method"] = prepare_workspace(seed, target, self.copy_workspaces)
                env = workspace_environment(self.environment, target / "build" / "environment")
            trace_log = self.work / (name + ".invocations.jsonl")
            if self.telemetry:
                env["EMIT_TEST_TRACE_LOG"] = str(trace_log)
            command = list(suite["command"])
            proof_report = self.work / (name + ".proof.json")
            if name == "source-consistency":
                command.extend(["--report", str(proof_report)])
            if self.cancelled.is_set():
                code = 130
            else:
                with measure_seconds(result, "command_seconds"):
                    code = self.command(command, seed if readonly else target, log, env)
            if self.telemetry:
                result["external_tool_invocations"] = self.telemetry.summarize(trace_log)
                result["invocation_log"] = str(trace_log)
            result.update(status="passed" if code == 0 else "cancelled" if self.cancelled.is_set()
                          else "failed", exit_code=code)
            if name == "source-consistency" and code == 0:
                # A successful command without its required proof metadata is
                # unavailable verification, not a proof reusable by this run.
                proof = json.loads(proof_report.read_text())
                if proof.get("proof") != "source-consistency" or proof.get("status") != "passed":
                    raise ValueError("source verification did not produce a passing proof")
                result["proof"] = proof
        except Exception as error:
            with log.open("a") as output:
                output.write(str(error) + "\n")
            result.update(status="failed", exit_code=1)
        finally:
            # Keep diagnostic logs/reports, not multi-GB disposable workspaces.
            with measure_seconds(result, "cleanup_seconds"):
                shutil.rmtree(target, ignore_errors=True)
        result["seconds"] = round(time.monotonic() - start, 3)
        narrate(result["status"] + " " + name + " -> " + str(log) +
                " [" + str(result["seconds"]) + "s]", result["status"] == "failed")
        if result["status"] == "failed" or os.environ.get("EMIT_VERBOSITY") in VERBOSE:
            print(log.read_text(errors="replace"), file=sys.stderr)
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profile", nargs="?", choices=PROFILES, default="dev")
    parser.add_argument("--suite", action="append", default=[])
    parser.add_argument("--list", action="store_true")
    parser.add_argument("--plan", action="store_true")
    parser.add_argument("--jobs", type=int, default=os.environ.get("EMIT_TEST_JOBS", "2"))
    parser.add_argument("--report", type=Path)
    parser.add_argument("--trace-compilers", action="store_true",
                        help="count external CC/CXX/make calls; not in-process compiler work")
    parser.add_argument("--copy-workspaces", action="store_true",
                        help="use full private workspace copies for validation comparisons")
    parser.add_argument("--changed")
    parser.add_argument("--classify")
    parser.add_argument("--ci", action="store_true")
    parser.add_argument("--direct", action="store_true")
    parser.add_argument("--registry", type=Path, default=ROOT / "tools/test-registry.json",
                        help=argparse.SUPPRESS)
    parser.add_argument("--durations", type=Path, default=ROOT / "tools/test-durations.json",
                        help=argparse.SUPPRESS)
    parser.add_argument("--legacy-developer", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("-q", action="store_true")
    parser.add_argument("-v", action="store_true")
    args = parser.parse_args()
    if args.q:
        os.environ["EMIT_VERBOSITY"] = "quiet"
    if args.v:
        os.environ["EMIT_VERBOSITY"] = "verbose"
    if args.jobs < 1 or args.jobs > 32:
        parser.error("--jobs must be between 1 and 32")
    policy = None
    if args.changed or args.classify:
        classifier = load_module("emit_test_classify", ROOT / "tools/test-classify.py")
        policy = classifier.classify(ROOT, args.classify or args.changed, args.ci, args.direct)
        if args.classify:
            if args.report:
                args.report.parent.mkdir(parents=True, exist_ok=True)
                args.report.write_text(json.dumps(policy, indent=2) + "\n")
            print(json.dumps(policy, sort_keys=True))
            return 0
    try:
        data = registry(args.registry)
        suites = changed_selection(data, args.profile, args.suite, policy)
        if args.legacy_developer and not args.suite:
            suites = [s for s in data["suites"] if set(s["profiles"]) &
                      {"units", "source", "reference"}]
        if os.environ.get("EMIT_R7RS") == "1":
            suites = [dict(s, command=["test/r7rs-suite-tests.sh"],
                           coverage=s["coverage"] + ["r7rs-stale-exclusions"])
                      if s["id"] == "r7rs-small-suite-vendored-sections-only" else s
                      for s in suites]
        recorded = durations(args.durations)
    except (ValueError, KeyError, OSError) as error:
        parser.error(str(error))
    if args.changed and policy["docs_only"] and not args.suite and not args.legacy_developer:
        # This is an intentional policy gate, not an empty suite selection.
        plan = {"profile": args.profile, "policy": policy, "suites": [],
                "status": "documentation-only", "jobs": 0}
        if args.report:
            args.report.parent.mkdir(parents=True, exist_ok=True)
            args.report.write_text(json.dumps(plan, indent=2) + "\n")
        narrate("validate documentation policy -> no compiler work [0 suites]")
        print(json.dumps(plan, sort_keys=True))
        return 0
    plan = {"schema": 1, "profile": args.profile, "policy": policy,
            "jobs": args.jobs, "suites": suites}
    if args.list or args.plan:
        if args.report:
            args.report.parent.mkdir(parents=True, exist_ok=True)
            args.report.write_text(json.dumps(plan, indent=2, sort_keys=True) + "\n")
        print(json.dumps(plan, indent=2, sort_keys=True))
        return 0
    if any(s.get("chez") for s in suites) and not shutil.which("chez"):
        message = "requested units/reference verification requires chez on PATH"
        failed = {"schema": 1, "profile": args.profile, "status": "failed",
                  "error": message, "results": [], "selected": [s["id"] for s in suites],
                  "invocation_cpu": None, **SEED_TIMINGS}
        if args.report:
            args.report.parent.mkdir(parents=True, exist_ok=True)
            args.report.write_text(json.dumps(failed, indent=2) + "\n")
        print(json.dumps(failed, sort_keys=True))
        narrate(message, True)
        return 2
    if args.trace_compilers and any(s.get("chez") or s["id"] == "source-consistency" for s in suites):
        parser.error("--trace-compilers is for native-only profiling, not source/reference proofs")
    start = time.monotonic()
    cpu_start = cpu_times()
    work = Path(tempfile.mkdtemp(prefix="emit-validation-"))
    executor = Executor(work, args.jobs, copy_workspaces=args.copy_workspaces)
    for number in (signal.SIGINT, signal.SIGTERM):
        signal.signal(number, executor.stop)
    report = {"schema": 1, "profile": args.profile, "policy": policy,
              "commit": subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=ROOT,
                                                 text=True, env=validation_environment()).strip(),
              "platform": platform.platform(), "architecture": platform.machine(),
              "jobs": args.jobs, "logs": str(work), "cache": "isolated invocation seed",
              "selected": [s["id"] for s in suites],
              "coverage": {s["id"]: s.get("coverage", []) for s in suites},
              "provision_seconds": None, "queue_seconds": None, "results": [], **SEED_TIMINGS}
    hint = regeneration_hint(ROOT)
    report["regeneration"] = hint
    try:
        if args.trace_compilers:
            executor.telemetry = load_module("emit_test_telemetry", ROOT / "tools/test-telemetry.py")
            executor.environment = executor.telemetry.setup(work / "trace-tools", executor.environment)
        narrate("snapshot current Git inputs -> " + str(work) + " [" +
                str(len(suites)) + " suites, " + str(args.jobs) + " workers]")
        with measure_seconds(report, "seed_setup_seconds", cpu="seed_setup_cpu"):
            with measure_seconds(report, "seed_snapshot_seconds"):
                seed = snapshot(ROOT, work / "seed")
            report["input_digest"] = tree_digest(seed)
            report["working_tree_dirty"] = bool(subprocess.check_output(
                ["git", "status", "--porcelain", "--untracked-files=normal"], cwd=ROOT,
                env=validation_environment()))
            with measure_seconds(report, "seed_git_seconds"):
                initialize_git(seed)
            executor.environment = workspace_environment(executor.environment, work / "seed-environment")
        build_start = time.monotonic()
        native = any(s.get("needs_build", s.get("isolation") != "readonly") and
                     s["id"] != "source-consistency" for s in suites)
        report["native_feedback"] = native_feedback(hint, native)
        narrate("feedback " + report["native_feedback"]["label"] +
                " [regeneration " + hint["status"] + "]")
        if native:
            build_log = work / "build.log"
            with measure_seconds(report, "seed_build_seconds", cpu="seed_build_cpu"):
                code = executor.command(["make", "-j2", "all", "schemec"], seed,
                                        build_log, executor.environment)
            if code:
                raise RuntimeError("seed build failed: " + str(build_log) + "\n" +
                                   build_log.read_text(errors="replace"))
            report["toolchain"] = (seed / "build/native-config").read_text()
            if executor.telemetry:
                report["build_external_tool_invocations"] = executor.telemetry.summarize(
                    executor.environment["EMIT_TEST_TRACE_LOG"])
        report["build_seconds"] = round(time.monotonic() - build_start, 3)
        immutable_seed = tree_digest(seed)
        # Every workspace suite has a private tree, including Git and compiled seed files.
        # Longest first, so a long suite does not start last and set the finish time.
        # The pool starts suites in submission order; the report is sorted back below.
        ordered = schedule(suites, recorded)
        if recorded is None:
            narrate("schedule registry order [no " + str(args.durations) + "]")
        else:
            unrecorded = sum(1 for s in suites if s["id"] not in recorded)
            narrate("schedule longest first from " + str(args.durations) + " [" +
                    str(len(suites) - unrecorded) + " recorded, " + str(unrecorded) +
                    " unrecorded first]")
        test_start = time.monotonic()
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
            futures = [pool.submit(executor.suite, suite, seed) for suite in ordered]
            for future in concurrent.futures.as_completed(futures):
                report["results"].append(future.result())
        report["test_seconds"] = round(time.monotonic() - test_start, 3)
        report["seed_unchanged"] = tree_digest(seed) == immutable_seed
        if not report["seed_unchanged"]:
            raise RuntimeError("immutable validation seed changed during worker execution")
    except Exception as error:
        executor.stop()
        narrate(str(error), True)
        report["error"] = str(error)
    finally:
        shutil.rmtree(work / "seed", ignore_errors=True)
    order = {s["id"]: i for i, s in enumerate(suites)}
    report["results"].sort(key=lambda s: order[s["id"]])
    current = regeneration_hint(ROOT)
    report["proof_inputs_unchanged"] = same_proof_inputs(hint, current)
    report["invocation_proofs"] = (verified_invocation_proofs(report["results"], hint)
                                    if report["proof_inputs_unchanged"] else {})
    if not report["proof_inputs_unchanged"] and "native_feedback" in report:
        report["native_feedback"] = native_feedback({"status": "mismatch"}, native)
        report["native_feedback"]["reason"] = "inputs changed during invocation; no proof reuse"
    report["seconds"] = round(time.monotonic() - start, 3)
    report["invocation_cpu"] = cpu_elapsed(cpu_start)
    report["status"] = "passed" if (not report.get("error") and not executor.cancelled.is_set() and
        len(report["results"]) == len(suites) and
        all(r["status"] == "passed" for r in report["results"])) else "failed"
    destination = args.report or work / "report.json"
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
    narrate("report " + args.profile + " -> " + str(destination) + " [" +
            str(len(report["results"])) + "/" + str(len(suites)) + " suites, " +
            str(report["seconds"]) + "s elapsed, " + str(report["invocation_cpu"]["user_seconds"]) +
            "s user, " + str(report["invocation_cpu"]["system_seconds"]) + "s system, " + report["status"] + "]")
    print(json.dumps(report, sort_keys=True))
    return 0 if report["status"] == "passed" else 130 if executor.interrupted else 1


if __name__ == "__main__":
    sys.exit(main())
