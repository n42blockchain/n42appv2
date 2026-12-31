import io
import json
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import urlencode
from backend.community.points import Points


class CommunityTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.members = {('alice', '!one'), ('bob', '!one'), ('alice', '!two')}
        self.app = Points(Path(tmp.name)/'pilot.db', {'!one', '!two'},
                          lambda token, room: token if (token, room) in self.members else None)

    def call(self, path='award', token='alice', room='!one', **kwargs):
        post = path in ('award', 'redeem', 'check-in')
        data = dict(userId=token, roomId=room) | kwargs
        if post and path != 'check-in':
            data.setdefault('actionType', 'dailyLogin')
            data.setdefault('amount', 10)
        raw = json.dumps(data).encode()
        status = []
        env = dict(PATH_INFO='/api/points/'+path, REQUEST_METHOD='POST' if post else 'GET',
                   QUERY_STRING='' if post else urlencode(data), CONTENT_LENGTH=str(len(raw)),
                   HTTP_AUTHORIZATION='Bearer '+token, CONTENT_TYPE='application/json')
        env['wsgi.input'] = io.BytesIO(raw)
        reply = b''.join(self.app(env, lambda code, headers: status.append(int(code[:3]))))
        return status[0], json.loads(reply)

    def test_once_per_room_and_account(self):
        with ThreadPoolExecutor(max_workers=8) as pool:
            results = list(pool.map(lambda _: self.call()[0], range(8)))
        self.assertEqual(results.count(201), 1)
        self.assertEqual(results.count(200), 7)
        self.assertEqual(self.call('balance')[1]['availablePoints'], 10)
        self.assertEqual(self.call('balance', room='!two')[1]['totalPoints'], 0)
        self.assertEqual(self.call('balance', token='bob')[1]['totalPoints'], 0)
        self.assertEqual(self.call(room='!two')[0], 201)
        self.assertEqual(len(self.call('transactions')[1]), 1)
        self.assertEqual(self.call('daily-count', actionType='dailyLogin')[1]['count'], 1)

    def test_membership_is_live_and_server_sets_amount(self):
        self.assertEqual(self.call(amount=100)[0], 400)
        self.assertEqual(self.call(actionType='message')[0], 400)
        self.assertEqual(self.call('balance', userId='bob')[0], 403)
        self.assertEqual(self.call('balance', token='bob', room='!two')[0], 403)
        self.assertEqual(self.call('redeem')[0], 404)
        self.assertEqual(self.call('balance')[1]['availablePoints'], 0)
        self.members.clear()
        self.assertEqual(self.call()[0], 403)

    def test_room_revocation_takes_effect_without_restart(self):
        path = Path(self.app.path).with_name('rooms.json')
        self.app.rooms = path
        self.assertEqual(self.call()[0], 503)
        path.write_text('["!one"]')
        self.assertEqual(self.call()[0], 201)
        path.write_text('[]')
        self.assertEqual(self.call('balance')[0], 403)
        path.write_text('"!one"')
        self.assertEqual(self.call()[0], 503)

    def test_all_rooms_requires_explicit_member_check_in(self):
        path = Path(self.app.path).with_name('rooms.json')
        path.write_text('{"all_groups":true}')
        self.app.rooms = path
        self.assertEqual(self.call('balance')[1]['availablePoints'], 0)
        self.assertEqual(self.call()[0], 403)
        self.assertEqual(self.call('check-in', amount=20)[0], 400)
        self.assertEqual(self.call('check-in', userId='bob')[0], 403)
        self.assertEqual(self.call('check-in', token='bob', room='!two')[0], 403)
        self.assertEqual(self.call('check-in'), (201, {'credited': True}))
        self.assertEqual(self.call('check-in'), (200, {'credited': False}))
        self.assertEqual(self.call('balance')[1]['availablePoints'], 10)
        self.assertEqual(self.call('balance', room='!two')[1]['availablePoints'], 0)
        self.assertEqual(self.call('check-in', room='!two')[0], 201)
        path.write_text('[]')
        self.assertEqual(self.call('check-in')[0], 403)
