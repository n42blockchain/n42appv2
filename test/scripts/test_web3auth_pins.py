"""Keep the CocoaPods Web3Auth graph tied to reviewed source revisions."""
from pathlib import Path
import unittest

IOS = Path(__file__).resolve().parents[2] / 'ios'


class Web3AuthPins(unittest.TestCase):
    def test_checkout_revisions_and_versions(self):
        lock = (IOS / 'Podfile.lock').read_text()
        checkout = lock.split('CHECKOUT OPTIONS:\n')[1].split('\n\n')[0]
        for name, version, commit in (
            ('Web3Auth', '13.1.1', '3e4049ea167cf40b331e2165362f7f363de9edcc'),
            ('Torus-utils', '12.0.0', 'c2c10c7e499e1c6f3b07bd9e7655be56d9153883'),
            ('TorusSessionManager', '7.0.1', 'c4a9401e660624269e5367d0f439b647b6a0a419'),
        ):
            with self.subTest(name=name):
                self.assertIn(f'  - {name} ({version})', lock)
                self.assertIn(f'  {name}:\n    :commit: {commit}\n', checkout)

    def test_fetch_node_details_source(self):
        spec = (IOS / 'NativeDependencies/Torus-fetchNodeDetails.podspec').read_text()
        self.assertIn(':commit => "a7561e641863baddab80ac00d83aee398e62d083"', spec)
