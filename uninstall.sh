#!/bin/sh
set -eu
DEST="/var/jb/usr/bin/warp"
if [ ! -d /var/jb ]; then
  echo "Rootless jailbreak prefix /var/jb not found." >&2
  exit 1
fi
if [ "$(id -u)" -ne 0 ]; then
  echo "Run from a root shell." >&2
  exit 1
fi
if [ -f "$DEST" ]; then
  rm -f "$DEST"
  echo "Removed $DEST"
else
  echo "warp is not installed."
fi
