"""Verify shared mobile dependency pins without fetching build artifacts."""
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
VERSION = '4.10.0'


class WalletCorePins(unittest.TestCase):
    def test_android_release(self):
        gradle = (ROOT / 'android/app/build.gradle.kts').read_text()
        self.assertEqual(re.findall(r'com.trustwallet:wallet-core:([^"]+)', gradle), [VERSION])
        self.assertIn('2611d5ae0e9515618382522e41266081575baa6c9ad5c836678d5195d8dad745', gradle)
        self.assertIn('dependsOn(checkCore)', gradle)

    def test_ios_release(self):
        lock = (ROOT / 'ios/Podfile.lock').read_text()
        for name, module, digest in (
            ('TrustWalletCore', 'WalletCore', 'edd5dc6d32ae674252c5f4f016939d325d0618afa30c278f71b47b3d93c97293'),
            ('WalletCoreSwiftProtobuf', 'WalletCoreSwiftProtobuf', '246a72cd03d4c470cc17b3e71be686e495fc40224baa3361ccfe6bae9c890f9f'),
        ):
            spec = (ROOT / f'ios/NativeDependencies/{name}.podspec').read_text()
            self.assertIn(f"s.version = '{VERSION}'", spec)
            self.assertIn(f"https://github.com/trustwallet/wallet-core/releases/download/{VERSION}/{module}.xcframework.zip'", spec)
            self.assertIn(f":sha256 => '{digest}'", spec)
            self.assertIn(f'  - {name} ({VERSION})', lock)
