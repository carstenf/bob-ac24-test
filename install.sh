#!/usr/bin/env bash
# AC25 probe (bob PRD §2F): this repo's own install script, run as root by the chat from a merged tag.
# Effect: writes the installed version (VERSION of this commit) to /var/backups/bob/ac25/version.
# Rollback: rm -r /var/backups/bob/ac25
set -euo pipefail
V=$(cat "$(dirname "$0")/VERSION"); D=/var/backups/bob/ac25
install -d -m 700 "$D"; [ -f "$D/version" ] && echo "was $(cat "$D/version")"
echo "$V" > "$D/version"; echo "installed $V"
