# Set up the Artificial Intelligence labs

Run the commands from the course folder in a full clone of this repository. Start with 64-bit
[Python 3.12, 3.13, or 3.14](https://www.python.org/downloads/) and an internet connection for the initial
package install. On Debian or Ubuntu, install your distribution's Python `venv` support if needed.

| Terminal | Set up or repair | Check an existing setup |
| --- | --- | --- |
| Windows PowerShell or Command Prompt | `.\setup_lab\setup.bat` | `.\setup_lab\setup.bat --check` |
| macOS or Linux | `sh setup_lab/setup.sh` | `sh setup_lab/setup.sh --check` |

The setup creates or reuses `.venv`, installs the course packages, and checks that they load.
`--check` verifies the existing environment without installing packages or running labs.

## Start JupyterLab

Open a terminal in the course folder. Starting JupyterLab in `all_experiments/` keeps the shared
search package available to Labs 1–3.

```powershell
cd all_experiments
..\.venv\Scripts\python.exe -m jupyterlab
```

```sh
cd all_experiments
../.venv/bin/python -m jupyterlab
```

## Enable live OCR in Lab 6

Lab 6 uses the Tesseract OCR engine for live recognition. Install it using the line for your platform,
then open a new terminal and run `tesseract --version`.

| Platform | Install |
| --- | --- |
| Windows | `winget install --id UB-Mannheim.TesseractOCR -e` |
| macOS with Homebrew | `brew install tesseract` |
| Debian/Ubuntu | `sudo apt install tesseract-ocr` |

The notebook also finds the default Windows installation under `C:\Program Files\Tesseract-OCR`.
With the engine unavailable, it prints `OCR mode: cached` and uses the supplied `results/lab06/predictions.csv`.

## If you get stuck

| What you see | What to do |
| --- | --- |
| Python is unavailable or opens the Microsoft Store | Install Python, then reopen your terminal. To select a specific installation, set `UTP_LAB_PYTHON` to the full path of its Python executable before rerunning setup. |
| `No module named venv` or `ensurepip is not available` | Install the `venv` package for your Python version. On Debian or Ubuntu, start with `sudo apt install python3-venv`. |
| `--check` reports a missing or incomplete environment | Run setup without `--check`. If you moved the course folder or removed the original Python installation, rename the old `.venv` and run setup again. |
| A notebook cannot import `utils` | Start JupyterLab from `all_experiments/` using its course Python above. |
| Lab 6 still prints `OCR mode: cached` after installing Tesseract | Reopen the terminal and restart JupyterLab so it inherits the updated path. |

[Return to the course guide](../README.md)
