import json
import tempfile
import unittest
from pathlib import Path

from backend.analytics.operators import update


class OperatorTest(unittest.TestCase):
    def test_enrollment_rotation_and_revocation(self):
        with tempfile.TemporaryDirectory() as root:
            path = Path(root) / 'users.json'
            path.write_text(json.dumps({'a'*64: ['legacy-admin', 'admin']}))
            update(path, 'alex', 'viewer', 'b'*64)
            with self.assertRaises(ValueError):
                update(path, 'other', 'admin', 'b'*64)
            with self.assertRaises(ValueError):
                update(path, 'legacy-new', 'admin', 'c'*64)
            with self.assertRaises(ValueError):
                update(path, 'alex', 'admin', 'short')
            update(path, 'alex', 'admin', 'c'*64)
            self.assertNotIn('b'*64, path.read_text())
            update(path, 'legacy-admin', 'revoke')
            with self.assertRaises(ValueError):
                update(path, 'alex', 'revoke')
            self.assertEqual(json.loads(path.read_text()), {'c'*64: ['alex', 'admin']})
            self.assertEqual(path.stat().st_mode & 0o777, 0o640)
