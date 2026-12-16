from pathlib import Path
import unittest


class WalletEnvExampleTest(unittest.TestCase):
    def test_public_defaults(self):
        path = Path(__file__).resolve().parents[2] / '.env.example'
        values = {}
        for line in path.read_text().splitlines():
            if not line.strip() or line.startswith('#'):
                continue
            key, value = line.split('=', 1)
            self.assertNotIn(key, values)
            values[key] = value
            if key.endswith(('_TOKEN', '_KEY', '_PASSWORD', '_SECRET')):
                self.assertFalse(value, key)
        self.assertEqual(values['ETH_RPC_URL'], 'https://ethereum-rpc.publicnode.com')
        self.assertEqual(values['N42_TESTNET_RPC'], 'https://testrpc2.n42.world')
        self.assertEqual(values['MINING_RPC_URL'], 'https://rpc.n42.world')
        self.assertNotIn('TOKENVIEW_API_KEY', values)
        self.assertEqual(values['N42_NATIVE_AUTH_URL'], 'https://n42.world')
        self.assertEqual(values['N42_CHAT_FACEBOOK_IOS_ENABLED'], 'true')
