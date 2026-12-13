import unittest

from scripts.wallet_income_pilot import summarize


class PilotTest(unittest.TestCase):
    def test_two_cycles_and_refund_keep_separate_denominators(self):
        rows = [
            ['p01', 'pilot', '1', 'settled', '50', '120', '', '0'],
            ['p01', 'pilot', '2', 'settled', '45', '180', '', '1'],
            ['p02', 'pilot', '1', 'refunded', '10', '', '90', '0'],
            ['p03', 'pilot', '1', 'pending', '', '', '', '0'],
            ['p01', 'control', '1', 'settled', '100', '90', '', '0'],
        ]
        data = summarize(rows)
        self.assertEqual(data['pilot'], dict(
            attempts=4, settled=2, funded_users=1, voluntary_repeat_users=1,
            total_cost_cents=105, pending=1, refunded=1,
            settlement_p95_seconds=180, recovery_p95_seconds=90))
        self.assertEqual(data['control']['voluntary_repeat_users'], 0)
        self.assertIsNone(data['control']['recovery_p95_seconds'])

    def test_rejects_duplicate_rows_identifiers_and_inconsistent_states(self):
        row = ['p01', 'pilot', '1', 'pending', '', '', '', '0']
        for dataset in [[row, row], [['p00', *row[1:]]], [['person@example.test', *row[1:]]],
                        [[*row[:4], '5', '20', '', '0']], [[*row, 'extra']]]:
            with self.assertRaises(ValueError):
                summarize(dataset)
