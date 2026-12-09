# Set up the Algorithms & Data Structures labs

The lab programs use C++17. The setup installs missing compiler and editor tools, prepares a separate `UTP-ADS` project, and compiles and runs a small C++ program.

## 1. Run the setup

Open the course's `setup_lab` directory in a terminal.

| Platform | Command | Compiler and debugger |
| --- | --- | --- |
| Windows PowerShell | `.\setup.bat` | GCC and GDB from MSYS2 UCRT64. The script uses winget if MSYS2 is missing. |
| macOS | `sh setup.sh` | Apple Clang and LLDB from the Command Line Tools. Complete Apple's installer when prompted, then rerun setup. |
| Linux or WSL | `sh setup.sh` | GCC and GDB from apt, dnf, pacman, or zypper. The package manager may ask for your password. |

On Windows you can also double-click `setup.bat`. It recognizes an existing `g++.exe` on your path or uses the default MSYS2 installation at `C:\msys64`. If you installed MSYS2 elsewhere, set `MSYS2_ROOT` to that folder before starting setup. The script adds the selected MSYS2 UCRT64 bin folder to your Windows user path so the compiler and its runtime are available.

The setup offers to install VS Code through winget on Windows, Homebrew on macOS, or Snap on Linux, when available. It installs Microsoft's C/C++ extension when it finds the VS Code command-line program. In WSL, use Windows VS Code with the WSL extension. [Visual Studio Code setup](https://code.visualstudio.com/docs/setup/setup-overview)

### Options

| Option | Effect |
| --- | --- |
| Project folder | Choose a folder such as `D:\Uni\UTP-ADS` or `~/uni/UTP-ADS`. The default is `UTP-ADS` in your home directory. |
| `--check` | Report the compiler, debugger, and editor tools and run the C++17 test in a temporary folder. |
| `--no-install` | Use existing tools while preparing the project. On Windows, this can still add the detected MSYS2 UCRT64 bin folder to your user path. |
| `--no-open` | Leave VS Code closed at the end of setup. |
| `--yes` | Skip the setup script's installation confirmation. |
| `--help` | Show command usage. |

## 2. Confirm the setup

Look for `result   : ready for the labs` from the C++17 test. A compiler is enough for the terminal workflow. VS Code, its C/C++ extension, and the matching debugger are needed for the full editor workflow.

Open your `UTP-ADS` project directory in VS Code and copy the example you want to run into its matching lab folder. Open the C++ file, then press **Ctrl+Shift+B** (**Cmd+Shift+B** on macOS) to build and run it. Use **F5** to debug and **F9** to set a breakpoint. The [first-lab walkthrough](../README.md#2-run-the-first-lab) includes a terminal example.

### Project files

```text
UTP-ADS/
  .vscode/          compiler, build task, debugger, and extension settings
  Lab01/ ... Lab11/ one workspace per lab
  README.md         project instructions
  .gitignore        rules for generated files
```

The setup keeps any existing project README and Git ignore file. When a local VS Code file differs from the template, setup keeps a numbered backup if needed, such as `tasks.json.bak.2`. Compare the backup with the new [settings](vscode) before restoring local edits.

## If you get stuck

| What you see | What to do |
| --- | --- |
| The terminal cannot find `g++` on Windows | Reopen your terminal and VS Code, then run `where.exe g++`. If MSYS2 is missing, install it or use an existing GCC installation. [MSYS2 installation guide](https://www.msys2.org/) |
| pacman failed during Windows setup | Open **MSYS2 UCRT64** and run `pacman -Syu`. If prompted, close the shell, reopen it, and run the update again. Then rerun setup. |
| macOS cannot find `clang++` | Run `xcode-select --install`, complete the install, and rerun setup. |
| Linux uses another package manager | Install `g++` and `gdb` with your distribution's package manager, then run `sh setup.sh --check`. |
| VS Code has no build or debug task | Open the configured `UTP-ADS` folder, open a lab source file, and confirm that Microsoft's C/C++ extension is installed. |
