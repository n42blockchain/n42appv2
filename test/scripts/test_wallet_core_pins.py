"""Verify shared mobile dependency pins without fetching build artifacts."""
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
VERSION = '4.11.2'


class WalletCorePins(unittest.TestCase):
    def test_android_release(self):
        gradle = (ROOT / 'android/app/build.gradle.kts').read_text()
        self.assertEqual(re.findall(r'com.trustwallet:wallet-core:([^"]+)', gradle), [VERSION])
        self.assertIn('13830ba664d5c7bf412de2979203b543f804165ac107a088e2fa11bdf7c1f7f1', gradle)
        self.assertIn('dependsOn(checkCore)', gradle)

    def test_host_and_mining_use_one_evm_artifact(self):
        host = (ROOT / 'android/app/build.gradle.kts').read_text()
        plugin = ROOT / 'plugins/flutter_mining/android'
        self.assertIn('compileOnly(project(":evm-module"))', host)
        self.assertIn("implementation project(':evm-module')", (plugin / 'build.gradle').read_text())
        self.assertTrue((plugin / 'libs/evm.aar').is_file())
        self.assertFalse((ROOT / 'android/app/libs/evm.aar').exists())

    def test_ios_release(self):
        lock = (ROOT / 'ios/Podfile.lock').read_text()
        for name, module, digest in (
            ('TrustWalletCore', 'WalletCore', '985c21c656f5543e33eb075ad4c05b065ab885f8788edd1446c55343bb24833e'),
            ('WalletCoreSwiftProtobuf', 'WalletCoreSwiftProtobuf', '032c33e682cdd19850d19c4f0525b920c2e0f411fa52f1f36855d707533efb12'),
        ):
            spec = (ROOT / f'ios/NativeDependencies/{name}.podspec').read_text()
            self.assertIn(f"s.version = '{VERSION}'", spec)
            self.assertIn(f"https://github.com/trustwallet/wallet-core/releases/download/{VERSION}/{module}.xcframework.zip'", spec)
            self.assertIn(f":sha256 => '{digest}'", spec)
            self.assertIn(f'  - {name} ({VERSION})', lock)
