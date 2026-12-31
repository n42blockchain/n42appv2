import plistlib
import tempfile
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET

from scripts import check_analytics_privacy as audit


class AnalyticsPrivacyTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)

    def test_binary_plist_requires_boolean(self):
        path = self.root / "Info.plist"
        path.write_bytes(plistlib.dumps(audit.IOS_FLAGS, fmt=plistlib.FMT_BINARY))
        audit.check_ios(path)
        for key in audit.IOS_FLAGS:
            path.write_bytes(plistlib.dumps({**audit.IOS_FLAGS, key: "false"}))
            with self.assertRaises(ValueError):
                audit.check_ios(path)

    def test_conflicting_manifest(self):
        manifest = ET.parse("android/app/src/main/AndroidManifest.xml")
        app = manifest.find("application")
        path = self.root / "AndroidManifest.xml"
        for key in audit.FLAGS:
            extra = ET.SubElement(app, "meta-data", {audit.ANDROID + "name": key})
            manifest.write(path)
            with self.assertRaises(ValueError):
                audit.check_android(path)
            app.remove(extra)

    def test_direct_vendor_and_local_exports(self):
        folder = self.root / "core/analytics"
        folder.mkdir(parents=True)
        for code in ["export 'package:firebase_analytics/firebase_analytics.dart';",
                     "import 'package:http/http.dart';", "debugPrint('synthetic');"]:
            (folder / "probe.dart").write_text(code)
            with self.assertRaises(ValueError):
                audit.check_dart(self.root)
