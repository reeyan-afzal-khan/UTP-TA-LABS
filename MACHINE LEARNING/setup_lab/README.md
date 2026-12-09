# Set up the Machine Learning labs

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

Run the line for your terminal from the course folder. Open a notebook under `all_experiments/`.
Use the course's `.venv` interpreter when opening a notebook in VS Code.

```powershell
.\.venv\Scripts\python.exe -m jupyterlab
```

```sh
./.venv/bin/python -m jupyterlab
```

## PyTorch for Labs 7 and 8

Setup installs PyTorch where its current wheels are available. On Linux it uses PyTorch's CPU wheel
index to avoid pulling the CUDA runtime into a new environment. An ordinary CPU can run both labs.
On Apple Silicon, use a native `arm64` Python. If setup reports Intel macOS, run Labs 7 and 8 and
the PyTorch book demos inside a Linux VM or on a course-provided Linux machine. The other labs
can run in the local environment. [PyTorch macOS x86 support](https://dev-discuss.pytorch.org/t/pytorch-macos-x86-builds-deprecation-starting-january-2024/1690)

## If you get stuck

| What you see | What to do |
| --- | --- |
| Python is unavailable or opens the Microsoft Store | Install Python, then reopen your terminal. To select a specific installation, set `UTP_LAB_PYTHON` to the full path of its Python executable before rerunning setup. |
| `No module named venv` or `ensurepip is not available` | Install the `venv` package for your Python version. On Debian or Ubuntu, start with `sudo apt install python3-venv`. |
| `--check` reports a missing or incomplete environment | Run setup without `--check`. If you moved the course folder or removed the original Python installation, rename the old `.venv` and run setup again. |
| A notebook cannot import an installed package | Launch JupyterLab with the `.venv` Python shown above. In VS Code, choose that Python when selecting the notebook kernel. |
| PyTorch fails to install | Check the Python architecture. Use native `arm64` on Apple Silicon and consult the [PyTorch installation guide](https://pytorch.org/get-started/locally/) for your platform. |

[Return to the course guide](../README.md)
