#!/bin/sh
set -eu
if [ -d /var/jb ]; then PREFIX="/var/jb/usr/local"; else PREFIX="/usr/local"; fi
DEST="$PREFIX/bin/warp"
if [ "$(id -u)" -ne 0 ]; then echo "Run as root." >&2; exit 1; fi
if [ -f "$DEST" ]; then rm -f "$DEST"; echo "Removed $DEST"; else echo "warp is not installed."; fi
