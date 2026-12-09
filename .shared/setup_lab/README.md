# Shared lab setup

The Python launchers in this directory are used by Artificial Intelligence, FinTech Innovation, and Machine Learning. Students run the launchers in their course's `setup_lab/` folder.

The shared launcher locates Python and creates or reuses the course's `.venv`. It installs the course's `setup_lab/requirements.txt`, checks package dependencies, and runs `setup_lab/check.py`. The `--check` option runs the verification against the existing environment.

For a new Python course, follow an existing course's `setup.bat` and `setup.sh` wrappers. Keep its dependency list, smoke check, and platform instructions in that course's own `setup_lab/` folder. When a course needs Linux-specific wheels, `requirements-linux.txt` is installed first on Linux.
