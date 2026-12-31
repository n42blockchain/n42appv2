import unittest
from unittest.mock import patch

import wallet_service_check as check


class ServiceCheckTest(unittest.TestCase):
    def test_contracts(self):
        valid = {
            'ai': (401, {'error': {'message': 'Authentication required'}}),
            'rtc': (200, {'org.matrix.msc4143.rtc_foci': [
                {'type': 'livekit', 'livekit_service_url': 'https://m.si46.world/livekit/jwt'}
            ]}),
            'community': (401, {}),
            'swap_auth': (401, {'code': 400, 'err': 'unauthorized'}),
            'rtc_auth': (400, {'errcode': 'M_BAD_JSON'}),
            'social': (200, {'web_oauth': True,
                             'web_providers': ['google', 'apple', 'facebook'],
                             'native_oidc_providers': ['apple', 'facebook']}),
            'loyalty': (401, {'code': 1, 'message': 'unauthorized'}),
            'swap': (200, {'code': 200, 'data': [
                {'address': '0x' + '1' * 40, 'chain': 'ETH', 'symbol': 'TEST'}
            ]}),
        }
        self.assertEqual(set(valid), set(check.URLS))
        for name, (status, payload) in valid.items():
            with self.subTest(name=name):
                self.assertTrue(check.matches(name, status, payload))
                self.assertFalse(check.matches(name, 404, payload))
                self.assertFalse(check.matches(name, status, {"unexpected": True}))
                self.assertFalse(check.matches(name, status, []))

    def test_provider_regressions(self):
        data = {'web_oauth': True, 'web_providers': ['google', 'facebook', 'apple'],
                'native_oidc_providers': ['apple', 'facebook']}
        for field, value in [('web_oauth', False), ('web_providers', ['google']),
                             ('native_oidc_providers', 'apple facebook')]:
            self.assertFalse(check.matches('social', 200, {**data, field: value}))
        self.assertFalse(check.matches('rtc_auth', 400, {'errcode': 'M_UNKNOWN'}))

    def test_empty_tokens_and_wrong_rtc_host(self):
        self.assertFalse(check.matches('swap', 200, {'code': 200, 'data': []}))
        self.assertFalse(check.matches('rtc', 200, {'org.matrix.msc4143.rtc_foci': [
            {'type': 'livekit', 'livekit_service_url': 'https://example.org'}
        ]}))

    def test_snapshot_does_not_include_response_contents(self):
        with patch.object(check, 'fetch', side_effect=[
            (401, {'error': {'message': 'Authentication required'}}),
            TimeoutError('private'), (404, None), (200, {'data': 'private'}), (400, None), (200, None), (401, None), (401, {}),
        ]):
            snapshot = check.snapshot()
        self.assertNotIn('private', str(snapshot))
        self.assertTrue(snapshot['checks']['ai']['ok'])
        self.assertEqual(snapshot['checks']['rtc']['status'], 'TimeoutError')
        self.assertFalse(snapshot['checks']['swap']['ok'])

    def test_network_failure_keeps_other_checks_running(self):
        with patch.object(check, 'fetch', side_effect=TimeoutError), patch('builtins.print') as log:
            self.assertEqual(check.main(), 1)
            self.assertEqual(log.call_count, 8)


if __name__ == '__main__':
    unittest.main()
