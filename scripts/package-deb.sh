#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="$(tr -d '[:space:]' < VERSION)"
ARCH="$(dpkg --print-architecture)"
PACKAGE_ROOT="$ROOT_DIR/build/deb-root"
OUTPUT_DIR="$ROOT_DIR/dist"
PACKAGE_NAME="dev-pascal-studio"

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+([.-][A-Za-z0-9.]+)?$ ]]; then
  echo "Invalid VERSION value: $VERSION" >&2
  exit 1
fi
if [[ ! -x app/devpascalstudio ]]; then
  echo "Missing app/devpascalstudio. Run 'make build' first." >&2
  exit 1
fi
if ! command -v dpkg-deb >/dev/null 2>&1; then
  echo "dpkg-deb is required. Install the dpkg package tools." >&2
  exit 1
fi

rm -rf "$PACKAGE_ROOT"
mkdir -p "$PACKAGE_ROOT/DEBIAN" "$PACKAGE_ROOT/usr/lib/$PACKAGE_NAME"
mkdir -p "$PACKAGE_ROOT/usr/bin" "$PACKAGE_ROOT/usr/share/applications"
mkdir -p "$PACKAGE_ROOT/usr/share/icons/hicolor/scalable/apps"
mkdir -p "$PACKAGE_ROOT/usr/share/doc/$PACKAGE_NAME"

sed -e "s/@VERSION@/$VERSION/g" -e "s/@ARCH@/$ARCH/g" \
  packaging/debian/control.in > "$PACKAGE_ROOT/DEBIAN/control"

install -m 0755 app/devpascalstudio "$PACKAGE_ROOT/usr/lib/$PACKAGE_NAME/devpascalstudio"
cat > "$PACKAGE_ROOT/usr/bin/dev-pascal-studio" <<'LAUNCHER'
#!/bin/sh
exec /usr/lib/dev-pascal-studio/devpascalstudio "$@"
LAUNCHER
chmod 0755 "$PACKAGE_ROOT/usr/bin/dev-pascal-studio"

install -m 0644 packaging/linux/dev-pascal-studio.desktop \
  "$PACKAGE_ROOT/usr/share/applications/dev-pascal-studio.desktop"
install -m 0644 packaging/linux/dev-pascal-studio.svg \
  "$PACKAGE_ROOT/usr/share/icons/hicolor/scalable/apps/dev-pascal-studio.svg"
install -m 0644 README.md "$PACKAGE_ROOT/usr/share/doc/$PACKAGE_NAME/README"

mkdir -p "$OUTPUT_DIR"
DEB_PATH="$OUTPUT_DIR/${PACKAGE_NAME}_${VERSION}_${ARCH}.deb"
dpkg-deb --build --root-owner-group "$PACKAGE_ROOT" "$DEB_PATH"
echo "Created package: $DEB_PATH"
