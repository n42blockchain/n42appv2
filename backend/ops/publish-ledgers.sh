#!/bin/bash
# ExecStartPost on the gateway. Export only the latest restore-tested pair.
set -euo pipefail
umask 077
src=/var/backups/n42-ledgers
dst=/var/lib/n42-ledger-export
stamp=$(find "$src" -mindepth 1 -maxdepth 1 -type d -name '????????T??????Z' -mtime -1 -printf '%f\n' | sort | tail -1)
[[ $stamp =~ ^[0-9]{8}T[0-9]{6}Z$ ]]
stage=$(mktemp -d "$dst/.stage-XXXXXXXX")
trap 'for f in archive packet; do if [[ -f $stage/$f ]]; then unlink "$stage/$f"; fi; done; rmdir "$stage"' EXIT
tar -C "$src/$stamp" -cf - points.dump swap.dump |
  /usr/local/lib/n42-ledgers/age -R /etc/n42-ledger-export/recipient.txt > "$stage/archive"
digest=$(sha256sum "$stage/archive" | cut -d' ' -f1)
{ printf '%s %s\n' "$stamp" "$digest"; cat "$stage/archive"; } > "$stage/packet"
chgrp n42archive "$stage/packet"
chmod 640 "$stage/packet"
mv -f "$stage/packet" "$dst/latest"
