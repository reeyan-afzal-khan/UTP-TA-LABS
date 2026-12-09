#!/bin/sh
set -eu

usage() {
    printf '%s\n' 'Usage: sh setup.sh [--check | --smoke | --install-wireshark | --ensp | --help]' \
        'The default checks Lab 1. --smoke verifies a real loopback HTTP capture.' \
        'For Labs 2-9, use the classroom Windows environment.'
}

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

if [ "$#" -gt 1 ]; then
    usage >&2
    exit 2
fi
system=$(uname -s)
mode=--check
if [ "$#" -eq 1 ]; then
    mode=$1
fi
case $mode in
    --check|--smoke) ;;
    --help) usage; exit 0 ;;
    --install-wireshark)
        case $system in
            Darwin)
                open 'https://www.wireshark.org/download.html'
                printf '%s\n' 'Install the signed macOS package and ChmodBPF. Then rerun setup.sh --check.'
                exit 0
                ;;
            Linux)
                command -v apt-get >/dev/null 2>&1 || fail 'Install Wireshark using your distribution package manager, then rerun setup.sh --check.'
                sudo apt-get install wireshark python3 curl
                ;;
            *) fail 'See setup_lab/README.md for Wireshark installation.' ;;
        esac
        ;;
    --ensp) fail 'Run setup.bat --ensp inside the instructor-approved Windows environment for the classic eNSP labs.' ;;
    *) usage >&2; exit 2 ;;
esac

setup_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
dumpcap=${DCN_DUMPCAP_EXE:-$(command -v dumpcap || true)}
if [ -z "$dumpcap" ] && [ "$system" = Darwin ]; then
    for candidate in '/Applications/Wireshark.app/Contents/MacOS/dumpcap' "${HOME:-}/Applications/Wireshark.app/Contents/MacOS/dumpcap"; do
        if [ -x "$candidate" ]; then
            dumpcap=$candidate
            break
        fi
    done
fi
[ -n "$dumpcap" ] && [ -x "$dumpcap" ] || fail 'Install Wireshark, then rerun the check. See setup_lab/README.md.'

python=${DCN_PYTHON_EXE:-python3}
if ! command -v "$python" >/dev/null 2>&1 || ! "$python" -c 'import sys; sys.exit(sys.version_info < (3, 10))'; then
    fail 'Use Python 3.10 or newer. Install Python or set DCN_PYTHON_EXE to its full path.'
fi
set -- --dumpcap "$dumpcap"
if [ "$mode" = --smoke ]; then
    set -- "$@" --smoke
fi
exec "$python" -B "$setup_dir/check_lab1.py" "$@"
