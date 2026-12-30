#!/bin/bash
# wallet2 reads ciphertext only through a pinned, forced-command connection.
set -euo pipefail
umask 077
cd /var/backups/n42-ledgers-encrypted
exec 9>pull.lock
flock -n 9
stage=$(mktemp -d .stage-XXXXXXXX)
trap 'for f in packet archive; do if [[ -f $stage/$f ]]; then unlink "$stage/$f"; fi; done; rmdir "$stage"' EXIT
ssh -F /dev/null -T -o BatchMode=yes -o ForwardAgent=no -o IdentitiesOnly=yes \
  -o StrictHostKeyChecking=yes -o UserKnownHostsFile=/etc/n42-ledger-pull/known_hosts \
  -o ConnectTimeout=10 -o ServerAliveInterval=15 -o ServerAliveCountMax=3 \
  -i /etc/n42-ledger-pull/id_ed25519 n42archive@5.161.57.242 > "$stage/packet"
read -r stamp digest < "$stage/packet"
[[ $stamp =~ ^[0-9]{8}T[0-9]{6}Z$ && $digest =~ ^[0-9a-f]{64}$ ]]
epoch=$(date -u -d "${stamp:0:8} ${stamp:9:2}:${stamp:11:2}:${stamp:13:2}" +%s)
age=$(( $(date -u +%s) - epoch ))
(( age >= -300 && age < 129600 ))
tail -n +2 "$stage/packet" > "$stage/archive"
verify() {
  grep -aqx -m1 'age-encryption.org/v1' "$1"
  echo "$digest  $1" | sha256sum --check --status -
}
verify "$stage/archive"
target=$stamp.tar.age
if [[ -e $target ]]; then
  verify "$target"
else
  mv "$stage/archive" "$target"
  find . -maxdepth 1 -type f -name '????????T??????Z.tar.age' -mtime +13 -delete
fi
echo "Verified encrypted ledger snapshot $stamp"
