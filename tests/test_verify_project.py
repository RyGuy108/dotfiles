import json
import os
import pathlib
import subprocess
import sys
import tempfile
import unittest


SCRIPT = pathlib.Path(__file__).resolve().parents[1] / "scripts/verify-project.py"


class VerifyProjectTests(unittest.TestCase):
    def run_fixture(self, source: str):
        with tempfile.TemporaryDirectory() as temp:
            home = pathlib.Path(temp) / "home"
            project = pathlib.Path(temp) / "project"
            (project / ".agentic").mkdir(parents=True)
            home.mkdir()
            (project / ".agentic/checks.toml").write_text(source)
            result = subprocess.run(
                [sys.executable, str(SCRIPT), "--project", str(project)],
                env={**os.environ, "HOME": str(home)}, capture_output=True, text=True,
            )
            marker = "Evidence: "
            report = None
            if marker in result.stdout:
                report_path = pathlib.Path(result.stdout.split(marker)[-1].strip())
                report = json.loads(report_path.read_text())
                self.assertEqual(report_path.stat().st_mode & 0o777, 0o600)
                self.assertEqual(report_path.parent.stat().st_mode & 0o777, 0o700)
                for item in report["checks"]:
                    self.assertTrue(pathlib.Path(item["log"]).is_file())
            return result, report

    def test_records_passing_and_failing_checks(self):
        source = '''version = 1
[[checks]]
name = "pass"
argv = ["python3", "-c", "print('passed')"]
[[checks]]
name = "fail"
argv = ["python3", "-c", "raise SystemExit(7)"]
'''
        result, report = self.run_fixture(source)
        self.assertEqual(result.returncode, 1)
        self.assertEqual([item["passed"] for item in report["checks"]], [True, False])
        self.assertEqual(report["checks"][1]["exit_code"], 7)

    def test_times_out_long_running_check(self):
        source = '''version = 1
[[checks]]
name = "slow"
argv = ["python3", "-c", "import time; time.sleep(10)"]
timeout_seconds = 1
'''
        result, report = self.run_fixture(source)
        self.assertEqual(result.returncode, 1)
        self.assertTrue(report["checks"][0]["timed_out"])

    def test_rejects_command_directory_outside_project(self):
        source = '''version = 1
[[checks]]
name = "outside"
argv = ["python3", "-c", "print('bad')"]
cwd = ".."
'''
        result, report = self.run_fixture(source)
        self.assertEqual(result.returncode, 2)
        self.assertIsNone(report)
        self.assertIn("inside the project", result.stderr)


if __name__ == "__main__":
    unittest.main()
