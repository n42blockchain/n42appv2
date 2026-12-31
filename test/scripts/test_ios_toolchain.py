"""Keep the iOS build, simulator and release jobs on a compatible Swift toolchain."""
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


class IosToolchain(unittest.TestCase):
    def test_workflows_check_ios_toolchain_before_building(self):
        for name in ('ci', 'test', 'release'):
            with self.subTest(name=name):
                workflow = (ROOT / '.github/workflows' / f'{name}.yml').read_text()
                job = workflow.split('runs-on: xcode-27', 1)[1]
                self.assertLess(job.index('scripts/check_ios_toolchain.sh'),
                                job.index('flutter pub get'))

    def test_simulator_build_precedes_suite(self):
        workflow = (ROOT / '.github/workflows/test.yml').read_text()
        ios = workflow.split('runs-on: xcode-27', 1)[1]
        self.assertLess(ios.index('flutter build ios --simulator --debug'),
                        ios.index('flutter test "${suites[@]}"'))

    def test_signing_suite_includes_all_native_signers_once(self):
        integration = ROOT / 'integration_test'
        suite = (integration / 'ci_native_signing.dart').read_text()
        for path in integration.glob('native_*_signing_test.dart'):
            self.assertEqual(suite.count(f"import '{path.name}'"), 1)
            alias = path.name.split('_')[1]
            self.assertEqual(suite.count(f'{alias}.main();'), 1)
