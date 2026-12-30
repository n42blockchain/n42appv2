#!/usr/bin/env bash
# Run on the wallet API gateway. Publish only after both restore checks pass.
set -euo pipefail
umask 077
root=/var/backups/n42-ledgers
install -d -m 700 "$root"
exec 9>"$root/backup.lock"
flock -n 9
stage=$(mktemp -d "$root/.incomplete-XXXXXXXX")
cleanup() {
  if [[ -n ${pg:-} ]]; then docker stop "$pg" >/dev/null; fi
  for file in points swap; do
    if [[ -f "$stage/$file.dump" ]]; then unlink "$stage/$file.dump"; fi
  done
  if [[ -d "$stage" ]]; then rmdir "$stage"; fi
}
trap cleanup EXIT
docker exec n42-points-db-1 pg_dump -U postgres -Fc --exclude-table-data=loyalty_sessions n42_loyalty_offchain >"$stage/points.dump"
docker exec n42-swap-db-1 pg_dump -U postgres -Fc n42_swap_eth >"$stage/swap.dump"
export POSTGRES_PASSWORD=$(openssl rand -hex 32)
pg=$(docker run --rm -d --network none --memory 512m -e POSTGRES_PASSWORD postgres:16-alpine)
unset POSTGRES_PASSWORD
for i in {1..30}; do
  if docker exec "$pg" pg_isready -h 127.0.0.1 -U postgres >/dev/null; then break; fi
  sleep 1
done
for file in points swap; do
  docker exec "$pg" createdb -U postgres "$file"
  docker exec -i "$pg" pg_restore -U postgres -d "$file" --no-owner --no-acl --exit-on-error <"$stage/$file.dump"
done
check() {
  test "$(docker exec "$pg" psql -U postgres -At -d "$1" -c "$2")" = t
}
check points "SELECT NOT EXISTS (SELECT 1 FROM loyalty_sessions) AND EXISTS (SELECT 1 FROM loyalty_tasks WHERE id='daily-checkin') AND NOT EXISTS (SELECT 1 FROM loyalty_accounts WHERE available<>total_earned-total_spent)"
check swap "SELECT NOT EXISTS (SELECT 1 FROM dex_orders WHERE status IN (1,2,3) AND coalesce(tx_hash,'')='')"
mv "$stage" "$root/$(date -u +%Y%m%dT%H%M%SZ)"
# Retain at least seven days. Only touch the two managed files.
for dir in "$root"/????????T??????Z; do
  [[ -d "$dir" && ! -L "$dir" ]] || continue
  if [[ -n $(find "$dir" -maxdepth 0 -mtime +6 -print) ]]; then
    for file in points swap; do
      if [[ -f "$dir/$file.dump" ]]; then unlink "$dir/$file.dump"; fi
    done
    rmdir "$dir"
  fi
done
echo "Both wallet databases restored and checked in a network-isolated PostgreSQL instance."
