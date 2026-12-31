import pathlib
import unittest
import xml.etree.ElementTree as ET

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / 'android/app/src'
ANDROID = '{http://schemas.android.com/apk/res/android}'


class UpdateChannels(unittest.TestCase):
    def test_play_excludes_installer(self):
        manifest = ET.parse(SRC / 'play/AndroidManifest.xml')
        removed = {p.get(ANDROID + 'name') for p in manifest.findall('uses-permission')
                   if p.get('{http://schemas.android.com/tools}node') == 'remove'}
        for permission in ['REQUEST_INSTALL_PACKAGES', 'UPDATE_PACKAGES_WITHOUT_USER_ACTION']:
            self.assertIn('android.permission.' + permission, removed)
        for source in ('play', 'main'):
            for path in (SRC / source).rglob('*.kt'):
                self.assertNotIn('PackageInstaller', path.read_text(), str(path))

    def test_website_installer_is_private(self):
        app = ET.parse(SRC / 'website/AndroidManifest.xml').find('application')
        for component in ('receiver', 'provider'):
            self.assertEqual(app.find(component).get(ANDROID + 'exported'), 'false')

    def test_distribution_is_explicit(self):
        build = (ROOT / 'build_release.sh').read_text()
        self.assertIn('N42_WEBSITE_APK=1 flutter build apk', build)
        self.assertIn('N42_WEBSITE_APK=0 flutter build appbundle', build)


class Arm64Candidate(unittest.TestCase):
    def test_require_only_arm64_native_libraries(self):
        from scripts.release.android_updates import verify_arm64
        import io
        import zipfile
        names = ['lib/arm64-v8a/' + name for name in (
            'libapp.so', 'libflutter.so', 'libTrustWalletCore.so', 'libgojni.so',
            'libsqlcipher.so', 'libn42_mls.so', 'libn42_pq.so', 'libvodozemac_bindings_dart.so',
        )]
        for entries in (names, names[:2], names + ['lib/x86_64/libapp.so']):
            buf = io.BytesIO()
            with zipfile.ZipFile(buf, 'w') as archive:
                for entry in entries:
                    archive.writestr(entry, b'fixture')
            if entries == names:
                verify_arm64(buf)
            else:
                with self.assertRaises(ValueError):
                    verify_arm64(buf)


class UpdateRelease(unittest.TestCase):
    def test_reject_other_flavors_and_debug(self):
        from scripts.release.android_updates import PERMISSIONS, release_code
        data = "package: name='ai.n42.www' versionCode='123'\n" + '\n'.join(
            f"uses-permission: name='{name}'" for name in PERMISSIONS)
        self.assertEqual(release_code(data), 123)
        for bad in (data.replace('ai.n42.www', 'other'), data + '\napplication-debuggable',
                    data.replace(PERMISSIONS[0], 'other')):
            with self.assertRaises(ValueError):
                release_code(bad)

    def test_check_bundle_bytes(self):
        from scripts.release.android_updates import PERMISSIONS, verify_play
        import io
        import zipfile
        for manifest, dex in [(b'ok', b'ok'), (PERMISSIONS[0].encode(), b'ok'),
                              (b'ok', b'n42-website-updates')]:
            buf = io.BytesIO()
            with zipfile.ZipFile(buf, 'w') as archive:
                archive.writestr('base/manifest/AndroidManifest.xml', manifest)
                archive.writestr('base/dex/classes2.dex', dex)
            if manifest == dex == b'ok':
                verify_play(buf)
            else:
                with self.assertRaises(ValueError):
                    verify_play(buf)

    def test_delta_matches_target_zip(self):
        from scripts.release.android_updates import make_delta
        import gzip
        import struct
        import tempfile
        import zipfile
        with tempfile.TemporaryDirectory() as folder:
            old, new, patch = [pathlib.Path(folder) / n for n in ('old', 'new', 'patch')]
            for path in (old, new):
                with zipfile.ZipFile(path, 'w') as z:
                    z.writestr('changed', path.name * len(path.name))
                    z.writestr('same', bytes(range(256)) * 100)
            make_delta(old, new, patch)
            result = bytearray()
            with gzip.open(patch) as data:
                self.assertEqual(data.read(5), b'N42D1')
                while header := data.read(8):
                    offset, count = struct.unpack('>ii', header)
                    result.extend(data.read(count) if offset == -1 else
                                  old.read_bytes()[offset:offset + count])
            self.assertEqual(result, new.read_bytes())
            self.assertLess(patch.stat().st_size, new.stat().st_size)
