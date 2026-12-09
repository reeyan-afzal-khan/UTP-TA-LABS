#!/bin/sh
set -eu

case "$(uname -s)" in
    Darwin) platform=mac ;;
    Linux) platform=linux ;;
    *) printf '%s\n' 'Use setup.bat on Windows, or run this script on macOS or Linux.' >&2; exit 1 ;;
esac

if [ "$#" -eq 0 ]; then
    set -- setup
fi
exec sh "$(dirname "$0")/$platform/odoo.sh" "$@"
