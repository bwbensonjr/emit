#!/usr/bin/env python3
"""Transport and trusted-run rejection fixtures; never build LLVM."""
import copy
from importlib.machinery import SourceFileLoader
import io
import json
import os
from pathlib import Path
import sys
sys.dont_write_bytecode = True
import tarfile
import tempfile
import shutil
import subprocess
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parent.parent
SOURCE = "23.1.0-" + "a" * 40 + "-" + "b" * 40 + "-recipe-5"
STAMP = "23.1.0 " + "a" * 40 + " " + "b" * 40 + " recipe-5\n"
bundle = SourceFileLoader("bundle_fixture", str(ROOT / "tools/ci-bundle.py")).load_module()
resolver = SourceFileLoader("resolver_fixture", str(ROOT / "tools/ci-resolve.py")).load_module()
COMPATIBILITY = ".github/workflows/compatibility.yml"
TRUSTED_REFRESH = ".github/workflows/dependency-preparation.yml"


class BundleTests(unittest.TestCase):
    def setUp(self):
        self.identity = {"schema": 1, "os": "Darwin", "arch": "arm64", "sdk": "26.0:sha",
                         "deployment": "native", "major": "23", "source": SOURCE,
                         "recipe_sha256": "recipe", "prefix": "/private/dependencies", "runner": "macos15"}
        self.producer = {"repository": "owner/repo", "run_id": "42", "commit": "a" * 40,
                         "ref": "refs/heads/main", "workflow": "owner/repo/.github/workflows/dependency-preparation.yml@refs/heads/main"}
        self.manifest = {"identity": self.identity, "producer": self.producer}

    def test_exact_identity_and_producer(self):
        bundle.validate_manifest(self.manifest, self.identity, self.producer)

    def test_each_identity_component_is_required(self):
        for key in self.identity:
            with self.subTest(key=key):
                changed = copy.deepcopy(self.manifest)
                changed["identity"][key] = "wrong"
                with self.assertRaises(ValueError):
                    bundle.validate_manifest(changed, self.identity, self.producer)

    def test_identity_mismatch_is_distinct_and_names_the_differing_fields(self):
        changed = copy.deepcopy(self.manifest)
        changed["identity"]["sdk"] = "26.2:other"
        with self.assertRaises(bundle.IdentityMismatch) as raised:
            bundle.validate_manifest(changed, self.identity, self.producer)
        self.assertIn("sdk '26.2:other' != runner '26.0:sha'", str(raised.exception))
        self.assertNotIn("major", str(raised.exception))
        changed = copy.deepcopy(self.manifest)
        changed["producer"]["run_id"] = "43"
        with self.assertRaises(ValueError) as raised:
            bundle.validate_manifest(changed, self.identity, self.producer)
        self.assertNotIsInstance(raised.exception, bundle.IdentityMismatch)

    def test_each_producer_component_is_required(self):
        for key in self.producer:
            with self.subTest(key=key):
                changed = copy.deepcopy(self.manifest)
                changed["producer"][key] = "wrong"
                with self.assertRaises(ValueError):
                    bundle.validate_manifest(changed, self.identity, self.producer)

    def archive(self, members):
        stream = io.BytesIO()
        with tarfile.open(fileobj=stream, mode="w") as archive:
            for name, kind, target in members:
                item = tarfile.TarInfo(name)
                if kind == "link":
                    item.type = tarfile.SYMTYPE
                    item.linkname = target
                elif kind == "hardlink":
                    item.type = tarfile.LNKTYPE
                    item.linkname = target
                elif kind == "device":
                    item.type = tarfile.CHRTYPE
                archive.addfile(item)
        stream.seek(0)
        return tarfile.open(fileobj=stream)

    def test_safe_relative_layout(self):
        with self.archive([("llvm/bin/clang", "file", ""), ("llvm/bin/clang++", "link", "clang"),
                           ("gc/include/gc.h", "file", ""), ("complete", "file", "")]) as archive:
            self.assertEqual(len(bundle.safe_members(archive)), 4)

    def test_unsafe_members(self):
        cases = [[("/llvm/escape", "file", "")], [("llvm/../../escape", "file", "")],
                 [("other/file", "file", "")], [("gc/link", "link", "/etc/passwd")],
                 [("gc/link", "link", "../../escape")], [("llvm/device", "device", "")],
                 [("llvm/link", "link", "inside"), ("llvm/link/overwrite", "file", "")],
                 [("llvm/link", "hardlink", "../../escape")],
                 [("llvm/file", "file", ""), ("llvm/file", "file", "")]]
        for members in cases:
            with self.subTest(members=members), self.archive(members) as archive:
                with self.assertRaises(ValueError):
                    bundle.safe_members(archive)

    def test_pack_restore_and_corruption(self):
        with tempfile.TemporaryDirectory() as temporary:
            prefix = Path(temporary) / "deps"
            for name in ["llvm/bin", "gc/include"]:
                (prefix / name).mkdir(parents=True)
            (prefix / "llvm/bin/clang").write_text("fixture")
            (prefix / "llvm/bin/clang++").symlink_to("clang")
            (prefix / "gc/include/gc.h").write_text("fixture")
            (prefix / "complete").write_text(STAMP)
            directory = Path(temporary) / "bundle"
            with patch.object(bundle, "identity", return_value=self.identity), patch.object(bundle, "producer", return_value=self.producer):
                with patch.object(sys, "argv", ["ci-bundle.py", "pack", "23", str(prefix), str(directory)]):
                    bundle.main()
                moved = Path(temporary) / "original"
                prefix.rename(moved)
                with patch.object(sys, "argv", ["ci-bundle.py", "restore", "23", str(prefix), str(directory)]):
                    bundle.main()
                self.assertEqual((prefix / "llvm/bin/clang++").read_text(), "fixture")
                with (directory / "dependencies.tar.gz").open("ab") as output:
                    output.write(b"corrupt")
                with patch.object(sys, "argv", ["ci-bundle.py", "restore", "23", str(prefix), str(directory)]):
                    with self.assertRaisesRegex(ValueError, "checksum"):
                        bundle.main()

    def test_wrong_completion_stamp_never_gets_current_manifest_or_activation(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            prefix = root / "deps"
            for name in ["llvm", "gc"]:
                (prefix / name).mkdir(parents=True)
            (prefix / "complete").write_text(STAMP.replace("recipe-5", "recipe-4"))
            directory = root / "bundle"
            with patch.object(bundle, "identity", return_value=self.identity), patch.object(bundle, "producer", return_value=self.producer):
                with patch.object(sys, "argv", ["ci-bundle.py", "pack", "23", str(prefix), str(directory)]):
                    with self.assertRaisesRegex(ValueError, "completion stamp differs"):
                        bundle.main()
                self.assertFalse(directory.exists())
                directory.mkdir()
                with tarfile.open(directory / "dependencies.tar.gz", "w:gz") as archive:
                    for name in ["llvm", "gc", "complete"]:
                        archive.add(prefix / name, arcname=name)
                manifest = {"identity": self.identity, "producer": self.producer,
                            "sha256": bundle.digest(directory / "dependencies.tar.gz")}
                (directory / "manifest.json").write_text(json.dumps(manifest))
                destination = root / "restored"
                with patch.object(sys, "argv", ["ci-bundle.py", "restore", "23", str(destination), str(directory)]):
                    with self.assertRaisesRegex(ValueError, "completion stamp differs"):
                        bundle.main()
                self.assertFalse(destination.exists())

    def test_symlink_expansion_cannot_escape_or_cycle(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary) / "prefix"
            (root / "llvm").mkdir(parents=True)
            (Path(temporary) / "outside").write_text("external executable fixture")
            (root / "llvm/a").symlink_to(".")
            (root / "llvm/b").symlink_to("a/a/../../outside")
            # Lexical depth appears safe; resolving a to '.' removes that depth.
            with self.archive([("llvm/a", "link", "."),
                               ("llvm/b", "link", "a/a/../../outside")]) as archive:
                bundle.safe_members(archive)
            with self.assertRaisesRegex(ValueError, "escapes prefix"):
                bundle.validate_staged_links(root)
            (root / "llvm/b").unlink()
            (root / "llvm/b").symlink_to("b")
            with self.assertRaises(ValueError):
                bundle.validate_staged_links(root)


class ResolverTests(unittest.TestCase):
    def setUp(self):
        self.run = {"conclusion": "success", "status": "completed", "head_branch": "main",
                    "event": "push", "path": COMPATIBILITY, "id": 42,
                    "head_sha": "a" * 40, "repository": {"full_name": "owner/repo"},
                    "head_repository": {"full_name": "owner/repo"}}
        environment = patch.dict(os.environ, {"GITHUB_REPOSITORY": "owner/repo", "RUNNER_OS": "Linux",
                                              "RUNNER_ARCH": "X64"})
        environment.start()
        self.addCleanup(environment.stop)
        self.artifact = {"name": "toolchain-Linux-X64-23", "expired": False}

    def test_approved_main_events(self):
        for path in (COMPATIBILITY, TRUSTED_REFRESH):
            for event in ("push", "schedule", "workflow_dispatch"):
                with self.subTest(path=path, event=event):
                    run = {**self.run, "path": path, "event": event}
                    self.assertEqual(resolver.approved_run(run, "owner/repo"),
                                     path == TRUSTED_REFRESH or event == "push")

    def test_untrusted_or_failed_producer(self):
        for key, value in [("conclusion", "failure"), ("status", "in_progress"), ("head_branch", "feature"),
                           ("event", "pull_request"), ("head_branch", "v0.26.1"),
                           ("path", ".github/workflows/release.yml"),
                           ("repository", {"full_name": "attacker/repo"}),
                           ("head_repository", {"full_name": "attacker/repo"}), ("head_repository", None),
                           ("head_sha", "x" * 40)]:
            changed = copy.deepcopy(self.run)
            changed[key] = value
            self.assertFalse(resolver.approved_run(changed, "owner/repo"), key)
        self.assertFalse(resolver.approved_run({}, "owner/repo"))

    def test_missing_expired_and_duplicate_artifacts(self):
        expired = {**self.artifact, "expired": True}
        with patch.object(resolver.subprocess, "run") as download:
            for items in ([], [expired], [self.artifact] * 2):
                with patch.object(resolver, "api", side_effect=[{"workflow_runs": [self.run]},
                                                               {"artifacts": items}, {"workflow_runs": []}]):
                    self.assertFalse(resolver.resolve("23", "/unused"))
            download.assert_not_called()

    def test_rejected_candidate_continues_to_trusted_refresh(self):
        refresh = {**self.run, "event": "schedule", "path": TRUSTED_REFRESH, "id": 41}
        for failure in (FileNotFoundError("download expired"), subprocess.CalledProcessError(3, ["restore"])):
            with self.subTest(failure=failure), \
                 patch.object(resolver, "api", side_effect=[{"workflow_runs": [self.run]},
                                                            {"workflow_runs": [refresh]}]), \
                 patch.object(resolver, "restore_run", side_effect=[failure, True]) as restore:
                self.assertTrue(resolver.resolve("23", "/unused"))
                self.assertEqual([call.args[0] for call in restore.call_args_list], [self.run, refresh])

    def test_cold_consumer_restores_matching_compatibility_artifact(self):
        with tempfile.TemporaryDirectory() as temporary:
            prefix = Path(temporary) / "deps"
            saved = Path(temporary) / "artifact"
            saved.mkdir()
            for name in ["llvm/bin", "gc/include"]:
                (prefix / name).mkdir(parents=True)
            (prefix / "llvm/bin/clang").write_text("trusted compiler fixture")
            (prefix / "complete").write_text(STAMP)
            expected = {"fixture": "exact", "prefix": str(prefix), "source": SOURCE}
            approved = {"repository": "owner/repo", "run_id": "42", "commit": "a" * 40,
                        "ref": "refs/heads/main", "workflow": "owner/repo/" + COMPATIBILITY + "@refs/heads/main"}
            with tarfile.open(saved / "dependencies.tar.gz", "w:gz") as archive:
                for name in ["llvm", "gc", "complete"]:
                    archive.add(prefix / name, arcname=name)
            manifest = {"identity": expected, "producer": approved,
                        "sha256": bundle.digest(saved / "dependencies.tar.gz")}
            (saved / "manifest.json").write_text(json.dumps(manifest))
            shutil.rmtree(prefix)
            invoked = []

            def transfer(argv, check):
                invoked.append(argv)
                if argv[:3] == ["gh", "run", "download"]:
                    destination = Path(argv[argv.index("--dir") + 1])
                    for name in ["manifest.json", "dependencies.tar.gz"]:
                        shutil.copyfile(saved / name, destination / name)
                else:
                    self.assertEqual(argv[2], "restore")
                    with patch.object(bundle, "identity", return_value=expected), patch.object(sys, "argv", argv[1:]):
                        bundle.main()

            wrong_sdk = {**manifest, "identity": {**expected, "sdk": "other"}}
            tag = {**manifest, "producer": {**approved, "ref": "refs/tags/main"}}
            wrong_workflow = {**manifest, "producer": {**approved, "workflow":
                              "owner/repo/" + TRUSTED_REFRESH + "@refs/heads/main"}}
            for candidate in (wrong_sdk, tag, wrong_workflow, manifest):
                with self.subTest(candidate=candidate):
                    (saved / "manifest.json").write_text(json.dumps(candidate))
                    invoked.clear()
                    responses = [{"workflow_runs": [self.run]}, {"artifacts": [self.artifact]},
                                 {"workflow_runs": []}]
                    with patch.object(resolver, "api", side_effect=responses) as api, \
                         patch.object(resolver.subprocess, "run", side_effect=transfer):
                        self.assertEqual(resolver.resolve("23", str(prefix)), candidate == manifest)
                    self.assertIn("/actions/workflows/compatibility.yml/runs?branch=main", api.call_args_list[0].args[0])
                    self.assertEqual(len(invoked), 2)
                    self.assertEqual(prefix.exists(), candidate == manifest)
            self.assertEqual((prefix / "llvm/bin/clang").read_text(), "trusted compiler fixture")

    def test_workflows_reprobe_every_restored_installation(self):
        workflow = (ROOT / ".github/workflows/compatibility.yml").read_text()
        self.assertEqual(workflow.count("tools/ci-prepare.sh --consume"), 3)
        self.assertNotIn("python3 tools/ci-bundle.py restore", workflow)
        self.assertEqual(workflow.count("tools/ci-provision.sh"), 3)
        preparation = (ROOT / ".github/workflows/prepare-toolchains.yml").read_text()
        self.assertEqual(preparation.count("tools/ci-prepare.sh"), 1)
        self.assertIn("llvm: [22, 23]", preparation)
        self.assertNotIn("contents: write", preparation)
        trusted = (ROOT / ".github/workflows/dependency-preparation.yml").read_text()
        self.assertIn("github.ref == 'refs/heads/main'", trusted)
        self.assertIn("github.event_name == 'schedule' || github.event_name == 'workflow_dispatch'", trusted)

    def test_compatibility_owns_main_push_preparation(self):
        workflows = ROOT / ".github/workflows"
        compatibility = (workflows / "compatibility.yml").read_text()
        refresh = (workflows / "dependency-preparation.yml").read_text()
        release = (workflows / "release.yml").read_text()
        self.assertIn("\n  pull_request:\n  push:\n    branches: [main]\n", compatibility)
        self.assertEqual(compatibility.count("uses: ./.github/workflows/prepare-toolchains.yml"), 1)
        triggers = refresh.split("\non:\n", 1)[1].split("\npermissions:", 1)[0]
        self.assertNotIn("\n  push:", "\n" + triggers)
        self.assertIn("\n  schedule:", triggers)
        self.assertIn("\n  workflow_dispatch:", triggers)
        self.assertIn("uses: ./.github/workflows/compatibility.yml", release)
        self.assertIn("rehearsal: true", release)


class PreparationTests(unittest.TestCase):
    def fixture(self, work, major):
        tools = work / "tools"
        tools.mkdir()
        for name in ("ci-prepare.sh", "ci-bundle.py", "log.sh"):
            shutil.copy2(ROOT / "tools" / name, tools / name)
        # Stub only the external resolution/build boundary.
        (tools / "ci-resolve.py").write_text("import sys\nsys.exit(3)\n")
        provision = tools / "ci-provision.sh"
        provision.write_text(
            "#!/usr/bin/env bash\nset -eu\n"
            "if [ \"$1\" = --identity ]; then printf '%s\\n' \"$FIXTURE_SOURCE\"; exit 0; fi\n"
            "if [ ! -f \"$2/complete\" ]; then\n"
            " printf 'build %s\\n' \"$1\" >> \"$FIXTURE_EVENTS\"\n"
            " mkdir -p \"$2/llvm/bin\" \"$2/gc/include\"\n"
            " printf 'compiler fixture\\n' > \"$2/llvm/bin/clang\"\n"
            " printf '%s' \"$FIXTURE_STAMP\" > \"$2/complete\"\nfi\n"
            "printf 'probe %s\\n' \"$1\" >> \"$FIXTURE_EVENTS\"\n")
        provision.chmod(0o700)
        environment = {**os.environ, "FIXTURE_SOURCE": SOURCE.replace("23.1.0", major + ".1.0"),
                       "FIXTURE_STAMP": STAMP.replace("23.1.0", major + ".1.0"),
                       "FIXTURE_EVENTS": str(work / "events"), "EMIT_VERBOSITY": "quiet"}
        environment.pop("MACOSX_DEPLOYMENT_TARGET", None)
        result = subprocess.run(["bash", str(tools / "ci-prepare.sh"), major, str(work / "deps"),
                                 str(work / "artifact")], env=environment, capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        shutil.rmtree(work / "deps")
        (work / "events").unlink()
        return tools, environment

    def consume(self, tools, environment, work, major):
        return subprocess.run(["bash", str(tools / "ci-prepare.sh"), "--consume", major,
                               str(work / "deps"), str(work / "artifact")],
                              env=environment, capture_output=True, text=True)

    def test_consumer_on_another_runner_image_prepares_its_own(self):
        with tempfile.TemporaryDirectory(prefix="emit preparation ") as temporary:
            work = Path(temporary)
            tools, environment = self.fixture(work, "23")
            # The deployment target is one identity field a runner image can change.
            skewed = {**environment, "MACOSX_DEPLOYMENT_TARGET": "skewed", "EMIT_VERBOSITY": "default"}
            result = self.consume(tools, skewed, work, "23")
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("deployment", result.stderr)
            self.assertIn("prepared bundle is for another runner image", result.stderr)
            self.assertEqual(result.stdout, "")
            self.assertEqual((work / "events").read_text().splitlines(), ["build 23", "probe 23"])

    def test_consumer_with_matching_identity_only_restores(self):
        with tempfile.TemporaryDirectory(prefix="emit preparation ") as temporary:
            work = Path(temporary)
            tools, environment = self.fixture(work, "22")
            result = self.consume(tools, environment, work, "22")
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertFalse((work / "events").exists())
            self.assertTrue((work / "deps/complete").is_file())

    def test_consumer_never_replaces_a_damaged_bundle(self):
        with tempfile.TemporaryDirectory(prefix="emit preparation ") as temporary:
            work = Path(temporary)
            tools, environment = self.fixture(work, "23")
            with (work / "artifact/dependencies.tar.gz").open("ab") as output:
                output.write(b"corrupt")
            result = self.consume(tools, environment, work, "23")
            self.assertEqual(result.returncode, 1, result.stderr)
            self.assertIn("checksum", result.stderr)
            self.assertFalse((work / "events").exists())
            self.assertFalse((work / "deps").exists())

    def test_forced_miss_builds_each_recipe_once_and_consumers_only_restore_and_probe(self):
        for major in ("22", "23"):
            with self.subTest(major=major), tempfile.TemporaryDirectory(prefix="emit preparation ") as temporary:
                work = Path(temporary)
                tools = work / "tools"
                tools.mkdir()
                for name in ("ci-prepare.sh", "ci-bundle.py", "ci-resolve.py", "log.sh"):
                    shutil.copy2(ROOT / "tools" / name, tools / name)
                # Simulate the Actions API and download boundary. Publish the
                # fixture only after its compatibility run has completed.
                gh = work / "gh"
                gh.write_text(f"#!{sys.executable}\n" + """import json, os, shutil, sys
from pathlib import Path

artifact = Path(os.environ["FIXTURE_PUBLISHED"])
args = sys.argv[1:]
repository = "owner/repo"
if args[0] == "api":
    if "/artifacts?" in args[1]:
        print(json.dumps({"artifacts": [{"name": os.environ["FIXTURE_ARTIFACT_NAME"], "expired": False}]}))
    else:
        runs = []
        if "/compatibility.yml/runs?" in args[1] and artifact.is_dir():
            runs = [{"conclusion": "success", "status": "completed", "head_branch": "main",
                     "event": "push", "path": ".github/workflows/compatibility.yml", "id": 42,
                     "head_sha": "a" * 40, "repository": {"full_name": repository},
                     "head_repository": {"full_name": repository}}]
        print(json.dumps({"workflow_runs": runs}))
elif args[:3] == ["run", "download", "42"]:
    assert args[args.index("--repo") + 1] == repository
    assert args[args.index("--name") + 1] == os.environ["FIXTURE_ARTIFACT_NAME"]
    shutil.copytree(artifact, args[args.index("--dir") + 1], dirs_exist_ok=True)
else:
    sys.exit(2)
""")
                gh.chmod(0o700)
                source = SOURCE.replace("23.1.0", major + ".1.0")
                stamp = STAMP.replace("23.1.0", major + ".1.0")
                provision = tools / "ci-provision.sh"
                provision.write_text(
                    "#!/usr/bin/env bash\nset -eu\n"
                    "if [ \"$1\" = --identity ]; then printf '%s\\n' \"$FIXTURE_SOURCE\"; exit 0; fi\n"
                    "if [ ! -f \"$2/complete\" ]; then\n"
                    " printf 'build %s\\n' \"$1\" >> \"$FIXTURE_EVENTS\"\n"
                    " mkdir -p \"$2/llvm/bin\" \"$2/gc/include\"\n"
                    " printf 'compiler fixture\\n' > \"$2/llvm/bin/clang\"\n"
                    " printf '%s' \"$FIXTURE_STAMP\" > \"$2/complete\"\nfi\n"
                    "test \"$(cat \"$2/complete\")\" = \"${FIXTURE_STAMP%$'\\n'}\"\n"
                    "printf 'probe %s\\n' \"$1\" >> \"$FIXTURE_EVENTS\"\n")
                provision.chmod(0o700)
                events = work / "events"
                prefix = work / "deps"
                artifact = work / "artifact"
                published = work / "published"
                environment = {**os.environ, "FIXTURE_SOURCE": source,
                               "FIXTURE_STAMP": stamp, "FIXTURE_EVENTS": str(events),
                               "EMIT_VERBOSITY": "default", "PATH": f"{work}{os.pathsep}{os.environ['PATH']}",
                               "FIXTURE_PUBLISHED": str(published), "FIXTURE_ARTIFACT_NAME": f"toolchain-Linux-X64-{major}",
                               "RUNNER_OS": "Linux", "RUNNER_ARCH": "X64", "GITHUB_REPOSITORY": "owner/repo",
                               "GITHUB_REF": "refs/heads/main", "GITHUB_SHA": "a" * 40, "GITHUB_RUN_ID": "42",
                               "GITHUB_WORKFLOW_REF": f"owner/repo/{COMPATIBILITY}@refs/heads/main"}
                result = subprocess.run(["bash", str(tools / "ci-prepare.sh"), major,
                                         str(prefix), str(artifact)], env=environment,
                                        capture_output=True, text=True)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn("exact pinned source recipe", result.stderr)
                prefix.rename(work / "producer-install")
                for consumer in ("native", "archive", "verification"):
                    # The identical private prefix is initially absent on each
                    # runner. No cache or producer installation is available.
                    self.assertFalse(prefix.exists(), consumer)
                    result = subprocess.run([sys.executable, str(tools / "ci-bundle.py"),
                                             "restore", major, str(prefix), str(artifact)],
                                            env=environment, capture_output=True, text=True)
                    self.assertEqual(result.returncode, 0, result.stderr)
                    subprocess.run([str(provision), major, str(prefix)],
                                   env=environment, check=True)
                    self.assertEqual((prefix / "complete").read_text(), stamp)
                    shutil.rmtree(prefix)
                artifact.rename(published)
                later = {**environment, "GITHUB_RUN_ID": "43", "GITHUB_SHA": "b" * 40}
                result = subprocess.run(["bash", str(tools / "ci-prepare.sh"), major,
                                         str(prefix), str(work / "later-bundle")], env=later,
                                        capture_output=True, text=True)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn(f"from {COMPATIBILITY} run 42", result.stderr)
                self.assertEqual((prefix / "complete").read_text(), stamp)
                self.assertEqual(events.read_text().splitlines(),
                                 ["build " + major] + ["probe " + major] * 5)


if __name__ == "__main__":
    unittest.main()
