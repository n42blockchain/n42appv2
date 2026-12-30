import io
import json
import tempfile
import unittest
from pathlib import Path

from backend.analytics.collector import collector
from backend.analytics.server import Store, today


class CollectorTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.store = Store(Path(temp.name) / 'prod.sqlite')
        self.post = collector(self.store)
        self.data = dict(schema=1, scope='chat', day=str(today()), id='a'*32,
                         rows=[['chat_sync', 'success', 'lt1s', 5]])

    def request(self, raw=None, **options):
        body = raw if raw is not None else json.dumps(self.data).encode()
        env = dict(REQUEST_METHOD='POST', PATH_INFO='/v1/analytics/reports',
                   CONTENT_TYPE='application/json', CONTENT_LENGTH=str(len(body)))
        env.update(options)
        env['wsgi.input'] = io.BytesIO(body)
        status = []
        self.assertEqual(b''.join(self.post(env, lambda s, h: status.append(s))), b'')
        return int(status[0][:3])

    def test_private_routes_and_invalid_input(self):
        for path in ('/', '/api/dashboard', '/api/clear', '/api/import', '/api/session'):
            self.assertEqual(self.request(PATH_INFO=path), 404)
        self.assertEqual(self.request(REQUEST_METHOD='GET'), 405)
        self.assertEqual(self.request(QUERY_STRING='extra=1'), 400)
        self.assertEqual(self.request(CONTENT_LENGTH='262145'), 413)
        self.assertEqual(self.request(CONTENT_TYPE='text/plain'), 415)
        self.assertEqual(self.request(b'{"scope":0,"scope":1}'), 400)
        self.data['rows'][0][3] = 4
        self.assertEqual(self.request(), 400)
        self.assertFalse(self.store.dashboard()['audit'])

    def test_same_receipt_for_replay_and_control(self):
        self.assertEqual(self.request(), 204)
        self.assertEqual(self.request(), 204)
        self.assertEqual(len(self.store.dashboard()['audit']), 1)
        self.store.change('collection', {'enabled': False})
        self.assertEqual(self.request(), 503)
