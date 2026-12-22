import json
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
SCRIPT = ROOT / 'scripts/release/validate_release_config.py'


class ReleaseConfigTest(unittest.TestCase):
    def run_config(self, content, suffix='.env'):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / f'config{suffix}'
            path.write_text(content)
            return subprocess.run(
                ['python3', str(SCRIPT), str(path)],
                text=True,
                capture_output=True,
            )

    def test_valid_config_reports_only_metadata(self):
        result = self.run_config(
            'PROXY_BASE_URL=https://api.n42.world/proxy\n'
            'N42_TESTNET_RPC=https://testrpc.n42.world\n'
            'MINING_WS_URL=wss://ws.n42.world\n'
            'PROXY_AUTH_TOKEN=private-value\n'
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(json.loads(result.stdout), {'keys': 4, 'validated': True})
        self.assertNotIn('private-value', result.stdout + result.stderr)

    def test_rejects_deprecated_tokenview_key(self):
        result = self.run_config('TOKENVIEW_API_KEY=old-key\n')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('TOKENVIEW_API_KEY is deprecated', result.stderr)
        self.assertNotIn('old-key', result.stderr)

    def test_rejects_insecure_or_unresolved_urls(self):
        result = self.run_config(
            'PROXY_BASE_URL=http://api.n42.world/proxy\n'
            'N42_TESTNET_RPC=undefined\n'
        )
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('PROXY_BASE_URL must use https://', result.stderr)
        self.assertIn('N42_TESTNET_RPC is empty or a placeholder', result.stderr)

    def test_rejects_duplicate_dotenv_keys(self):
        result = self.run_config('PROXY_BASE_URL=https://api.n42.world\nPROXY_BASE_URL=https://other.test\n')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('duplicate keys', result.stderr)

    def test_accepts_json_scalar_values(self):
        result = self.run_config(
            '{"PROXY_BASE_URL":"https://api.n42.world/proxy","N42_MPC_ENABLED":true}\n',
            suffix='.json',
        )
        self.assertEqual(result.returncode, 0, result.stderr)


if __name__ == '__main__':
    unittest.main()
