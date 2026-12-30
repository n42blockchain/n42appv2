#!/bin/bash
# Run on the operator Mac. Never save a plaintext dump or forward an agent.
set -euo pipefail
umask 077
root="$HOME/.local/share/n42-ledgers"
cd "$root"
ssh_opts=(-o BatchMode=yes -o ForwardAgent=no -o StrictHostKeyChecking=yes -o ConnectTimeout=10 -o ServerAliveInterval=15 -o ServerAliveCountMax=3)
gateway() { /usr/bin/ssh "${ssh_opts[@]}" ubuntu@5.161.57.242 "$@"; }
vault() { /usr/bin/ssh "${ssh_opts[@]}" ubuntu@5.161.249.184 "$@"; }
src=/var/backups/n42-ledgers
dst=/var/backups/n42-ledgers-encrypted
stamp=$(gateway "sudo -n find $src -mindepth 1 -maxdepth 1 -type d -name '????????T??????Z' -mtime -2 -printf '%f\\n' | sort | tail -1")
[[ $stamp =~ ^[0-9]{8}T[0-9]{6}Z$ ]] || { echo 'No recent verified dump' >&2; exit 1; }
target=$dst/$stamp.tar.age
tmp=$(mktemp -d "$root/run.XXXXXXXX")
trap 'if [[ -f "$tmp/archive" ]]; then unlink "$tmp/archive"; fi; rmdir "$tmp"' EXIT
if [[ $(vault "sudo -n test -s $target && echo present || echo missing") == missing ]]; then
  gateway "sudo -n tar -C $src/$stamp -cf - points.dump swap.dump" |
    bin/age -R recipient.txt >"$tmp/archive"
  digest=$(shasum -a 256 "$tmp/archive" | cut -d' ' -f1)
  vault "sudo -n bash -euc '
    umask 077
    install -d -m 700 $dst
    cd $dst
    cat > $stamp.partial
    echo \"$digest  $stamp.partial\" | sha256sum -c -
    mv $stamp.partial $target
    find . -maxdepth 1 -type f -name \"????????T??????Z.tar.age\" -mtime +13 -delete
  '" <"$tmp/archive"
fi
echo "$stamp"
