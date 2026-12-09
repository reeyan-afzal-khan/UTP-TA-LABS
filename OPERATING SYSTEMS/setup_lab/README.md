# Set up the Operating Systems labs

The labs use Linux to inspect real processes, threads, System V shared memory, and file permissions. Run the setup for your platform from a full copy of the course repository.

## 1. Choose a Linux environment

### Windows with Ubuntu on WSL 2

In an Administrator PowerShell window, install Ubuntu on WSL if needed. Restart if prompted, open **Ubuntu** from the Start menu, and create your Linux account. Confirm the distribution name and WSL version from PowerShell. [Microsoft WSL installation guide](https://learn.microsoft.com/en-us/windows/wsl/install)

```powershell
wsl --install -d Ubuntu
wsl --list --verbose
```

From the `OPERATING SYSTEMS` directory of a Windows checkout, run the setup from an ordinary PowerShell window.

```powershell
.\setup_lab\setup.bat
.\setup_lab\setup.bat --check
```

The Windows script launches a registered distribution named `Ubuntu`. If your WSL 2 distribution has a different name, set `$env:UTP_OS_WSL_DISTRO` to the name shown by `wsl --list --verbose` before running it. The script installs missing Linux packages inside that distribution.

For day-to-day lab work, open Ubuntu and keep your working copy in its Linux home directory so GCC, file permissions, and links use the Linux filesystem. If you cloned the repository there already, go straight to the Unix command below. To set up a fresh working copy inside Ubuntu, run these commands.

```sh
sudo apt-get update
sudo apt-get install git ca-certificates
cd ~
git clone https://github.com/reeyan-afzal-khan/UTP-TA-LABS.git
cd 'UTP-TA-LABS/OPERATING SYSTEMS'
sh setup_lab/setup.sh
```

### macOS with Docker Desktop

Install Docker Desktop for your Mac and open it. From the `OPERATING SYSTEMS` directory in macOS Terminal, build the Ubuntu lab image, verify it, and open its Linux shell. [Docker Desktop installation guide](https://docs.docker.com/desktop/setup/install/mac-install/)

```sh
sh setup_lab/setup.sh
sh setup_lab/setup.sh --check
sh setup_lab/setup.sh --shell
```

The shell starts in `/course`, which is the course directory on your Mac. Files saved under `/course` are available from macOS. Use Git from the host checkout when handing in your work. Type `exit` to leave Linux and use `--shell` to return later. If your lecturer requires a full Linux desktop or Linux filesystem semantics for a lab, run the Linux steps inside an Ubuntu virtual machine.

### Linux or an Ubuntu virtual machine

Open the `OPERATING SYSTEMS` directory in your terminal and run the setup.

```sh
sh setup_lab/setup.sh
sh setup_lab/setup.sh --check
```

On Ubuntu and Debian, the script asks before installing [the course packages](packages.txt) through `apt`. On other Linux distributions, install the commands reported by `--check` with your own package manager. Both scripts accept `--yes` for unattended setup and `--help` for usage.

## 2. Confirm the setup

The check looks for GCC, Bash, Vim, Make, GDB, Git, SSH, and the Linux `ps` and IPC utilities. It builds and runs the Lab 1 process example and the Lab 6 pthread example in a temporary directory. Look for `Ready for the Operating Systems labs.` and then follow the [first-lab instructions](../README.md#2-run-the-first-lab).

## If you get stuck

| What you see | What to do |
| --- | --- |
| WSL cannot find `Ubuntu` | Run `wsl --list --verbose`. Open the distribution once to finish account setup, then use its registered name. |
| Docker is installed but unavailable | Open Docker Desktop and wait for the engine to start. Verify with `docker info`. |
| `Mounts denied` from Docker | Allow Docker Desktop to share the directory containing your checkout, then retry. |
| The checkout is read-only inside Docker | Confirm that the Mac user who ran setup can write to the checkout, then run the setup again under that user before opening `--shell`. |
| `Missing lab commands` on Ubuntu or Debian | Run setup without `--check` and approve the package installation. |
| Shell scripts report `$'\r'` errors | Use the cloned files with LF line endings. Save copies as LF if your editor changed them. |
