#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
python=${UTP_LAB_PYTHON:-python3}
if ! command -v "$python" >/dev/null 2>&1; then
    printf '%s\n' 'Install Python 3 and reopen the terminal, or set UTP_LAB_PYTHON to its executable.' >&2
    exit 1
fi
exec "$python" "$script_dir/python-env.py" "$@"
