#!/bin/bash
# Restore from wallet2 only into a new isolated tmpfs database.
set -euo pipefail
stamp=${1:?expected UTC backup timestamp}
[[ $stamp =~ ^[0-9]{8}T[0-9]{6}Z$ ]] || exit 2
root="$HOME/.local/share/n42-ledgers"
pg=$(docker run -d --rm --network none --tmpfs /restore --tmpfs /var/lib/postgresql/data \
  -e POSTGRES_HOST_AUTH_METHOD=trust postgres:16-alpine)
trap 'docker stop "$pg" >/dev/null' EXIT
ssh -o BatchMode=yes -o ForwardAgent=no -o StrictHostKeyChecking=yes -o ConnectTimeout=10 \
  ubuntu@5.161.249.184 "sudo -n cat /var/backups/n42-ledgers-encrypted/$stamp.tar.age" |
  "$root/bin/age" -d -i "$root/recovery.agekey" |
  docker exec -i "$pg" tar -xf - -C /restore points.dump swap.dump
for i in {1..30}; do
  if docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres >/dev/null; then break; fi
  sleep 1
done
for name in points swap; do
  docker exec "$pg" createdb -U postgres "$name"
  docker exec "$pg" pg_restore -U postgres -d "$name" --exit-on-error --no-acl --no-owner "/restore/$name.dump"
done
check() {
  test "$(docker exec "$pg" psql -U postgres -At -d "$1" -c "$2")" = t
}
check points "SELECT NOT EXISTS (SELECT 1 FROM loyalty_sessions) AND EXISTS (SELECT 1 FROM loyalty_tasks WHERE id='daily-checkin') AND NOT EXISTS (SELECT 1 FROM loyalty_accounts WHERE available<>total_earned-total_spent)"
check swap "SELECT NOT EXISTS (SELECT 1 FROM dex_orders WHERE status IN (1,2,3) AND coalesce(tx_hash,'')='')"
echo "Verified both ledgers from $stamp"
