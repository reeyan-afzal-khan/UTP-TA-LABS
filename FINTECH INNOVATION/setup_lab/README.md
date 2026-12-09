# Set up the FinTech Innovation labs

Run the commands from the course folder in a full clone of this repository. Start with 64-bit
[Python 3.12, 3.13, or 3.14](https://www.python.org/downloads/) and an internet connection for the initial
package install. On Debian or Ubuntu, install your distribution's Python `venv` support if needed.

| Terminal | Set up or repair | Check an existing setup |
| --- | --- | --- |
| Windows PowerShell or Command Prompt | `.\setup_lab\setup.bat` | `.\setup_lab\setup.bat --check` |
| macOS or Linux | `sh setup_lab/setup.sh` | `sh setup_lab/setup.sh --check` |

The setup creates or reuses `.venv`, installs the course packages, and checks that they load.
`--check` verifies the existing environment without installing packages or running labs.

## Run a lab script

Use the course interpreter from this folder. Lab 1 produces `results/lab01/value_chain.csv` and
`results/lab01/evidence_template.csv`. The scripts create their synthetic fixtures when run.

```powershell
.\.venv\Scripts\python.exe all_experiments/lab01_unbundling_scorecard.py
```

```sh
./.venv/bin/python all_experiments/lab01_unbundling_scorecard.py
```

## If you get stuck

| What you see | What to do |
| --- | --- |
| Python is unavailable or opens the Microsoft Store | Install Python, then reopen your terminal. To select a specific installation, set `UTP_LAB_PYTHON` to the full path of its Python executable before rerunning setup. |
| `No module named venv` or `ensurepip is not available` | Install the `venv` package for your Python version. On Debian or Ubuntu, start with `sudo apt install python3-venv`. |
| `--check` reports a missing or incomplete environment | Run setup without `--check`. If you moved the course folder or removed the original Python installation, rename the old `.venv` and run setup again. |
| A script cannot import pandas or NumPy | Run it with the `.venv` interpreter shown above. |
| A lab asks for an input CSV | Run the worked script and look in `results/labNN/` for the generated fixture. |

[Return to the course guide](../README.md)
