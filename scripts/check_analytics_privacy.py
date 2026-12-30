"""Check source defaults or the actual merged Android manifest and built iOS plist."""
import argparse
import plistlib
import re
import xml.etree.ElementTree as ET
from pathlib import Path

ANDROID = "{http://schemas.android.com/apk/res/android}"
FLAGS = {
    "firebase_analytics_collection_enabled": False,
    "firebase_analytics_collection_deactivated": True,
    "google_analytics_automatic_screen_reporting_enabled": False,
    "com.facebook.sdk.AutoLogAppEventsEnabled": False,
    "com.facebook.sdk.AdvertiserIDCollectionEnabled": False,
}
IOS_FLAGS = {
    "FIREBASE_ANALYTICS_COLLECTION_ENABLED": False,
    "FIREBASE_ANALYTICS_COLLECTION_DEACTIVATED": True,
    "FirebaseAutomaticScreenReportingEnabled": False,
    "FacebookAutoLogAppEventsEnabled": False,
    "FacebookAdvertiserIDCollectionEnabled": False,
}


def check_android(path):
    nodes = ET.parse(path).findall("application/meta-data")
    for key, value in FLAGS.items():
        values = [n.get(ANDROID + "value") for n in nodes if n.get(ANDROID + "name") == key]
        if values != [str(value).lower()]:
            raise ValueError(f"{path}: missing, duplicated or unsafe {key}")


def check_ios(path):
    with path.open("rb") as source:
        flags = plistlib.load(source)
    for key, value in IOS_FLAGS.items():
        if flags.get(key) is not value:
            raise ValueError(f"{path}: missing or unsafe {key}")


def check_dart(root):
    vendor = re.compile(r"""(?:import|export)\s+['"]package:(?:firebase_analytics|amplitude_flutter|segment_analytics|flutter_segment|facebook_app_events)/""")
    for path in root.rglob("*.dart"):
        code = path.read_text(encoding="utf-8")
        if vendor.search(code):
            raise ValueError(f"{path}: direct analytics SDK dependency")
        if not path.is_relative_to(root / "core/analytics"):
            continue
        allowed = {"dart:async", "dart:math", "package:n42_chat/n42_chat.dart",
                   "batch_scheduler.dart"}
        imports = re.findall(r"""(?:import|export|part)\s+['"]([^'"]+)['"]""", code)
        if set(imports) - allowed or re.search(r"\b(?:print|debugPrint|log)\s*\(", code):
            raise ValueError(f"{path}: unexpected local metrics dependency or log")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--android", type=Path)
    parser.add_argument("--ios", type=Path)
    args = parser.parse_args()
    if not (args.android or args.ios):
        check_android(Path("android/app/src/main/AndroidManifest.xml"))
        check_ios(Path("ios/Runner/Info.plist"))
        check_dart(Path("lib"))
    if args.android:
        check_android(args.android)
    if args.ios:
        check_ios(args.ios)
    print("Analytics privacy checks passed.")
