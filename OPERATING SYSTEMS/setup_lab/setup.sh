#!/bin/sh
set -eu

usage() {
    cat <<'EOF'
Usage: sh setup.sh [--check | --yes | --shell]
  --check  Check existing tools and run lab checks without installing anything.
  --yes    Install missing packages without the setup confirmation.
  --shell  Open the prepared Ubuntu lab shell on macOS.
EOF
}

mode=${1:-setup}
if [ "$#" -gt 1 ]; then usage >&2; exit 2; fi
case $mode in
    --help|-h) usage; exit 0 ;;
    setup|--check|--yes|--shell) ;;
    *) usage >&2; exit 2 ;;
esac

here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
course=$(CDPATH='' cd -- "$here/.." && pwd)

confirm() {
    if [ "$mode" = --yes ]; then return; fi
    printf '%s [y/N] ' "$1"
    read -r answer || exit 1
    case $answer in
        y|Y|yes|YES) ;;
        *) exit 1 ;;
    esac
}

run_macos() {
    image=utp-os-lab:ubuntu-24.04
    if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
        printf '%s\n' 'Install and start Docker Desktop, then rerun setup. See setup_lab/README.md.' >&2
        exit 1
    fi

    case $mode in
        setup|--yes)
            confirm 'Build the Ubuntu lab image with Docker?'
            docker build --tag "$image" --build-arg "LAB_UID=$(id -u)" \
                --build-arg "LAB_GID=$(id -g)" "$here"
            ;;
        *)
            if ! docker image inspect "$image" >/dev/null 2>&1; then
                printf '%s\n' 'Run sh setup_lab/setup.sh from the course directory to build the Ubuntu image.' >&2
                exit 1
            fi
            ;;
    esac

    if [ "$mode" = --shell ]; then
        exec docker run --rm --pull=never -it --volume "$course:/course" "$image" /bin/bash
    fi
    docker run --rm --pull=never --volume "$course:/course:ro" "$image" \
        /bin/sh setup_lab/setup.sh --check
    printf '%s\n' 'From the course directory, run sh setup_lab/setup.sh --shell to start the labs.'
}

case $(uname -s) in
    Darwin) run_macos; exit ;;
    Linux) ;;
    *) printf '%s\n' 'Open Ubuntu on WSL 2 or run setup.bat from Windows.' >&2; exit 1 ;;
esac
if [ "$mode" = --shell ]; then
    printf '%s\n' 'Run the labs directly in this Linux terminal.' >&2
    exit 2
fi

missing_tools() {
    for tool in bash gcc gdb git hostname ipcs ipcrm make ps ssh vim; do
        command -v "$tool" >/dev/null 2>&1 || printf '%s ' "$tool"
    done
}

as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    else
        printf '%s\n' 'Ask the system administrator to install the packages in setup_lab/packages.txt.' >&2
        return 1
    fi
}

install_linux_tools() {
    if ! command -v apt-get >/dev/null 2>&1; then
        printf '%s\n' 'Install the listed commands with your distribution package manager, then run --check.' >&2
        return 1
    fi
    confirm 'Install the course packages using apt?'
    set --
    while IFS= read -r package; do set -- "$@" "$package"; done < "$here/packages.txt"
    as_root apt-get update
    as_root apt-get install -y "$@"
}

missing=$(missing_tools)
if [ -n "$missing" ]; then
    printf 'Missing lab commands: %s\n' "$missing" >&2
    if [ "$mode" = --check ]; then
        printf '%s\n' 'On Ubuntu or Debian, rerun without --check to install the missing tools.' >&2
        exit 1
    fi
    install_linux_tools
    missing=$(missing_tools)
    if [ -n "$missing" ]; then printf 'Still missing: %s\n' "$missing" >&2; exit 1; fi
fi

work=$(mktemp -d)
trap 'rm -f -- "$work/fork_demo" "$work/threads_demo"; rmdir -- "$work"' EXIT

gcc -std=c11 -Wall -Wextra "$course/all_experiments/Lab01/fork_demo.c" -o "$work/fork_demo"
fork_result=$("$work/fork_demo")
printf '%s\n' "$fork_result" | grep -F 'Parent: child exited with status 0'

gcc -std=c11 -Wall -Wextra -pthread "$course/all_experiments/Lab06/threads_demo.c" -o "$work/threads_demo"
thread_result=$("$work/threads_demo")
printf '%s\n' "$thread_result" | grep -F 'Actual  : 400000'

ps -eo pid,ppid,stat,%cpu,comm --sort=-%cpu >/dev/null
ipcs -m >/dev/null
printf '%s\n' 'Ready for the Operating Systems labs.'
