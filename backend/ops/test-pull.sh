#!/bin/bash
# Run in a disposable Linux container with networking disabled.
set -euo pipefail
cd "$(dirname "$0")"
test -e /.dockerenv
dst=/var/backups/n42-ledgers-encrypted
mkdir "$dst"
mkdir /tmp/mock
export PATH="/tmp/mock:$PATH"
printf '#!/bin/bash\ncat /tmp/packet\n' >/tmp/mock/ssh
chmod +x /tmp/mock/ssh
stamp=$(date -u +%Y%m%dT%H%M%SZ)
target="$dst/$stamp.tar.age"
packet() {
  { printf '%s %s\n' "$1" "$(printf '%s\n' "$2" | sha256sum | cut -d' ' -f1)"
    printf '%s\n' "$2"
  } >/tmp/packet
}
reject() {
  if bash pull-ledgers.sh; then echo "Unexpected acceptance"; exit 1; fi
}
packet "$stamp" 'not encrypted'
reject
packet 20200101T000000Z 'age-encryption.org/v1'
reject
packet "$stamp" 'age-encryption.org/v1'
echo damaged >> /tmp/packet
reject
test ! -e "$target"
packet "$stamp" $'age-encryption.org/v1\nexample'
bash pull-ledgers.sh
bash pull-ledgers.sh
packet "$stamp" $'age-encryption.org/v1\nother'
reject
grep -qx example "$target"
test -z "$(find "$dst" -name '.stage-*')"
echo 'Replication checks passed'
