#!/usr/bin/env bash
# Builds one film and renders it to out/<film>.mp4.
#   scripts/film.sh photo_break --set photo=my.jpg
# With --params, --still, --stills, --preview or --lint it does that instead of making the movie.
set -euo pipefail
cd "$(dirname "$0")/.."
film=${1:-}
if [ -z "$film" ] || [ ! -f "films/$film.blood" ]; then
  echo "Usage: scripts/film.sh <film> [options]. Films:" films/*.blood >&2
  exit 1
fi
shift
[ -d bloodshot/.toolchain ] || { echo "Run scripts/setup.sh first." >&2; exit 1; }
mkdir -p out
cp "films/$film.blood" "bloodshot/src/examples/flagship/$film.blood"
./bloodshot/scripts/bloodshot build "$film"
# Samples per pixel: fewer is faster and grainier. The engine's own default for these films is 48.
export BLOODSHOT_SPP=${BLOODSHOT_SPP:-14}
for arg in "$@"; do
  case $arg in
    --params | --still* | --preview | --lint) exec "./bloodshot/target/$film" "$@" ;;
  esac
done
exec "./bloodshot/target/$film" --fps 30 -o "out/$film.mp4" "$@"
