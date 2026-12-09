#!/bin/sh
set -eu

case "${1:-}" in
    --help|-h)
        printf '%s\n' 'Usage: sh setup_lab/setup.sh [--check] [--labs-only]' \
            '       sh setup_lab/setup.sh --run LAB_SCRIPT.R' \
            'Set RSCRIPT to select a particular installation of R.'
        exit 0
        ;;
esac

rscript=${RSCRIPT:-Rscript}
if ! command -v "$rscript" >/dev/null 2>&1; then
    printf '%s\n' 'Rscript was not found. Install R from https://cran.r-project.org/.' \
        'For a custom installation, set RSCRIPT to the full path to Rscript and retry.' >&2
    exit 1
fi

cd "$(dirname "$0")/.."
exec "$rscript" --vanilla setup_lab/setup.R "$@"
