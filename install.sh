#!/bin/sh
set -eu
REPO="https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main"
if [ -d /var/jb ]; then
  PREFIX="/var/jb/usr/local"
else
  PREFIX="/usr/local"
fi
DEST="$PREFIX/bin/warp"
TMP="/tmp/warp-install.$$"
trap 'rm -f "$TMP"' EXIT HUP INT TERM
if [ "$(id -u)" -ne 0 ]; then
  echo "Run this installer as root (for example: su, then run the install command)." >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
mkdir -p "$PREFIX/bin"
curl -fLsS "$REPO/bin/warp" -o "$TMP"
chmod 755 "$TMP"
mv "$TMP" "$DEST"
echo "Installed $DEST"
echo "Run: warp help"
echo "If the command is not on PATH, try: $DEST help"
