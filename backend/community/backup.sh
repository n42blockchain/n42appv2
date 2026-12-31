#!/bin/bash
set -euo pipefail
umask 077
cd /opt/n42-community/backup
dir=/var/backups/n42-community
install -d -m700 "$dir"
tmp=$(mktemp "$dir/.stage-XXXXXX")
trap 'rm -f "$tmp"' EXIT
docker exec -i n42-community-api-1 python - <<'PY' | ./age -R recipient.txt > "$tmp"
import sqlite3
import sys
from contextlib import closing

with closing(sqlite3.connect('file:/data/checkins.db?mode=ro', uri=True)) as src, \
     closing(sqlite3.connect(':memory:')) as db:
    src.backup(db)
    if db.execute('PRAGMA quick_check').fetchall() != [('ok',)]:
        raise ValueError('Bad snapshot')
    db.execute('SELECT room,user,day,amount FROM checkins LIMIT 0')
    sys.stdout.buffer.write(db.serialize())
PY
test -s "$tmp"
mv "$tmp" "$dir/checkins-$(date -u +%Y%m%dT%H%M%SZ).db.age"
find "$dir" -maxdepth 1 -type f -name 'checkins-*.db.age' -mmin +20160 -delete
