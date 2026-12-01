#!/usr/bin/env bash
# Downloads PSeInt for Linux (GPL, https://pseint.sourceforge.net) into .pseint/ at the
# root of the repository, pinned to one release and checked against its SHA-256.
set -euo pipefail

version=20250314
sha256=871312634da8e1a0e45b0badbdcb8a0e67dbe51e4bf8cf5fe3ff37fd9817191b

dest="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/.pseint"

if [[ -x "$dest/pseint/bin/pseint" && "$(cat "$dest/pseint/version" 2>/dev/null)" == "$version" ]]; then
    echo "PSeInt $version is already in $dest"
    exit 0
fi

rm -rf "$dest"
mkdir -p "$dest"
curl -fsSL -o "$dest/pseint.tgz" \
    "https://sourceforge.net/projects/pseint/files/$version/pseint-l64-$version.tgz/download"
echo "$sha256  $dest/pseint.tgz" | sha256sum -c --quiet -
tar xzf "$dest/pseint.tgz" -C "$dest"
rm "$dest/pseint.tgz"
echo "PSeInt $version extracted in $dest"
