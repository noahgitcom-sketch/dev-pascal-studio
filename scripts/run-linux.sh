#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -x app/devpascalstudio ]]; then
  bash "$ROOT_DIR/scripts/build-linux.sh"
fi

exec "$ROOT_DIR/app/devpascalstudio" "$@"
