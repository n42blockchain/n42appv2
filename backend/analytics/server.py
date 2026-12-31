"""Loopback-only dashboard for explicitly exported N42 diagnostic summaries."""
import argparse
import hashlib
import json
import os
import random
import re
import secrets
import sqlite3
import time
import webbrowser
from contextlib import closing, contextmanager
from datetime import date, datetime, timedelta, timezone
from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path

if __package__:
    from .contract import CATALOG, LATENCY, outcomes
else:
    from contract import CATALOG, LATENCY, outcomes

ROOT = Path(__file__).resolve().parent


def today():
    return datetime.now(timezone.utc).date()


def require(valid):
    if not valid:
        raise ValueError()


def unique_object(pairs):
    obj = dict(pairs)
    require(len(obj) == len(pairs))
    return obj


def validate(data):
    require(isinstance(data, dict) and data.keys() == {'schema', 'scope', 'day', 'id', 'rows'})
    require(type(data['schema']) is int and data['schema'] == 1)
    scope = data['scope']
    require(scope in ('chat', 'wallet'))
    require(isinstance(data['id'], str) and re.fullmatch('[a-f0-9]{32}', data['id']))
    require(isinstance(data['day'], str))
    day = date.fromisoformat(data['day'])
    require(str(day) == data['day'] and 0 <= (today() - day).days < 7)
    require(isinstance(data['rows'], list) and 1 <= len(data['rows']) <= 4096)
    seen = set()
    for row in data['rows']:
        require(isinstance(row, list) and len(row) == 4)
        event, result, latency, n = row
        require(isinstance(event, str) and event in CATALOG and CATALOG[event]['scope'] == scope)
        kind = CATALOG[event]['kind']
        require(result in outcomes(event))
        require(latency == 'none' if kind == 'view' else latency in LATENCY)
        require(type(n) is int and (5 if kind == 'aggregate' else 1) <= n <= 100)
        key = (event, result, latency)
        require(key not in seen)
        seen.add(key)


class Store:
    def __init__(self, path):
        self.path = path
        with closing(sqlite3.connect(path)) as db:
            db.executescript("""
                CREATE TABLE IF NOT EXISTS seen(scope, id, day, PRIMARY KEY(scope,id));
                CREATE TABLE IF NOT EXISTS totals(day, event, result, latency, n, reports,
                    PRIMARY KEY(day,event,result,latency));
                CREATE TABLE IF NOT EXISTS audit(day, action);
                CREATE TABLE IF NOT EXISTS operations(stamp, action, actor);
                CREATE TABLE IF NOT EXISTS config(id PRIMARY KEY, enabled);
                INSERT OR IGNORE INTO config VALUES(1,1);
            """)

    @contextmanager
    def transaction(self):
        with closing(sqlite3.connect(self.path)) as db, db:
            db.execute('PRAGMA secure_delete=ON')
            db.execute('BEGIN IMMEDIATE')
            db.execute('DELETE FROM seen WHERE day < ?', (str(today()-timedelta(days=6)),))
            cutoff = str(today()-timedelta(days=89))
            db.execute('DELETE FROM totals WHERE day < ?', (cutoff,))
            db.execute('DELETE FROM audit WHERE day < ?', (cutoff,))
            db.execute('DELETE FROM operations WHERE stamp < ?', (cutoff,))
            yield db

    @staticmethod
    def enabled(db):
        return bool(db.execute('SELECT enabled FROM config').fetchone()[0])

    def ingest(self, data):
        validate(data)
        with self.transaction() as db:
            if not self.enabled(db):
                raise PermissionError()
            if not db.execute('INSERT OR IGNORE INTO seen VALUES(?,?,?)',
                              (data['scope'], data['id'], data['day'])).rowcount:
                return False
            db.executemany("""INSERT INTO totals VALUES(?,?,?,?,?,1)
                            ON CONFLICT DO UPDATE SET n=n+excluded.n, reports=reports+1""",
                           ((data['day'], *row) for row in data['rows']))
            db.execute("INSERT INTO audit VALUES(?,'import')", (str(today()),))
            return True

    def change(self, route, body, actor=None):
        with self.transaction() as db:
            if route == 'request_clear' and actor:
                action = 'request_clear'
            elif route == 'clear':
                require(body == {'confirm': 'CLEAR'})
                db.execute('DELETE FROM totals')
                action = 'clear'
            else:
                require(route == 'collection' and isinstance(body, dict)
                        and body.keys() == {'enabled'} and type(body['enabled']) is bool)
                db.execute('UPDATE config SET enabled=?', (body['enabled'],))
                action = 'resume' if body['enabled'] else 'pause'
            if actor:
                stamp = datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M:%S.%f')
                db.execute('INSERT INTO operations VALUES(?,?,?)', (stamp, action, actor))
            else:
                db.execute('INSERT INTO audit VALUES(?,?)', (str(today()), action))

    def dashboard(self):
        with self.transaction() as db:
            rows = [r[:5] for r in db.execute('SELECT * FROM totals ORDER BY day,event')
                    if r[5] >= 30 or CATALOG[r[1]]['kind'] != 'aggregate']
            audit = db.execute('''SELECT stamp,action,actor FROM operations
                                 UNION ALL SELECT day,action,NULL FROM audit
                                 ORDER BY 1 DESC LIMIT 100''').fetchall()
            return dict(enabled=self.enabled(db), rows=rows, audit=audit)


def demo():
    rng = random.Random(42)
    rows = []
    for i in range(7):
        for event, item in CATALOG.items():
            view = item['kind'] == 'view'
            result = rng.choice(('wallet', 'market') if view else
                                ('success',)*36 + outcomes(event))
            rows.append([str(today()-timedelta(days=i)), event, result,
                         'none' if view else rng.choice(LATENCY), rng.randint(150, 850)])
    return dict(rows=rows, enabled=False)


ASSETS = {'/': ('index.html', 'text/html'), '/admin.js': ('admin.js', 'text/javascript'),
          '/admin.css': ('admin.css', 'text/css')}


def read_operators(path):
    # Read the current atomic snapshot on every request. No fallback to old keys.
    users = json.loads(path.read_text(encoding='ascii'), object_pairs_hook=unique_object)
    require(isinstance(users, dict))
    for digest, record in users.items():
        require(re.fullmatch('[a-f0-9]{64}', digest) and isinstance(record, list)
                and len(record) == 2 and isinstance(record[0], str)
                and re.fullmatch('[a-zA-Z0-9_.-]{1,48}', record[0])
                and record[1] in ('admin', 'viewer'))
    return users


def make_server(store, port, admin, viewer, ticket=None, *, collector_db=False, services=None, operators=None, bind="127.0.0.1"):
    pending = None
    expires = time.monotonic() + 60
    session = secrets.token_urlsafe(32) if ticket else None
    require(len(admin) >= 32 and len(viewer) >= 32 and admin != viewer
            and admin.isascii() and viewer.isascii())

    class Handler(BaseHTTPRequestHandler):
        timeout = 5

        def log_message(self, *args):
            pass

        def reply(self, status, data=None, mime='application/json'):
            if not isinstance(data, bytes):
                data = json.dumps(data).encode()
            self.send_response(status)
            self.send_header('Content-Type', mime+'; charset=utf-8')
            self.send_header('Cache-Control', 'no-store')
            self.send_header('X-Content-Type-Options', 'nosniff')
            self.send_header('Referrer-Policy', 'no-referrer')
            self.send_header('Content-Security-Policy', "default-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'")
            self.send_header('Content-Length', str(len(data)))
            self.end_headers()
            self.wfile.write(data)

        def dispatch(self):
            host = '127.0.0.1:'+str(self.server.server_port)
            if self.headers.get('Host') != host or self.headers.get('Origin', 'http://'+host) != 'http://'+host:
                return self.reply(403)
            if self.command == 'GET' and self.path in ASSETS:
                name, mime = ASSETS[self.path]
                return self.reply(200, (ROOT/name).read_bytes(), mime)
            auth = self.headers.get('Authorization', '').encode()
            nonlocal ticket, pending
            if self.command == 'POST' and self.path == '/api/session':
                if (operators is None and ticket and time.monotonic() < expires and
                        secrets.compare_digest(auth, ('Bearer '+ticket).encode())):
                    ticket = None
                    return self.reply(200, dict(token=session))
                return self.reply(401)
            actor = None
            if operators is not None:
                users = read_operators(operators)
                if pending and (time.monotonic() >= pending['until'] or
                                users.get(pending['key']) != [pending['operator'], 'admin']):
                    pending = None
                if not auth.startswith(b'Bearer ') or len(auth) < 39:
                    return self.reply(401)
                digest = hashlib.sha256(auth[7:]).hexdigest()
                if digest not in users:
                    return self.reply(401)
                actor, role = users[digest]
                is_admin = role == 'admin'
            else:
                is_admin = any(secrets.compare_digest(auth, ('Bearer '+key).encode())
                               for key in (admin, session) if key)
                if not is_admin and not secrets.compare_digest(auth, ('Bearer '+viewer).encode()):
                    return self.reply(401)
            if self.command == 'GET' and self.path in ('/api/dashboard', '/api/dashboard?demo=1'):
                simulated = '?' in self.path
                data = demo() if simulated else store.dashboard()
                if services and not simulated:
                    data['services'] = services()
                if actor and not simulated:
                    data['operator'] = actor
                    if is_admin and pending:
                        data['approval'] = {k: pending[k] for k in ('request', 'operator')}
                if not is_admin:
                    data.pop('audit', None)
                return self.reply(200, dict(data, catalog=CATALOG, demo=simulated,
                                            admin=is_admin, collector=collector_db, today=str(today())))
            if self.command != 'POST' or self.path not in ('/api/import', '/api/collection', '/api/clear'):
                return self.reply(404)
            if not is_admin or (collector_db and self.path == '/api/import'):
                return self.reply(403)
            length = int(self.headers.get('Content-Length', '0'))
            require(0 < length <= 262144 and self.headers.get_content_type() == 'application/json')
            body = json.loads(self.rfile.read(length).decode(), object_pairs_hook=unique_object)
            if self.path == '/api/import':
                return self.reply(200, dict(accepted=store.ingest(body)))
            if actor and self.path == '/api/clear':
                if actor.startswith('legacy-'):
                    return self.reply(403)
                if body == {'confirm': 'CLEAR'} and not pending:
                    store.change('request_clear', body, actor)
                    pending = dict(operator=actor, key=digest, request=secrets.token_hex(16),
                                   until=time.monotonic()+300)
                    return self.reply(202, {'request': pending['request']})
                if (not pending or actor == pending['operator'] or
                        body != {'confirm': 'CLEAR', 'request': pending['request']}):
                    return self.reply(403)
                pending = None
                body = {'confirm': 'CLEAR'}
            store.change(self.path[5:], body, actor)
            self.reply(200, {})

        def do_GET(self):
            try:
                self.dispatch()
            except (ValueError, RecursionError):
                self.reply(400)
            except PermissionError:
                self.reply(409)
            except (sqlite3.Error, OSError):
                self.reply(503)

        do_POST = do_GET

    return HTTPServer((bind, port), Handler)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--db', type=Path, default=Path.home()/'.n42/analytics/admin.sqlite3')
    parser.add_argument('--port', type=int, default=8742)
    parser.add_argument('--open', action='store_true')
    parser.add_argument('--collector-db', action='store_true')
    args = parser.parse_args()
    os.umask(0o077)
    args.db.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
    key = os.getenv('N42_ANALYTICS_ADMIN_TOKEN')
    if not key and not args.open:
        parser.error('Use --open or set N42_ANALYTICS_ADMIN_TOKEN')
    key = key or secrets.token_urlsafe(32)
    ticket = secrets.token_urlsafe(32) if args.open else None
    with make_server(Store(args.db), args.port, key,
                     os.getenv('N42_ANALYTICS_VIEW_TOKEN', secrets.token_urlsafe(32)), ticket,
                     collector_db=args.collector_db) as server:
        url = 'http://127.0.0.1:'+str(server.server_port)+'/'
        print(url, flush=True)
        if args.open:
            webbrowser.open(url+'#'+ticket)
        server.serve_forever()
