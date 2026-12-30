import hashlib
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from urllib.error import URLError

from scripts import prepare_mlkit_resources as resources


class ResourceCacheTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.cache = Path(directory.name)
        self.start = patch.object(resources, 'CACHE', self.cache)
        self.start.start()
        self.addCleanup(self.start.stop)
        self.digest = hashlib.sha256(b'valid').hexdigest()

    def test_uses_the_exact_bytes_verified(self):
        (self.cache / 'test.bundle.zip').write_bytes(b'valid')
        with patch.object(Path, 'read_bytes', side_effect=[b'valid', b'changed']):
            self.assertEqual(resources.fetch_verified('test', self.digest), b'valid')

    @patch('time.sleep')
    @patch('urllib.request.urlopen')
    def test_retries_then_replaces_corrupt_cache(self, fetch, sleep):
        file = self.cache / 'test.bundle.zip'
        file.write_bytes(b'broken')
        fetch.side_effect = [URLError('offline'), io.BytesIO(b'valid')]
        self.assertEqual(resources.fetch_verified('test', self.digest), b'valid')
        self.assertEqual(file.read_bytes(), b'valid')
        sleep.assert_called_once_with(2)

    @patch('urllib.request.urlopen')
    def test_wrong_digest_never_enters_cache(self, fetch):
        fetch.return_value = io.BytesIO(b'wrong')
        with self.assertRaisesRegex(ValueError, 'Checksum mismatch'):
            resources.fetch_verified('test', self.digest)
        self.assertEqual(list(self.cache.iterdir()), [])
