#!/usr/bin/env bash
set -euo pipefail

if ! command -v apt-get >/dev/null 2>&1; then
  echo "This helper supports Debian/Ubuntu-based systems only." >&2
  exit 1
fi

echo "Installing Free Pascal, Lazarus, and the GTK2 LCL backend..."
sudo apt-get update
sudo apt-get install -y fp-compiler lazarus lcl-utils lcl-gtk2

echo
echo "Installed tool versions:"
fpc -iV
lazbuild --version
echo
echo "Dependencies are ready. From the repository root, run:"
echo "  make build"
