#!/usr/bin/env python3
"""Hermetic runner contract, isolation, failure, and cancellation tests."""

import importlib.util
import json
import os
from pathlib import Path
import signal
import shutil
import stat
import subprocess
import sys
import tempfile
import time
import unittest
from unittest import mock


ROOT = Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("runner", ROOT / "tools/test-runner.py")
runner = importlib.util.module_from_spec(spec)
spec.loader.exec_module(runner)


def suite(name, script):
    return {"id": name, "command": [sys.executable, "-c", script],
            "profiles": ["dev"], "coverage": [name], "chez": False,
            "needs_build": False, "isolation": "workspace"}


def cancelled_child_stopped(child):
    try:
        os.kill(child, 0)
    except ProcessLookupError:
        return True
    # Only procfs hosts can infer disappearance from a missing status file.
    if sys.platform.startswith("linux") and Path("/proc").is_dir():
        try:
            status = (Path("/proc") / str(child) / "stat").read_text()
        except (FileNotFoundError, ProcessLookupError):
            return True
        return status.split(")", 1)[1].split()[0] == "Z"
    return False


class RunnerTests(unittest.TestCase):
    def assert_measured(self, payload, *fields):
        for field in fields:
            self.assertIsInstance(payload[field], (int, float), field)
            self.assertGreaterEqual(payload[field], 0, field)

    def test_cancelled_child_status_disappears_during_read(self):
        with mock.patch.object(os, "kill"), mock.patch.object(sys, "platform", "linux"), \
                mock.patch.object(Path, "is_dir", return_value=True):
            for error in (FileNotFoundError, ProcessLookupError):
                with self.subTest(error=error), mock.patch.object(Path, "read_text", side_effect=error):
                    self.assertTrue(cancelled_child_stopped(123))
            for state, stopped in (("S", False), ("Z", True)):
                with mock.patch.object(Path, "read_text", return_value="123 (child) " + state):
                    self.assertEqual(cancelled_child_stopped(123), stopped)
            with mock.patch.object(Path, "read_text", side_effect=PermissionError):
                with self.assertRaises(PermissionError):
                    cancelled_child_stopped(123)
        with mock.patch.object(os, "kill"), mock.patch.object(sys, "platform", "darwin"):
            self.assertFalse(cancelled_child_stopped(123))
        with mock.patch.object(os, "kill", side_effect=ProcessLookupError):
            self.assertTrue(cancelled_child_stopped(123))

    def test_private_git_environment_ignores_ambient_worktree_redirects(self):
        with mock.patch.dict(os.environ, {"GIT_DIR": "/unrelated", "GIT_INDEX_FILE": "/unrelated-index",
                                          "GITHUB_WORKFLOW": "validation"}):
            environment = runner.validation_environment()
            self.assertNotIn("GIT_DIR", environment)
            self.assertNotIn("GIT_INDEX_FILE", environment)
            self.assertEqual(environment["GITHUB_WORKFLOW"], "validation")
        with mock.patch.dict(os.environ, {"DESTDIR": "/unrelated-install"}):
            self.assertNotIn("DESTDIR", runner.validation_environment())
        with mock.patch.dict(os.environ, {"MAKEFLAGS": "DESTDIR=/unrelated-install"}):
            self.assertNotIn("MAKEFLAGS", runner.validation_environment())

    def test_private_home_cache_and_temporary_directories(self):
        with tempfile.TemporaryDirectory() as directory:
            target = Path(directory) / "environment"
            env = runner.workspace_environment({"CC": "/explicit/compiler"}, target)
            for name in ("HOME", "XDG_CACHE_HOME", "XDG_CONFIG_HOME", "XDG_DATA_HOME",
                         "XDG_STATE_HOME", "TMPDIR", "TMP", "TEMP", "EMIT_CACHE"):
                self.assertTrue(Path(env[name]).is_relative_to(target))
            self.assertEqual(env["CC"], "/explicit/compiler")

    def test_inherited_destdir_cannot_redirect_fixture_install(self):
        with tempfile.TemporaryDirectory() as directory:
            outside = Path(directory) / "outside"
            makefile = ("install:\n\t@mkdir -p $(DESTDIR)$(PREFIX)\n"
                        "\t@touch $(DESTDIR)$(PREFIX)/installed-marker\n")
            script = ("from pathlib import Path; import os,subprocess; "
                      "assert not os.environ.get(\"DESTDIR\"); "
                      "Path(\"Makefile\").write_text(" + repr(makefile) + "); "
                      "subprocess.run([\"make\",\"install\",\"PREFIX=\"+"
                      "str(Path.cwd()/\"private-prefix\")],check=True); "
                      "assert Path(\"private-prefix/installed-marker\").exists()")
            with mock.patch.dict(os.environ, {"DESTDIR": str(outside),
                                              "MAKEFLAGS": "DESTDIR=" + str(outside)}):
                result, report = self.run_fixture([suite("install", script)])
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertFalse(outside.exists())

    def test_selection_rejects_unknown_empty_and_duplicates(self):
        data = {"suites": [suite("one", "pass")]}
        with self.assertRaisesRegex(ValueError, "unknown"):
            runner.select(data, "dev", ["missing"])
        with self.assertRaisesRegex(ValueError, "empty"):
            runner.select(data, "source", [])
        self.assertEqual(len(runner.select(data, "source", ["one", "one"])), 1)

    def test_registry_validation(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "registry.json"
            path.write_text(json.dumps({"schema": 1, "suites": []}))
            with self.assertRaises(ValueError):
                runner.registry(path)
            entry = suite("one", "pass")
            path.write_text(json.dumps({"schema": 1, "suites": [entry, entry]}))
            with self.assertRaisesRegex(ValueError, "duplicate"):
                runner.registry(path)

    def run_fixture(self, entries, *args, verbosity="quiet", path=None, durations=None):
        with tempfile.TemporaryDirectory() as directory:
            registry = Path(directory) / "registry.json"
            report = Path(directory) / "report.json"
            registry.write_text(json.dumps({"schema": 1, "suites": entries}))
            environment = dict(os.environ, EMIT_VERBOSITY=verbosity)
            if path is not None:
                environment["PATH"] = path
            if durations is not None:
                # A string is written as is, so a test can supply a malformed file.
                file = Path(directory) / "durations.json"
                file.write_text(durations if isinstance(durations, str) else
                                json.dumps({"schema": 1, "seconds": durations}))
                args = ("--durations", str(file)) + args
            result = subprocess.run([sys.executable, str(ROOT / "tools/test-runner.py"),
                                     "--registry", str(registry), "--report", str(report),
                                     *args], text=True, capture_output=True,
                                    env=environment, timeout=45)
            payload = json.loads(result.stdout) if result.stdout else None
            if report.exists():
                self.assertEqual(payload, json.loads(report.read_text()))
            return result, payload

    def test_missing_chez_fails_with_report_not_success_skip(self):
        entry = suite("source-unit", "pass")
        entry["chez"] = True
        result, report = self.run_fixture([entry], path="/usr/bin:/bin")
        self.assertEqual(result.returncode, 2)
        self.assertEqual(report["status"], "failed")
        self.assertIn("requires chez", report["error"])
        for field in (*runner.SEED_TIMINGS, "invocation_cpu"):
            self.assertIsNone(report[field], field)

    def test_external_snapshot_symlinks_are_rejected(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory) / "root"
            root.mkdir()
            (root / "outside").symlink_to(directory)
            with mock.patch.object(runner.subprocess, "check_output", return_value=b"outside\0"):
                with self.assertRaisesRegex(ValueError, "external symlink"):
                    runner.snapshot(root, Path(directory) / "snapshot")

    def test_workspace_materialization_preserves_files_and_metadata(self):
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            seed = work / "seed"
            (seed / "bin").mkdir(parents=True)
            executable = seed / "bin/tool"
            executable.write_text("seed executable\n")
            executable.chmod(0o751)
            link = seed / "launcher"
            link.symlink_to("bin/tool")
            timestamp = 1700000000123456000
            for path in (seed, executable.parent, executable, link):
                os.utime(path, ns=(timestamp, timestamp), follow_symlinks=False)
            before = runner.tree_digest(seed)

            def partial_clone(source, destination):
                self.assertEqual(source, seed)
                destination.mkdir()
                (destination / "incomplete").touch()
                return False

            with mock.patch.object(runner, "clone_workspace", side_effect=partial_clone) as clone:
                copy = work / "copy"
                self.assertEqual(runner.prepare_workspace(seed, copy, copy_only=False), "copy")
                clone.assert_called_once_with(seed, copy)
                self.assertFalse((copy / "incomplete").exists())
                clone.reset_mock()
                forced = work / "forced"
                self.assertEqual(runner.prepare_workspace(seed, forced, copy_only=True), "copy")
                clone.assert_not_called()

            first, second = work / "first", work / "second"
            method = runner.prepare_workspace(seed, first, copy_only=False)
            self.assertEqual(runner.prepare_workspace(seed, second, copy_only=False), method)
            if sys.platform != "darwin":
                self.assertEqual(method, "copy")
            for target in (copy, forced, first, second):
                self.assertEqual(runner.tree_digest(target), before)
                for path in (seed, executable.parent, executable, link):
                    metadata = (target / path.relative_to(seed)).lstat()
                    self.assertEqual(stat.S_IMODE(metadata.st_mode), stat.S_IMODE(path.lstat().st_mode))
                    self.assertEqual(metadata.st_mtime_ns, timestamp)
                self.assertNotEqual((target / "bin/tool").stat().st_ino, executable.stat().st_ino)
            (first / "bin/tool").write_text("first only\n")
            (second / "launcher").unlink()
            (second / "launcher").symlink_to("different")
            self.assertEqual((first / "launcher").read_text(), "first only\n")
            self.assertEqual((second / "bin/tool").read_text(), "seed executable\n")
            self.assertEqual(runner.tree_digest(seed), before)

    @unittest.skipUnless(sys.platform == "darwin", "requires macOS clonefile")
    def test_supported_clone_is_used_without_full_copy(self):
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            seed = work / "seed"
            seed.mkdir()
            (seed / "file").write_text("seed")
            if not runner.clone_workspace(seed, work / "probe"):
                self.skipTest("temporary filesystem does not support directory cloning")
            with mock.patch.object(runner.shutil, "copytree", side_effect=AssertionError("unexpected full copy")):
                self.assertEqual(runner.prepare_workspace(seed, work / "clone", copy_only=False), "clone")

    def test_readonly_units_share_immutable_inputs(self):
        entry = suite("readonly", "from pathlib import Path; assert Path(\"VERSION\").exists()")
        entry["isolation"] = "readonly"
        result, report = self.run_fixture([entry])
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertTrue(report["seed_unchanged"])
        self.assertEqual(report["results"][0]["isolation"], "shared-readonly-source")
        self.assertEqual(report["results"][0]["workspace_method"], "shared-source")
        self.assert_measured(report["results"][0], "workspace_setup_seconds", "command_seconds", "cleanup_seconds")

    def test_seed_build_timing_on_success_and_failure(self):
        entry = dict(suite("native", "pass"), needs_build=True)
        with tempfile.TemporaryDirectory() as directory:
            make = Path(directory) / "make"
            make.touch(mode=0o755)
            path = f"{directory}{os.pathsep}{os.environ['PATH']}"
            for code in (0, 7):
                with self.subTest(code=code):
                    make.write_text("#!/bin/sh\nmkdir -p build\nprintf 'stub toolchain' > build/native-config\n"
                                    "echo 'stub build log'\n" + f"exit {code}\n")
                    result, report = self.run_fixture([entry], path=path)
                    self.assertEqual(result.returncode, int(code != 0), result.stderr)
                    self.assert_measured(report, "seed_build_seconds")
                    self.assert_measured(report["seed_build_cpu"], "user_seconds", "system_seconds")
                    if code:
                        self.assertEqual(report["results"], [])
                        self.assertIn("stub build log", report["error"])
                        self.assertTrue((Path(report["logs"]) / "build.log").exists())
                    else:
                        self.assertEqual(report["toolchain"], "stub toolchain")

    def test_readonly_mutation_fails_without_touching_checkout(self):
        before = (ROOT / "VERSION").read_bytes()
        entry = suite("bad-readonly", "from pathlib import Path; Path(\"VERSION\").write_text(\"bad\")")
        entry["isolation"] = "readonly"
        result, report = self.run_fixture([entry])
        self.assertEqual(result.returncode, 1)
        self.assertFalse(report["seed_unchanged"])
        self.assertIn("immutable", report["error"])
        self.assertEqual((ROOT / "VERSION").read_bytes(), before)

    def test_report_failure_and_output_discipline(self):
        for options in ((), ("--copy-workspaces",)):
            with self.subTest(options=options):
                result, report = self.run_fixture([suite("failed", "print(123); raise SystemExit(7)")], *options)
                self.assertEqual(result.returncode, 1)
                row = report["results"][0]
                self.assertEqual(row["exit_code"], 7)
                if options:
                    self.assertEqual(row["workspace_method"], "copy")
                self.assertEqual(report["status"], "failed")
                self.assertIn("123", result.stderr)
                self.assertIn("123", Path(row["log"]).read_text())
                self.assertFalse((Path(report["logs"]) / "failed.workspace").exists())
                self.assert_measured(report["invocation_cpu"], "user_seconds", "system_seconds")
                self.assert_measured(row, "workspace_setup_seconds", "command_seconds", "cleanup_seconds")

    def test_verbosity_keeps_stdout_json(self):
        for verbosity in ("quiet", "default", "verbose"):
            result, report = self.run_fixture([suite("good", "print(456)")], verbosity=verbosity)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(report["status"], "passed")
            self.assertEqual("test:" in result.stderr, verbosity != "quiet")
            self.assertEqual("456" in result.stderr, verbosity == "verbose")

    def test_serial_parallel_agree_and_mutations_are_isolated(self):
        # Each worker deliberately writes the same configuration path.
        entries = [suite(name, "from pathlib import Path; import time; "
                         "p=Path(\"VERSION\"); p.write_text(\"" + name + "\"); "
                         "time.sleep(.1); assert p.read_text()==\"" + name + "\"")
                   for name in ("one", "two")]
        before = (ROOT / "VERSION").read_bytes()
        for jobs in (1, 2):
            result, report = self.run_fixture(entries, "--jobs", str(jobs))
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual([row["status"] for row in report["results"]], ["passed", "passed"])
            self.assertTrue(report["seed_unchanged"])
            self.assert_measured(report, "seconds", "test_seconds", "seed_setup_seconds", "seed_snapshot_seconds",
                                 "seed_git_seconds")
            self.assert_measured(report["invocation_cpu"], "user_seconds", "system_seconds")
            self.assert_measured(report["seed_setup_cpu"], "user_seconds", "system_seconds")
            self.assertIsNone(report["seed_build_seconds"])
            self.assertIsNone(report["seed_build_cpu"])
            self.assertIsNone(report["provision_seconds"])
            self.assertIsNone(report["queue_seconds"])
            for row in report["results"]:
                self.assert_measured(row, "workspace_setup_seconds", "command_seconds", "cleanup_seconds")
                self.assertIn(row["workspace_method"], {"clone", "copy"})
        self.assertEqual((ROOT / "VERSION").read_bytes(), before)

    def test_schedule_starts_unrecorded_then_longest_with_ties_in_registry_order(self):
        entries = [suite(name, "pass") for name in ("a", "b", "c", "d", "e", "f")]
        recorded = {"a": 5, "b": 50, "c": 5, "e": 10, "f": 0}
        self.assertEqual([s["id"] for s in runner.schedule(entries, recorded)],
                         ["d", "b", "e", "a", "c", "f"])
        self.assertEqual([s["id"] for s in runner.schedule(entries, {})],
                         ["a", "b", "c", "d", "e", "f"])
        self.assertEqual([s["id"] for s in runner.schedule(entries, None)],
                         ["a", "b", "c", "d", "e", "f"])

    def test_durations_file_missing_or_malformed(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "durations.json"
            self.assertIsNone(runner.durations(path))
            path.write_text(json.dumps({"schema": 1, "seconds": {"a": 1.5}}))
            self.assertEqual(runner.durations(path), {"a": 1.5})
            for text in ("{", "[]", json.dumps({"schema": 2, "seconds": {}}),
                         json.dumps({"schema": 1, "seconds": []}),
                         json.dumps({"schema": 1, "seconds": {"a": "long"}}),
                         json.dumps({"schema": 1, "seconds": {"a": -1}}),
                         json.dumps({"schema": 1, "seconds": {"a": True}})):
                path.write_text(text)
                with self.subTest(text=text), self.assertRaisesRegex(ValueError, "malformed"):
                    runner.durations(path)

    def order_entries(self, log, outcomes):
        # Each suite appends its id to LOG, outside its workspace, so one worker's
        # execution order is the order suites were submitted in.
        return [suite(name, "from pathlib import Path; "
                      "open(" + repr(str(log)) + ", \"a\").write(\"" + name + "\\n\"); "
                      "raise SystemExit(" + str(code) + ")")
                for name, code in outcomes]

    def test_runner_submits_longest_first_and_reports_registry_order(self):
        outcomes = [("short", 0), ("long", 1), ("new", 0), ("middle", 0), ("tie", 0)]
        recorded = {"short": 1, "long": 300, "middle": 20, "tie": 1}
        with tempfile.TemporaryDirectory() as directory:
            log = Path(directory) / "order.log"
            entries = self.order_entries(log, outcomes)
            result, report = self.run_fixture(entries, "--jobs", "1", durations=recorded)
            self.assertEqual(result.returncode, 1, result.stderr)
            self.assertEqual(log.read_text().split(), ["new", "long", "middle", "short", "tie"])
            self.assertEqual([row["id"] for row in report["results"]],
                             [name for name, _ in outcomes])
            self.assertEqual(report["selected"], [name for name, _ in outcomes])
            log.unlink()
            result, report = self.run_fixture(entries, "--jobs", "1",
                                              "--durations", str(Path(directory) / "missing"))
            self.assertEqual(result.returncode, 1, result.stderr)
            self.assertEqual(log.read_text().split(), [name for name, _ in outcomes])

    def test_schedule_does_not_change_outcomes(self):
        outcomes = [("one", 0), ("two", 3), ("three", 0), ("four", 0)]
        recorded = {"one": 1, "two": 9, "four": 4}
        statuses = []
        with tempfile.TemporaryDirectory() as directory:
            entries = self.order_entries(Path(directory) / "order.log", outcomes)
            for jobs in ("1", "2"):
                for durations in (recorded, None):
                    result, report = self.run_fixture(entries, "--jobs", jobs,
                                                      durations=durations)
                    self.assertEqual(result.returncode, 1, result.stderr)
                    statuses.append([(row["id"], row["status"], row["exit_code"])
                                     for row in report["results"]])
        self.assertEqual(statuses[0], [("one", "passed", 0), ("two", "failed", 3),
                                       ("three", "passed", 0), ("four", "passed", 0)])
        self.assertTrue(all(row == statuses[0] for row in statuses))

    def test_malformed_durations_file_is_an_error(self):
        result, report = self.run_fixture([suite("one", "pass")], durations="{\"schema\": 1")
        self.assertEqual(result.returncode, 2)
        self.assertIsNone(report)
        self.assertIn("malformed durations file", result.stderr)

    def test_cancel_terminates_children_and_retains_report(self):
        for copy_only in (False, True):
            with self.subTest(copy_only=copy_only), tempfile.TemporaryDirectory() as directory:
                work = Path(directory)
                seed = work / "seed"
                seed.mkdir()
                executor = runner.Executor(work, 1, copy_workspaces=copy_only)
                entry = suite("sleep", "import time; time.sleep(30)")
                import concurrent.futures
                with concurrent.futures.ThreadPoolExecutor(1) as pool:
                    future = pool.submit(executor.suite, entry, seed)
                    deadline = time.monotonic() + 5
                    while not executor.processes and time.monotonic() < deadline:
                        time.sleep(.01)
                    executor.stop()
                    result = future.result(timeout=6)
                self.assertEqual(result["status"], "cancelled")
                if copy_only:
                    self.assertEqual(result["workspace_method"], "copy")
                self.assertFalse(executor.processes)
                self.assertTrue(Path(result["log"]).is_file())
                self.assertFalse((work / "sleep.workspace").exists())

    def test_interrupted_invocation_writes_failed_report_with_cancelled_results(self):
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            marker = work / "started"
            registry = work / "registry.json"
            report = work / "report.json"
            entries = [suite("active", "from pathlib import Path; import time; Path(" +
                             repr(str(marker)) + ").touch(); time.sleep(30)"),
                       suite("queued", "raise SystemExit(0)")]
            registry.write_text(json.dumps({"schema": 1, "suites": entries}))
            process = subprocess.Popen([sys.executable, str(ROOT / "tools/test-runner.py"),
                                        "--registry", str(registry), "--report", str(report),
                                        "--jobs", "1", "-q"], text=True,
                                       stdout=subprocess.PIPE, stderr=subprocess.PIPE)
            try:
                deadline = time.monotonic() + 15
                while not marker.exists() and time.monotonic() < deadline:
                    time.sleep(.01)
                self.assertTrue(marker.exists())
                process.send_signal(signal.SIGINT)
                stdout, stderr = process.communicate(timeout=8)
                self.assertEqual(process.returncode, 130, stderr)
                payload = json.loads(stdout)
                self.assertEqual(payload, json.loads(report.read_text()))
                self.assertEqual(payload["status"], "failed")
                self.assertEqual([row["status"] for row in payload["results"]],
                                 ["cancelled", "cancelled"])
                active, queued = payload["results"]
                self.assert_measured(active, "workspace_setup_seconds", "command_seconds", "cleanup_seconds")
                for phase in ("workspace_setup_seconds", "command_seconds", "cleanup_seconds"):
                    self.assertIsNone(queued[phase], phase)
                self.assertTrue(Path(payload["logs"]).is_dir())
            finally:
                if process.poll() is None:
                    process.send_signal(signal.SIGTERM)
                    process.communicate(timeout=8)

    def test_cancel_cleans_timeout_separate_group_and_term_ignoring_child(self):
        timeout = shutil.which("timeout")
        if timeout is None:
            self.skipTest("GNU timeout is not installed")
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            seed = work / "seed"
            seed.mkdir()
            marker = work / "child.json"
            executor = runner.Executor(work, 1)
            script = ("import json,os,signal,time; from pathlib import Path; "
                      "signal.signal(signal.SIGTERM,signal.SIG_IGN); "
                      "Path(" + repr(str(marker)) + ").write_text(json.dumps("
                      "[os.getpid(),os.getpgrp(),os.getsid(0)])); time.sleep(30)")
            # The trailing echo keeps Bash alive; GNU timeout changes its own
            # process group without changing the suite's private session.
            entry = suite("timeout-child", "")
            import shlex
            entry["command"] = ["bash", "-c", shlex.join(
                [timeout, "30", sys.executable, "-c", script]) + "; echo finished"]
            import concurrent.futures
            with concurrent.futures.ThreadPoolExecutor(1) as pool:
                future = pool.submit(executor.suite, entry, seed)
                deadline = time.monotonic() + 5
                while not marker.exists() and time.monotonic() < deadline:
                    time.sleep(.01)
                self.assertTrue(marker.exists())
                child, group, session = json.loads(marker.read_text())
                self.assertNotEqual(group, session)
                self.assertIn(child, runner.session_members(session))
                executor.stop(signal.SIGINT)
                result = future.result(timeout=6)
            self.assertEqual(result["status"], "cancelled")
            self.assertFalse(executor.processes)
            # Linux containers can leave an orphan zombie awaiting PID 1's
            # reap. It is no longer running or capable of writing fixture data.
            deadline = time.monotonic() + 3
            while time.monotonic() < deadline:
                if cancelled_child_stopped(child):
                    break
                time.sleep(.01)
            else:
                self.fail("cancelled timeout descendant is still running")


if __name__ == "__main__":
    unittest.main()
