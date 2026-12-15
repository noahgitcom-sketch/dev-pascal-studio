#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

for tool in fpc lazbuild; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing required command: $tool" >&2
    echo "Run: bash scripts/install-dev-deps-debian.sh" >&2
    exit 1
  fi
done

# Debian/Ubuntu install Lazarus in a versioned directory. Resolve it from
# lazbuild itself so the compiler can locate the matching LCL package tree.
LAZBUILD_PATH="$(readlink -f "$(command -v lazbuild)")"
LAZARUS_DIR="$(dirname "$LAZBUILD_PATH")"

if [[ ! -f "$LAZARUS_DIR/lcl/lcl.lpk" ]]; then
  echo "Cannot locate Lazarus LCL package under: $LAZARUS_DIR" >&2
  echo "Expected: $LAZARUS_DIR/lcl/lcl.lpk" >&2
  exit 1
fi

mkdir -p build

echo "Using Lazarus: $LAZARUS_DIR"
echo "Using Free Pascal: $(fpc -iV)"
echo "Building LCL dependencies and application for GTK2..."
lazbuild --lazarusdir="$LAZARUS_DIR" --ws=gtk2 --build-all app/devpascalstudio.lpi

if [[ ! -x app/devpascalstudio ]]; then
  echo "Build did not produce app/devpascalstudio." >&2
  exit 1
fi

echo "Build complete: $ROOT_DIR/app/devpascalstudio"
