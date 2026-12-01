#!/usr/bin/env python3.12
"""Run a project's declared checks and keep private, reviewable evidence."""

import argparse
import datetime as dt
import json
import os
import pathlib
import re
import signal
import subprocess
import sys
import time
import tomllib
import uuid


def git(root: pathlib.Path, *args: str) -> str:
    result = subprocess.run(
        ["git", "-C", str(root), *args], capture_output=True, text=True, check=False
    )
    return result.stdout.strip() if result.returncode == 0 else ""


def read_checks(root: pathlib.Path, config_path: pathlib.Path) -> list[dict]:
    data = tomllib.loads(config_path.read_text())
    if data.get("version") != 1 or not isinstance(data.get("checks"), list):
        raise ValueError("Expected version = 1 and one or more [[checks]] entries")
    if not data["checks"]:
        raise ValueError("At least one [[checks]] entry is required")
    names = set()
    checks = []
    for item in data["checks"]:
        if not isinstance(item, dict):
            raise ValueError("Each check must be a table")
        name, argv = item.get("name"), item.get("argv")
        timeout = item.get("timeout_seconds", 600)
        cwd = item.get("cwd", ".")
        if not isinstance(name, str) or not re.fullmatch(r"[a-z][a-z0-9-]*", name):
            raise ValueError("Check names must use lowercase letters, numbers, and hyphens")
        if name in names:
            raise ValueError(f"Duplicate check name: {name}")
        if not isinstance(argv, list) or not argv or not all(isinstance(x, str) and x for x in argv):
            raise ValueError(f"{name}: argv must be a nonempty array of strings")
        if not isinstance(timeout, int) or not 1 <= timeout <= 3600:
            raise ValueError(f"{name}: timeout_seconds must be 1–3600")
        if not isinstance(cwd, str):
            raise ValueError(f"{name}: cwd must be a relative directory")
        check_dir = (root / cwd).resolve()
        if not check_dir.is_relative_to(root.resolve()) or not check_dir.is_dir():
            raise ValueError(f"{name}: cwd must be an existing directory inside the project")
        names.add(name)
        checks.append({"name": name, "argv": argv, "timeout": timeout, "cwd": check_dir})
    return checks


def run_check(spec: dict, index: int, output: pathlib.Path) -> dict:
    log = output / f"{index:02d}-{spec['name']}.log"
    start = time.monotonic()
    timed_out = False
    code = None
    with log.open("wb") as handle:
        os.chmod(log, 0o600)
        try:
            process = subprocess.Popen(
                spec["argv"], cwd=spec["cwd"], stdout=handle,
                stderr=subprocess.STDOUT, start_new_session=True,
                env={**os.environ, "CI": "1"},
            )
            try:
                code = process.wait(timeout=spec["timeout"])
            except subprocess.TimeoutExpired:
                timed_out = True
                os.killpg(process.pid, signal.SIGTERM)
                try:
                    process.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    os.killpg(process.pid, signal.SIGKILL)
                    process.wait()
        except OSError as error:
            handle.write(f"Could not start check: {error}\n".encode())
    return {
        "name": spec["name"], "argv": spec["argv"], "cwd": str(spec["cwd"]),
        "timeout_seconds": spec["timeout"], "exit_code": code,
        "timed_out": timed_out, "seconds": round(time.monotonic() - start, 2),
        "passed": code == 0 and not timed_out, "log": str(log),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", type=pathlib.Path, default=pathlib.Path.cwd())
    parser.add_argument("--config", default=".agentic/checks.toml")
    parser.add_argument("--only", action="append", default=[], metavar="CHECK")
    args = parser.parse_args()
    root = args.project.resolve()
    config_path = (root / args.config).resolve()
    if not config_path.is_relative_to(root) or not config_path.is_file():
        parser.error(f"Configuration must exist inside the project: {config_path}")
    try:
        checks = read_checks(root, config_path)
    except (OSError, ValueError, tomllib.TOMLDecodeError) as error:
        parser.error(str(error))
    selected = [item for item in checks if not args.only or item["name"] in args.only]
    if not selected or set(args.only) - {item["name"] for item in checks}:
        parser.error("--only must name configured checks")

    stamp = dt.datetime.now(dt.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    output = pathlib.Path.home() / ".local/state/agentic-verification" / root.name / f"{stamp}-{uuid.uuid4().hex[:6]}"
    output.mkdir(parents=True, mode=0o700)
    os.chmod(output, 0o700)
    report = {
        "project": str(root), "config": str(config_path),
        "started_at_utc": dt.datetime.now(dt.timezone.utc).isoformat(),
        "head": git(root, "rev-parse", "HEAD"),
        "branch": git(root, "branch", "--show-current"),
        "dirty": bool(git(root, "status", "--porcelain")),
        "checks": [],
    }
    for index, spec in enumerate(selected, 1):
        print(f"Running {spec['name']}...", flush=True)
        result = run_check(spec, index, output)
        report["checks"].append(result)
        print(f"  {'PASS' if result['passed'] else 'FAIL'} ({result['seconds']}s): {result['log']}", flush=True)
    report["passed"] = all(item["passed"] for item in report["checks"])
    summary = output / "summary.json"
    summary.write_text(json.dumps(report, indent=2) + "\n")
    os.chmod(summary, 0o600)
    print(f"Evidence: {summary}")
    return 0 if report["passed"] else 1


if __name__ == "__main__":
    sys.exit(main())
