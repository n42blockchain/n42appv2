import json
from types import SimpleNamespace
import unittest
from unittest.mock import Mock, patch

from scripts import run_chat_recovery_probe as probe


class RecoveryRunnerTest(unittest.TestCase):
    def run_fixture(self, *reports):
        args = SimpleNamespace(platform='ios', cycles=1, loopback_invite=True)
        read = Mock(side_effect=[json.dumps(report) for report in reports])
        launch = Mock()
        with patch.object(probe.time, 'sleep'), patch('builtins.print'):
            probe.run_cycles(args, read, launch)
        self.assertEqual(launch.call_count, 2)

    def setUp(self):
        self.seed = dict(cycle=1, passed=True, loopback=True, replay=False,
                         membership=True, privacy=True, decodeUs={'avif': -1, 'webp': 21, 'jpg': 30})
        self.restart = dict(self.seed, cycle=2, replay=True)

    def test_old_failure_cannot_mask_new_run(self):
        old = dict(cycle=0, passed=False, stage='loopback')
        self.run_fixture(old, old, self.seed, self.seed, self.restart)

    def test_rejects_missing_live_or_replay_evidence(self):
        for field in ('loopback', 'replay', 'membership', 'privacy'):
            with self.subTest(field=field), self.assertRaises(RuntimeError):
                self.run_fixture({'cycle': 0}, self.seed, dict(self.restart, **{field: False}))

    def test_rejects_missing_or_broken_fallback_codecs(self):
        for metrics in ({}, {'avif': 10, 'webp': -1, 'jpg': 25}):
            with self.assertRaises(RuntimeError):
                self.run_fixture({'cycle': 0}, self.seed, dict(self.restart, decodeUs=metrics))

    def test_rejects_new_failure_and_skipped_cycles(self):
        for data in (dict(cycle=1, passed=False), dict(self.restart, cycle=3)):
            with self.assertRaises(RuntimeError):
                self.run_fixture({'cycle': 0}, self.seed, data)
