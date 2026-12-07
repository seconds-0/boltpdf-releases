#!/bin/sh
# BoltPDF for macOS (Apple Silicon, macOS 15+) installer.
# Downloads the latest verified release into /Applications/BoltPDF.app and opens it.
set -eu

FEED_URL="https://raw.githubusercontent.com/seconds-0/boltpdf-releases/main/latest.json"
APP_DEST="/Applications/BoltPDF.app"

if [ "$(uname -s)" != "Darwin" ] || [ "$(uname -m)" != "arm64" ]; then
  echo "BoltPDF currently requires Apple Silicon macOS (M1 or newer, macOS 15+)." >&2
  exit 1
fi

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/boltpdf-install.XXXXXXXX")"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Checking latest BoltPDF release..."
curl -fsSL "$FEED_URL" -o "$TMP_DIR/latest.json"

META="$(python3 - "$TMP_DIR/latest.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1], encoding="utf-8"))
print(d["version"])
print(d["url"])
print(d["sha256"])
PY
)"
VERSION="$(printf '%s\n' "$META" | sed -n '1p')"
ZIP_URL="$(printf '%s\n' "$META" | sed -n '2p')"
EXPECTED_SHA="$(printf '%s\n' "$META" | sed -n '3p')"

echo "Downloading BoltPDF v${VERSION}..."
curl -fL --progress-bar "$ZIP_URL" -o "$TMP_DIR/BoltPDF.zip"

ACTUAL_SHA="$(shasum -a 256 "$TMP_DIR/BoltPDF.zip" | cut -d' ' -f1)"
if [ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]; then
  echo "SHA-256 verification failed! Expected $EXPECTED_SHA, got $ACTUAL_SHA" >&2
  exit 1
fi

mkdir -p "$TMP_DIR/extract"
ditto -xk "$TMP_DIR/BoltPDF.zip" "$TMP_DIR/extract"
if [ ! -d "$TMP_DIR/extract/BoltPDF.app" ]; then
  echo "Archive did not contain BoltPDF.app" >&2
  exit 1
fi

if [ ! -w "/Applications" ]; then
  APP_DEST="$HOME/Applications/BoltPDF.app"
  mkdir -p "$HOME/Applications"
fi

echo "Installing to $APP_DEST..."
rm -rf "$APP_DEST"
mv "$TMP_DIR/extract/BoltPDF.app" "$APP_DEST"
xattr -dr com.apple.quarantine "$APP_DEST" 2>/dev/null || true
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP_DEST" 2>/dev/null || true

echo "Installed BoltPDF v${VERSION} -> $APP_DEST"
echo "Future updates arrive automatically inside BoltPDF (BoltPDF > Check for Updates)."
open "$APP_DEST"
