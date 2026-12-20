#!/bin/sh
set -eu

REPO="https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main"
PREFIX="/var/jb/usr"
DEST="$PREFIX/bin/warp"
TMP="/tmp/warp-install.$$"
trap 'rm -f "$TMP"' EXIT HUP INT TERM

if [ ! -d /var/jb ]; then
  echo "This installer is for rootless jailbreaks with /var/jb." >&2
  exit 1
fi
if [ "$(id -u)" -ne 0 ]; then
  echo "Run from a root shell (for example: su)." >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }

mkdir -p "$PREFIX/bin"
curl -fLsS "$REPO/bin/warp" -o "$TMP"
chmod 755 "$TMP"
mv "$TMP" "$DEST"

echo "Installed rootless command: $DEST"
echo "Try: warp help"
echo "If not found on PATH, run: $DEST help"
