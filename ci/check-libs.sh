#!/bin/bash
# Fails if the installed unios-calamares needs a library that Arch no longer
# ships, which means that the package has to be rebuilt.
set -eo pipefail

files=$(pacman -Qlq unios-calamares | grep -E '^/usr/bin/calamares$|\.so$')
missing=$(for f in $files; do ldd "$f"; done | grep 'not found' | sort -u || true)

if [ -n "$missing" ]; then
    echo "Missing libraries, unios-calamares needs a rebuild:"
    echo "$missing"
    exit 1
fi
echo "No missing libraries"
