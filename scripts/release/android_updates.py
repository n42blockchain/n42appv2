"""Verify signed website APKs and keep the website installer out of Play bundles."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import zipfile

PERMISSIONS = ('android.permission.REQUEST_INSTALL_PACKAGES',
               'android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION')


def verify_play(bundle):
    with zipfile.ZipFile(bundle) as archive:
        manifest = archive.read('base/manifest/AndroidManifest.xml')
        if any(name.encode() in manifest for name in PERMISSIONS):
            raise ValueError('Unexpected installation permission in Play bundle')
        for name in archive.namelist():
            if name.endswith('.dex'):
                data = archive.read(name)
                if any(marker in data for marker in (b'n42-website-updates',
                           b'https://api.n42.world/updates/android/', b'Lai/n42/www/UpdateWorker;')):
                    raise ValueError('Unexpected website installer in Play bundle')


def tool(name):
    if shutil.which(name):
        return name
    sdk = os.getenv('ANDROID_HOME') or os.getenv('ANDROID_SDK_ROOT')
    if not sdk:
        local = Path('android/local.properties').read_text()
        sdk = re.search(r'^sdk.dir=(.+)$', local, re.M).group(1)
    versions = [p for p in (Path(sdk) / 'build-tools').iterdir()
                if re.fullmatch(r'\d+\.\d+\.\d+', p.name) and (p / name).is_file()]
    return max(versions, key=lambda p: tuple(map(int, p.name.split('.')))) / name


def release_code(badging):
    match = re.search(r"^package: name='ai\.n42\.www' versionCode='(\d+)'", badging, re.M)
    if not match or 'application-debuggable' in badging or not all(
            f"name='{name}'" in badging for name in PERMISSIONS):
        raise ValueError('Expected a non-debug N42 website APK with installer permissions')
    code = int(match.group(1))
    if not 1 <= code <= 2100000000:
        raise ValueError('Invalid Android version code')
    return code


def stage(apk, directory):
    subprocess.run([tool('apksigner'), 'verify', apk], check=True)
    code = release_code(subprocess.check_output([tool('aapt2'), 'dump', 'badging', apk], text=True))
    if not 0 < apk.stat().st_size <= 1610612736:
        raise ValueError('APK outside updater size limits')
    directory.mkdir(exist_ok=True, parents=True)
    target = directory / f'n42-{code}.apk'
    tmp = directory / 'upload.tmp'
    shutil.copyfile(apk, tmp)
    digest = hashlib.sha256()
    with tmp.open('rb') as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b''):
            digest.update(chunk)
    metadata = dict(code=code, size=tmp.stat().st_size, sha256=digest.hexdigest())
    tmp.replace(target)
    tmp.write_text(json.dumps(metadata) + '\n')
    tmp.replace(directory / 'latest.json')
    print(target, metadata)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('artifact', type=Path)
    args = parser.parse_args()
    if args.artifact.suffix == '.aab':
        verify_play(args.artifact)
    else:
        stage(args.artifact, Path('build/website/updates/android'))
