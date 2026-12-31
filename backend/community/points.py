"""Room-scoped Chat pilot. No wallet balances, configurable awards or transfers."""
import json
import sqlite3
import urllib.error
import urllib.request
from contextlib import closing
from http import HTTPStatus
from pathlib import Path
from urllib.parse import parse_qsl, quote

HOME = 'https://m.si46.world/_matrix/client/v3'
POINTS = 10


class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, *args):
        return None


def matrix_member(token, room):
    def get(path):
        request = urllib.request.Request(HOME+path, headers={'Authorization': 'Bearer '+token})
        with urllib.request.build_opener(NoRedirect).open(request, timeout=6) as response:
            return json.loads(response.read(65536))
    try:
        user = get('/account/whoami')['user_id']
        member = get('/rooms/'+quote(room, safe='')+'/state/m.room.member/'+quote(user, safe=''))
        return user if member.get('membership') == 'join' else None
    except urllib.error.HTTPError as error:
        error.close()
        if error.code in (401, 403, 404):
            return None
        raise


class Points:
    def __init__(self, path, rooms, member=matrix_member):
        self.path, self.rooms, self.member = path, rooms if isinstance(rooms, Path) else frozenset(rooms), member
        with closing(sqlite3.connect(path)) as db:
            db.execute("""CREATE TABLE IF NOT EXISTS checkins (
                room TEXT, user TEXT, day TEXT DEFAULT CURRENT_DATE,
                stamp TEXT DEFAULT CURRENT_TIMESTAMP, amount INTEGER NOT NULL,
                PRIMARY KEY(room,user,day))""")

    def __call__(self, env, start):
        def reply(code, data=None):
            start(f'{code} {HTTPStatus(code).phrase}', [('Cache-Control', 'no-store'),
                                                       ('Content-Type', 'application/json')])
            return [json.dumps({} if data is None else data).encode()]

        name = env['PATH_INFO'].removeprefix('/api/points/')
        post = name in ('award', 'check-in')
        if not post and name not in ('balance', 'transactions', 'config', 'redemptions',
                                     'leaderboard', 'daily-count'):
            return reply(404)
        if env['REQUEST_METHOD'] != ('POST' if post else 'GET'):
            return reply(405)
        token = env.get('HTTP_AUTHORIZATION', '')
        if not token.startswith('Bearer ') or not 7 < len(token) <= 8192:
            return reply(401)
        try:
            if post:
                size = int(env.get('CONTENT_LENGTH') or 0)
                if not 0 < size <= 4096 or env.get('CONTENT_TYPE', '').split(';')[0] != 'application/json':
                    return reply(400)
                args = json.loads(env['wsgi.input'].read(size))
            else:
                args = dict(parse_qsl(env['QUERY_STRING'], max_num_fields=8))
            if not isinstance(args, dict) or not isinstance(args.get('roomId'), str):
                return reply(400)
            room = args['roomId']
            if not room.startswith('!') or not 1 < len(room) <= 255 or any(c.isspace() or c in '/?#' for c in room):
                return reply(400)
            rooms = self.rooms
            all_groups = False
            if isinstance(rooms, Path):
                try:
                    rooms = json.loads(rooms.read_text())
                except ValueError:
                    return reply(503)
                all_groups = (isinstance(rooms, dict) and set(rooms) == {'all_groups'}
                              and rooms['all_groups'] is True)
                if not all_groups and (not isinstance(rooms, list) or
                                       not all(isinstance(r, str) and r.startswith('!') for r in rooms)):
                    return reply(503)
            if all_groups and name == 'award':
                return reply(403)
            if not all_groups and room not in rooms:
                return reply(403)
            user = self.member(token[7:], room)
            if not user or args.get('userId', user) != user:
                return reply(403)
            if name == 'config':
                return reply(200, dict(roomId=room, isEnabled=True, showLeaderboard=False,
                                       rules=[dict(id='daily-v1', action='dailyLogin',
                                                   points=POINTS, dailyLimit=1)]))
            if name in ('redemptions', 'leaderboard'):
                return reply(200, [])
            with closing(sqlite3.connect(self.path)) as db:
                def query(sql, *rest):
                    return db.execute(sql, (room, user, *rest))
                if post:
                    if name == 'check-in':
                        if set(args) != {'userId', 'roomId'}:
                            return reply(400)
                    elif args.get('actionType') != 'dailyLogin' or args.get('amount') != POINTS:
                        return reply(400)
                    with db:
                        changed = query('INSERT INTO checkins(room,user,amount) VALUES(?,?,?) '
                                        'ON CONFLICT DO NOTHING', POINTS).rowcount
                    return reply(201 if changed else 200, {'credited': bool(changed)})
                own = ' FROM checkins WHERE room=? AND user=?'
                if name == 'daily-count':
                    count = query('SELECT count(*)'+own+' AND day=CURRENT_DATE').fetchone()[0]
                    return reply(200, {'count': count if args.get('actionType') == 'dailyLogin' else 0})
                if name == 'transactions':
                    limit = min(100, max(1, int(args.get('limit', 50))))
                    offset = max(0, int(args.get('offset', 0)))
                    rows = query('SELECT rowid,stamp,amount'+own+' ORDER BY day DESC LIMIT ? OFFSET ?',
                                 limit, offset)
                    return reply(200, [dict(id=str(i), userId=user, roomId=room, type='earned',
                                            actionType='dailyLogin', amount=n, description='Daily login',
                                            createdAt=stamp.replace(' ', 'T')+'Z') for i, stamp, n in rows])
                total = query('SELECT coalesce(sum(amount),0)'+own).fetchone()[0]
                return reply(200, dict(userId=user, roomId=room, totalPoints=total, availablePoints=total))
        except (ValueError, OverflowError, RecursionError):
            return reply(400)
        except (OSError, sqlite3.Error, KeyError, TypeError, AttributeError):
            return reply(503)


def create_app():
    return Points('/data/checkins.db', Path('/config/rooms.json'))
