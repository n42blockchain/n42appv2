import csv
import json
import threading
import unittest
from http.client import HTTPConnection

from scripts.analytics_fixture import CATALOG, make_server


class AnalyticsFixtureTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = make_server()
        cls.worker = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.worker.start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.worker.join()
        cls.server.server_close()

    def request(self, path, data):
        conn = HTTPConnection('127.0.0.1', self.server.server_port, timeout=5)
        try:
            conn.request('POST', '/v1/analytics/' + path, json.dumps(data),
                         {'Content-Type': 'application/json'})
            response = conn.getresponse()
            return response.status, json.loads(response.read())
        finally:
            conn.close()

    def test_replayed_batches(self):
        for offset in range(0, 10000, 20):
            batch = [dict(event_id=i, event='tx_submit', outcome='unknown',
                          duration_bucket='lt1s') for i in range(offset, offset + 20)]
            self.assertEqual(self.request('events', batch), (200, ['accepted'] * 20))
            self.assertEqual(self.request('events', batch), (200, ['duplicate'] * 20))
        self.assertEqual(self.server.counts[('tx_submit', 'unknown', 'lt1s')], 10000)

    def test_batch_envelopes(self):
        sample = dict(batch_id=1, event='chat_sync', outcome='timeout',
                      duration_bucket='longer', count=5)
        invalid = [dict(sample, **{k: v}) for k, v in (
            ('text', 'synthetic'), ('address', 'synthetic'), ('session_id', 1),
            ('event', 'wallet_unlock'), ('count', True), ('count', 4),
            ('count', 101), ('duration_bucket', []), ('outcome', 'raw'),
            ('batch_id', 'synthetic'))]
        self.assertEqual(self.request('quality', invalid + [sample, sample]),
                         (200, ['invalid'] * len(invalid) + ['accepted', 'duplicate']))
        self.assertEqual(self.server.counts[('chat_sync', 'timeout', 'longer')], 5)
        self.assertEqual(self.request('events', [sample]), (200, ['invalid']))
        self.assertEqual(self.request('quality', [sample] * 21)[0], 400)
        self.assertEqual(self.request('quality', ['x' * 32768])[0], 413)
        self.assertEqual(self.request('unknown', [sample])[0], 404)

    def test_p1_pilot(self):
        event = dict(event_id=30000, event='swap', outcome='pending', duration_bucket='lt1s')
        media = dict(batch_id=30001, event='chat_media_preview', outcome='cancelled',
                     duration_bucket='lt1s', count=5)
        self.assertEqual(self.request('events', [
            event, dict(event, event_id=30001, event='payment_reconcile', outcome='success'),
            dict(event, event='chat_media_preview'), dict(event, event='unused_event'),
            dict(event, event_id=30002, event='asset_refresh', outcome='partial'),
        ]), (200, ['accepted', 'accepted', 'invalid', 'invalid', 'accepted']))
        self.assertEqual(self.request('quality', [
            media, dict(media, event='chat_sync'), dict(media, size=123),
        ]), (200, ['accepted', 'invalid', 'invalid']))

    def test_catalog_routes_and_sensitive_canary(self):
        with CATALOG.open(encoding="utf-8", newline="") as source:
            rows = list(csv.DictReader(source))
        self.assertEqual(len(rows), 83)
        marker = "SYNTHETIC_NEVER_COLLECT"
        for index, row in enumerate(rows, 40000):
            quality = row["kind"] == "aggregate"
            route = "quality" if quality else "events"
            sample = dict(event=row["event"], outcome="success", duration_bucket="lt1s")
            if quality:
                sample.update(batch_id=index, count=5)
            else:
                sample.update(event_id=index)
            poison = [dict(sample, **{field: marker}) for field in
                      ("address", "message", "token", "query", "amount", "url", "error")]
            expected = "invalid" if row["kind"] == "view" else "accepted"
            self.assertEqual(self.request(route, poison + [sample]),
                             (200, ["invalid"] * len(poison) + [expected]))
            self.assertEqual(self.request("events" if quality else "quality", [sample]),
                             (200, ["invalid"]))
        self.assertNotIn(marker, repr(self.server.counts))
