"""Create and verify an isolated Python environment for a course."""

import argparse
from pathlib import Path
import subprocess
import sys


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("course", type=Path, help="path to the course folder")
    parser.add_argument("--check", action="store_true", help="verify the existing environment without installing")
    args = parser.parse_args()

    course = args.course.resolve()
    setup = course / "setup_lab"
    requirements = setup / "requirements.txt"
    check = setup / "check.py"
    if not requirements.is_file() or not check.is_file():
        parser.error(f"Missing setup_lab/requirements.txt or setup_lab/check.py in {course}")

    environment = course / ".venv"
    executable = environment / ("Scripts/python.exe" if sys.platform == "win32" else "bin/python")
    linux_requirements = setup / "requirements-linux.txt"
    try:
        if not args.check:
            if not executable.is_file():
                print(f"Creating {environment}", flush=True)
                subprocess.run([sys.executable, "-m", "venv", str(environment)], cwd=course, check=True)
            install = [str(executable), "-m", "pip", "--disable-pip-version-check", "install", "--no-input", "-r"]
            if sys.platform == "linux" and linux_requirements.is_file():
                subprocess.run([*install, str(linux_requirements)], cwd=course, check=True)
            subprocess.run([*install, str(requirements)], cwd=course, check=True)

        if not executable.is_file():
            parser.exit(1, f"Course environment is missing. Run the setup script without --check to create {environment}.\n")

        print(f"Checking {course.name} with {executable}", flush=True)
        subprocess.run([str(executable), "-B", "-m", "pip", "--disable-pip-version-check", "check"], cwd=course, check=True)
        subprocess.run([str(executable), "-B", str(check)], cwd=course, check=True)
    except (OSError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"Course setup failed: {error}\nSee {setup / 'README.md'} for troubleshooting.\n")


if __name__ == "__main__":
    main()
