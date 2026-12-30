import hashlib
import json
from contextlib import closing
import tempfile
import threading
import unittest
from datetime import timedelta
from http.client import HTTPConnection
from pathlib import Path
from unittest.mock import patch

from backend.analytics.server import CATALOG, Store, make_server, today


def report(i=0, scope='wallet'):
    rows = [[event, 'wallet', 'none', 1] if item['kind'] == 'view'
            else [event, 'success', 'lt250ms', 5]
            for event, item in CATALOG.items() if item['scope'] == scope]
    return dict(schema=1, id=f'{i:032x}', day=str(today()), scope=scope, rows=rows)


class AdminTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.path = Path(tmp.name) / 'stats.db'
        self.store = Store(self.path)

    def test_catalog_and_threshold(self):
        for scope in ('wallet', 'chat'):
            for i in range(29):
                self.assertTrue(self.store.ingest(report(i, scope)))
        rows = Store(self.path).dashboard()['rows']
        self.assertEqual(len(rows), 43)
        self.assertFalse(self.store.ingest(report()))
        for scope in ('wallet', 'chat'):
            self.store.ingest(report(29, scope))
        rows = self.store.dashboard()['rows']
        self.assertEqual(len(rows), 83)
        self.assertEqual({r[1] for r in rows}, set(CATALOG))
        for _, event, _, _, count in rows:
            self.assertEqual(count, 30 if event == 'surface_view' else 150)

    def test_atomic_validation(self):
        for patch in [dict(schema=True), dict(scope='chat'), dict(id='email'),
                      dict(address='private'), dict(day=str(today()-timedelta(days=7))),
                      dict(day=str(today()+timedelta(days=1))), dict(rows=[])]:
            with self.assertRaises(ValueError):
                self.store.ingest({**report(), **patch})
        for row in [['tx_submit', 'success', 'lt250ms', 1],
                    ['tx_submit', 'success', 'longer', True],
                    ['tx_submit', 'private', 'lt1s', 1],
                    ['tx_submit', 'failed', 'private', 1],
                    ['reward_redeem', 'failed', 'lt1s', 4],
                    ['chat_sync', 'failed', 'lt1s', 5],
                    ['surface_view', 'account', 'none', 2]]:
            data = report()
            data['rows'].append(row)
            with self.assertRaises(ValueError):
                self.store.ingest(data)
        self.assertFalse(self.store.dashboard()['rows'])

    def test_retention_and_split_buckets(self):
        data = report(0, 'chat')
        for i in range(30):
            row = ['chat_sync', 'success', 'lt1s' if i else 'lt3s', 5]
            self.store.ingest(dict(data, id=f'{i:032x}', rows=[row]))
        self.assertFalse(self.store.dashboard()['rows'])
        self.store.ingest(report())
        day = today()
        with patch('backend.analytics.server.today', return_value=day+timedelta(days=89)):
            self.assertTrue(self.store.dashboard()['rows'])
        with patch('backend.analytics.server.today', return_value=day+timedelta(days=90)):
            self.assertFalse(self.store.dashboard()['rows'])
            self.assertFalse(self.store.dashboard()['audit'])
            with self.assertRaises(ValueError):
                self.store.ingest(data)

    def test_collector_dashboard_cannot_mix_manual_reports(self):
        server = make_server(self.store, 0, 'a'*32, 'b'*32, collector_db=True)
        self.addCleanup(server.server_close)
        threading.Thread(target=server.serve_forever, daemon=True).start()
        self.addCleanup(server.shutdown)
        headers = {'Authorization': 'Bearer '+'a'*32, 'Content-Type': 'application/json'}
        with closing(HTTPConnection(*server.server_address)) as conn:
            conn.request('POST', '/api/import', json.dumps(report()), headers)
            self.assertEqual(conn.getresponse().status, 403)
        with closing(HTTPConnection(*server.server_address)) as conn:
            conn.request('GET', '/api/dashboard', headers=headers)
            view = json.loads(conn.getresponse().read())
            self.assertTrue(view['collector'])
            self.assertFalse(view['rows'])

    def test_named_operator_revocation_and_second_approval(self):
        path = self.path.parent / 'operators.json'
        def digest(key):
            return hashlib.sha256((key*32).encode()).hexdigest()
        users = {digest('x'): ['alice', 'admin'], digest('y'): ['bob', 'admin'],
                 digest('z'): ['eve', 'viewer']}
        path.write_text(json.dumps(users))
        server = make_server(self.store, 0, 'a'*32, 'b'*32, collector_db=True, operators=path)
        self.addCleanup(server.server_close)
        threading.Thread(target=server.serve_forever, daemon=True).start()
        self.addCleanup(server.shutdown)

        def call(key, path='dashboard', body=None):
            with closing(HTTPConnection(*server.server_address)) as conn:
                conn.request('GET' if body is None else 'POST', '/api/'+path,
                             json.dumps(body) if body is not None else None,
                             {'Authorization': 'Bearer '+key*32, 'Content-Type': 'application/json'})
                result = conn.getresponse()
                return result.status, json.loads(result.read())

        self.assertEqual(call('a')[0], 401)
        self.assertEqual(call('z', 'collection', {'enabled': False})[0], 403)
        self.assertEqual(call('x', 'collection', {'enabled': False})[0], 200)
        self.assertEqual(call('x', 'collection', {'enabled': True})[0], 200)
        self.store.ingest(report())
        first = call('x', 'clear', {'confirm': 'CLEAR'})
        self.assertEqual(first[0], 202)
        approval = {'confirm': 'CLEAR', 'request': first[1]['request']}
        self.assertEqual(call('x', 'clear', approval)[0], 403)
        self.assertTrue(call('x')[1]['rows'])
        self.assertNotIn('approval', call('z')[1])
        path.write_text(json.dumps({k: v for k, v in users.items() if k != digest('x')}))
        self.assertEqual(call('x')[0], 401)
        self.assertNotEqual(call('y', 'clear', approval)[0], 200)
        self.assertTrue(call('y')[1]['rows'])
        path.write_text(json.dumps(users))
        approval['request'] = call('x', 'clear', {'confirm': 'CLEAR'})[1]['request']
        self.assertEqual(call('y')[1]['approval']['operator'], 'alice')
        self.assertEqual(call('y', 'clear', approval)[0], 200)
        self.assertNotEqual(call('y', 'clear', approval)[0], 200)
        view = call('y')[1]
        self.assertFalse(view['rows'])
        self.assertEqual(view['audit'][0][1:], ['clear', 'bob'])
        self.assertNotIn(digest('x'), str(view))
        path.write_text('{}')
        self.assertEqual(call('y')[0], 401)

    def test_roles_and_actions(self):
        snapshot = {'checked': 123, 'checks': {'swap': {'status': 404, 'ok': False}}}
        server = make_server(self.store, 0, 'a'*32, 'b'*32, 'c'*32,
                             services=lambda: snapshot)
        self.addCleanup(server.server_close)
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()
        self.addCleanup(server.shutdown)

        def request(route, data=None, token='a', **headers):
            con = HTTPConnection(*server.server_address)
            try:
                con.request('GET' if data is None else 'POST', '/api/'+route,
                            json.dumps(data) if data is not None else None,
                            {'Authorization': 'Bearer '+token*32,
                             'Content-Type': 'application/json', **headers})
                res = con.getresponse()
                return res.status, json.loads(res.read())
            finally:
                con.close()

        self.assertEqual(request('session', {}, 'c')[0], 200)
        self.assertEqual(request('session', {}, 'c')[0], 401)
        self.assertEqual(request('dashboard', token='x')[0], 401)
        self.assertEqual(request('dashboard', Origin='https://example.com')[0], 403)
        self.assertEqual(request('dashboard', Host='example.com')[0], 403)
        self.assertEqual(request('import', report(), 'b')[0], 403)
        self.assertEqual(request('import', report(), **{'Content-Type': 'text/plain'})[0], 400)
        self.assertEqual(request('import', report())[0], 200)
        self.assertEqual(request('collection', {'enabled': False})[0], 200)
        self.assertEqual(request('import', report(2))[0], 409)
        self.assertFalse(Store(self.path).dashboard()['enabled'])
        self.assertEqual(request('clear', {})[0], 400)
        self.assertEqual(request('clear', {'confirm': 'CLEAR'})[0], 200)
        self.assertEqual(request('collection', {'enabled': True})[0], 200)
        self.assertFalse(request('import', report())[1]['accepted'])
        view = request('dashboard', token='b')[1]
        self.assertEqual(view['services'], snapshot)
        self.assertEqual(request('dashboard')[1]['services'], snapshot)
        self.assertNotIn('services', request('dashboard?demo=1')[1])
        self.assertEqual(request('clear', {'confirm': 'CLEAR'}, 'b')[0], 403)
        self.assertEqual(request('collection', {'enabled': False}, 'b')[0], 403)
        self.assertEqual(view['rows'], [])
        self.assertNotIn('audit', view)
        self.assertEqual(len(request('dashboard?demo=1')[1]['rows']), 83*7)
        self.assertTrue(request('dashboard')[1]['audit'])
