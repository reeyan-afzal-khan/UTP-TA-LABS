#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec sh "$script_dir/../../.shared/setup_lab/python-env.sh" "$script_dir/.." "$@"
