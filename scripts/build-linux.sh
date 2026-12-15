#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

for tool in fpc lazbuild; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Missing required command: $tool" >&2
    echo "Run: ./scripts/install-dev-deps-debian.sh" >&2
    exit 1
  fi
done

mkdir -p build
lazbuild --ws=gtk2 app/devpascalstudio.lpi

if [[ ! -x app/devpascalstudio ]]; then
  echo "Build did not produce app/devpascalstudio." >&2
  exit 1
fi

echo "Build complete: $ROOT_DIR/app/devpascalstudio"
