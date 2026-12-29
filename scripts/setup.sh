#!/usr/bin/env bash
# Downloads the version of Bloodshot these films were written for, and its compiler, into ./bloodshot.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=v0.1.1
COMMIT=ff7732d4d40683674059ffa9d87e336167136947
if [ ! -d bloodshot ]; then
  git clone -c advice.detachedHead=false --depth 1 --branch "$VERSION" https://github.com/anomalyco/bloodshot
fi
if [ "$(git -C bloodshot rev-parse HEAD)" != "$COMMIT" ]; then
  echo "./bloodshot is not at $VERSION. Move it away and run this again." >&2
  exit 1
fi
./bloodshot/scripts/bloodshot setup
echo "Ready. Next: scripts/film.sh photo_break"
