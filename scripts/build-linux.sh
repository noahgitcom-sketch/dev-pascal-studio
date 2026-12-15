#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

for tool in fpc lazbuild readlink; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing required command: $tool" >&2
    echo "Run: bash scripts/install-dev-deps-debian.sh" >&2
    exit 1
  fi
done

# Resolve the Lazarus installation from lazbuild. Debian/Ubuntu split the
# LCL package files into lcl/interfaces and lcl rather than placing lcl.lpk
# directly in the Lazarus root.
LAZBUILD_PATH="$(readlink -f "$(command -v lazbuild)")"
LAZARUS_DIR="$(dirname "$LAZBUILD_PATH")"

if [[ ! -f "$LAZARUS_DIR/lcl/interfaces/lcl.lpk" || ! -f "$LAZARUS_DIR/lcl/lclbase.lpk" ]]; then
  echo "Cannot locate the Lazarus LCL packages under: $LAZARUS_DIR" >&2
  echo "Expected both:" >&2
  echo "  $LAZARUS_DIR/lcl/interfaces/lcl.lpk" >&2
  echo "  $LAZARUS_DIR/lcl/lclbase.lpk" >&2
  echo "Install the Lazarus LCL source packages (lcl-4.4 / lazarus-src-4.4)." >&2
  exit 1
fi

mkdir -p build

echo "Using Lazarus: $LAZARUS_DIR"
echo "Using Free Pascal: $(fpc -iV)"
echo "Using LCL package: $LAZARUS_DIR/lcl/interfaces/lcl.lpk"
echo "Building LCL dependencies and application for GTK2..."
lazbuild --lazarusdir="$LAZARUS_DIR" --ws=gtk2 --build-all app/devpascalstudio.lpi

if [[ ! -x app/devpascalstudio ]]; then
  echo "Build did not produce app/devpascalstudio." >&2
  exit 1
fi

echo "Build complete: $ROOT_DIR/app/devpascalstudio"
