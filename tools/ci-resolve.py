#!/usr/bin/env python3
"""Resolve only successful default-branch dependency preparation artifacts."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

WORKFLOW_EVENTS = {
    ".github/workflows/compatibility.yml": {"push"},
    # Keep successful push artifacts from before the separate push trigger was removed.
    ".github/workflows/dependency-preparation.yml": {"push", "schedule", "workflow_dispatch"},
}


def say(message):
    if os.environ.get("EMIT_VERBOSITY", "default") not in {"quiet", "q", "0"}:
        print("ci: " + message, file=sys.stderr)


def approved_run(run, repository):
    return (run.get("conclusion") == "success" and run.get("status") == "completed"
            and run.get("head_branch") == "main"
            and run.get("event") in WORKFLOW_EVENTS.get(run.get("path"), ())
            and (run.get("repository") or {}).get("full_name") == repository
            and (run.get("head_repository") or {}).get("full_name") == repository
            and type(run.get("id")) is int and run["id"] > 0
            and re.fullmatch("[0-9a-f]{40}", run.get("head_sha") or "") is not None)


def api(path):
    return json.loads(subprocess.check_output(["gh", "api", path], text=True))


def approved_runs(repository):
    for path in WORKFLOW_EVENTS:
        workflow = Path(path).name
        try:
            runs = api(f"repos/{repository}/actions/workflows/{workflow}/runs?branch=main&status=success&per_page=20")
        except (OSError, ValueError, subprocess.CalledProcessError) as error:
            say(f"list trusted dependency runs for {workflow} -> unavailable: {error}")
            continue
        for run in runs.get("workflow_runs", []):
            if run.get("path") == path and approved_run(run, repository):
                yield run


def restore_run(run, repository, name, major, prefix):
    run_id = str(run["id"])
    artifacts = api(f"repos/{repository}/actions/runs/{run_id}/artifacts?per_page=100")
    matches = [item for item in artifacts.get("artifacts", [])
               if item.get("name") == name and item.get("expired") is False]
    if len(matches) != 1:
        return False
    with tempfile.TemporaryDirectory(prefix="emit-trusted-bundle-") as temporary:
        subprocess.run(["gh", "run", "download", run_id, "--repo", repository,
                        "--name", name, "--dir", temporary], check=True)
        approved = {"repository": repository, "run_id": run_id, "commit": run["head_sha"],
                    "ref": "refs/heads/main", "workflow": f"{repository}/{run['path']}@refs/heads/main"}
        subprocess.run([sys.executable, str(Path(__file__).with_name("ci-bundle.py")), "restore", major,
                        prefix, temporary, "--producer", json.dumps(approved)], check=True)
    say(f"resolve approved dependency {name} from {run['path']} run {run_id} -> {prefix}")
    return True


def resolve(major, prefix):
    repository = os.environ["GITHUB_REPOSITORY"]
    name = f"toolchain-{os.environ['RUNNER_OS']}-{os.environ['RUNNER_ARCH']}-{major}"
    for run in approved_runs(repository):
        try:
            if restore_run(run, repository, name, major, prefix):
                return True
        except (OSError, ValueError, subprocess.CalledProcessError) as error:
            say(f"reject dependency {name} from run {run['id']}: {error}")
    return False


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("major", choices=["22", "23"])
    parser.add_argument("prefix")
    args = parser.parse_args()
    try:
        found = resolve(args.major, args.prefix)
    except (OSError, KeyError, ValueError, subprocess.CalledProcessError) as error:
        say(f"trusted dependency unavailable/rejected: {error}")
        found = False
    if not found:
        say("resolve trusted dependencies -> exact source fallback")
        sys.exit(3)
