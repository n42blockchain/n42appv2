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
                        ios.index('flutter test integration_test/'))
