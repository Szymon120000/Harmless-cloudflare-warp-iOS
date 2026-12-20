#!/bin/sh
set -eu
REPO="https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main"
DEST="/usr/local/bin/warp"
TMP="/tmp/warp-install.$$"
trap 'rm -f "$TMP"' EXIT HUP INT TERM
if [ "$(id -u)" -ne 0 ]; then
  echo "Run as root (for example, from a root NewTerm session)." >&2
  exit 1
fi
command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
mkdir -p /usr/local/bin
curl -fLsS "$REPO/bin/warp" -o "$TMP"
chmod 755 "$TMP"
mv "$TMP" "$DEST"
echo "Installed $DEST. Run: warp help"
