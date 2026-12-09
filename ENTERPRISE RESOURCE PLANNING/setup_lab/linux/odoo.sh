#!/bin/sh
# Linux launcher. Run "sh setup_lab/setup.sh menu" for the menu, or "sh setup_lab/setup.sh" to set up.
# Needs nothing installed beyond curl or wget, and tar: on the first run it downloads a
# private Python into setup_lab/linux/runtime.
tools=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
platform=linux
. "$tools/../unix-paths.sh"
runtime="$UTP_ERP_HOME/runtime"
python="$runtime/python/bin/python3"
cd "$tools/../.." || exit 1

preflight "$@"

# Before anything is downloaded: PostgreSQL refuses to run as root, and files made as root
# would then get in the way of the normal user.
if [ "$(id -u)" = "0" ]; then
    echo "Please run this as your normal user, not as root or with sudo. PostgreSQL refuses to run as root."
    echo "If this computer has no other user, as a new WSL distro may not, add one and switch to it:"
    echo "  adduser yourname"
    echo "  su - yourname"
    exit 1
fi

# The Windows drive, seen from WSL. PostgreSQL refuses to keep its data there, because file
# permissions do not work on it, and finding that out would first take many slow minutes.
case "$tools" in
    /mnt/[a-z]/*)
        if grep -qi microsoft /proc/version 2>/dev/null; then
            echo "This course folder is on the Windows drive, which this Linux setup cannot use from WSL:"
            echo "  $(pwd)"
            echo "Do one of these instead:"
            echo '  - In Windows, run setup_lab\setup.bat. It does not need WSL.'
            echo "  - Copy the course folder into your Linux home folder, and run this there:"
            echo "      cp -r \"$(pwd)\" ~/"
            exit 1
        fi ;;
esac

bootstrap() {
    release="https://github.com/astral-sh/python-build-standalone/releases/download/20261026"
    case "$(uname -s)-$(uname -m)" in
        Linux-x86_64)
            name="x86_64-unknown-linux-gnu"
            sha="6a79e922e50006b601f29e688407659da1c2b86ebcd4e9c7254cf234be8b89de" ;;
        Linux-aarch64)
            name="aarch64-unknown-linux-gnu"
            sha="a945427411dc6851a1393533b74a4a1ac434321ae397f2ec69897a9b4fde032b" ;;
        *)
            echo "There is no ready-made Python here for $(uname -s) $(uname -m)."
            echo 'Use sh setup_lab/setup.sh on macOS or Linux, or setup_lab\setup.bat on Windows.'
            return 1 ;;
    esac
    url="$release/cpython-3.12.16+20261026-$name-install_only.tar.gz"
    archive="$runtime/python-download.tar.gz"
    unpack="$runtime/python-unpack"

    echo
    echo "First run: downloading Python 3.12 into the lab setup folder."
    echo "It stays in that folder. Nothing is installed on this computer."
    echo
    if ! command -v curl >/dev/null 2>&1 && ! command -v wget >/dev/null 2>&1; then
        echo "This needs curl or wget to download Python. Install one, then try again. On Ubuntu or Debian:"
        echo "  sudo apt-get install -y curl"
        return 1
    fi
    mkdir -p "$runtime" || return 1

    if command -v curl >/dev/null 2>&1; then
        curl -fL --retry 3 --progress-bar -o "$archive" "$url" || { echo "Python could not be downloaded. Check your internet connection."; return 1; }
    else
        wget -O "$archive" "$url" || { echo "Python could not be downloaded. Check your internet connection."; return 1; }
    fi

    if command -v sha256sum >/dev/null 2>&1; then
        actual=$(sha256sum "$archive" | cut -d' ' -f1)
    else
        actual=$(shasum -a 256 "$archive" | cut -d' ' -f1)
    fi
    if [ "$actual" != "$sha" ]; then
        rm -f "$archive"
        echo "The download did not match its expected checksum, so it was not used."
        return 1
    fi

    rm -rf "$unpack"
    mkdir -p "$unpack"
    tar -xzf "$archive" -C "$unpack" || { echo "Python could not be unpacked. Remove $runtime and try again."; return 1; }
    mv "$unpack/python" "$runtime/python" || return 1
    rm -rf "$unpack" "$archive"
}

if [ ! -x "$python" ]; then
    bootstrap || exit 1
fi

exec "$python" -I "$tools/setup_odoo.py" "$@"
