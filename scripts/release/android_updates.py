"""Verify signed website APKs and keep the website installer out of Play bundles."""
import argparse
import gzip
import hashlib
import mmap
import struct
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import zipfile

PERMISSIONS = ('android.permission.REQUEST_INSTALL_PACKAGES',
               'android.permission.UPDATE_PACKAGES_WITHOUT_USER_ACTION')


def verify_arm64(apk):
    with zipfile.ZipFile(apk) as archive:
        libs = {name for name in archive.namelist() if name.startswith('lib/') and name.endswith('.so')}
    expected = {'lib/arm64-v8a/' + name for name in (
        'libapp.so', 'libflutter.so', 'libTrustWalletCore.so', 'libgojni.so',
        'libsqlcipher.so', 'libn42_mls.so', 'libn42_pq.so', 'libvodozemac_bindings_dart.so',
    )}
    if not expected <= libs or any(not name.startswith('lib/arm64-v8a/') for name in libs):
        raise ValueError('Expected only arm64-v8a libraries with the required wallet and Chat runtimes')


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


def make_delta(previous, apk, patch):
    def start(data, entry):
        name, extra = struct.unpack_from('<HH', data, entry.header_offset + 26)
        return entry.header_offset + 30 + name + extra

    with (previous.open('rb') as old, apk.open('rb') as new,
          mmap.mmap(old.fileno(), 0, access=mmap.ACCESS_READ) as src,
          mmap.mmap(new.fileno(), 0, access=mmap.ACCESS_READ) as dst,
          zipfile.ZipFile(old) as base, zipfile.ZipFile(new) as target,
          gzip.open(patch, 'wb', compresslevel=4) as out):
        out.write(b'N42D1')
        cursor = 0

        def literal(end):
            if end > cursor:
                out.write(struct.pack('>ii', -1, end - cursor))
                for i in range(cursor, end, 1024 * 1024):
                    out.write(dst[i:min(end, i + 1024 * 1024)])

        copies = 0
        for entry in sorted(target.infolist(), key=lambda e: e.header_offset):
            prior = base.NameToInfo.get(entry.filename)
            length = entry.compress_size
            if not prior or length < 4096 or prior.compress_size != length or prior.CRC != entry.CRC:
                continue
            a, b = start(src, prior), start(dst, entry)
            if b < cursor or memoryview(src)[a:a+length] != memoryview(dst)[b:b+length]:
                continue
            literal(b)
            out.write(struct.pack('>ii', a, length))
            cursor = b + length
            copies += 1
            if copies == 8191:
                break
        literal(len(dst))


def digest(path):
    value = hashlib.sha256()
    with path.open('rb') as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b''):
            value.update(chunk)
    return value.hexdigest()


def certificates(apk):
    output = subprocess.check_output([tool('apksigner'), 'verify', '--print-certs', apk], text=True)
    keys = re.findall(r'^(?:V[0-9.]+ Signer:|Signer #\d+) certificate SHA-256 digest: ([0-9a-f]{64})$', output, re.M)
    if not keys:
        raise ValueError('Missing signer')
    return sorted(keys)


def stage(apk, directory):
    keys = certificates(apk)
    code = release_code(subprocess.check_output([tool('aapt2'), 'dump', 'badging', apk], text=True))
    rollout = int(os.getenv('N42_UPDATE_ROLLOUT', '100'))
    minimum = int(os.getenv('N42_UPDATE_MIN_CODE', '0'))
    if not 0 <= rollout <= 100 or not 0 <= minimum <= code:
        raise ValueError('Invalid rollout or minimum build')
    if not 0 < apk.stat().st_size <= 1610612736:
        raise ValueError('APK outside updater size limits')
    directory.mkdir(exist_ok=True, parents=True)
    target = directory / f'n42-{code}.apk'
    tmp = directory / 'upload.tmp'
    shutil.copyfile(apk, tmp)
    metadata = dict(code=code, size=tmp.stat().st_size, sha256=digest(tmp),
                    rollout=rollout, minCode=minimum)
    if os.getenv('N42_PREVIOUS_APK'):
        previous = Path(os.environ['N42_PREVIOUS_APK'])
        old = release_code(subprocess.check_output([tool('aapt2'), 'dump', 'badging', previous], text=True))
        if old >= code or keys != certificates(previous):
            raise ValueError('Expected an older release with the same signer')
        patch = directory / 'delta.tmp'
        make_delta(previous, tmp, patch)
        if patch.stat().st_size < tmp.stat().st_size:
            metadata['delta'] = dict(fromCode=old, size=patch.stat().st_size, sha256=digest(patch))
            patch.replace(directory / f'n42-{old}-{code}.delta')
        else:
            patch.unlink()
    tmp.replace(target)
    tmp.write_text(json.dumps(metadata) + '\n')
    tmp.replace(directory / 'latest.json')
    print(target, metadata)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('artifact', type=Path)
    parser.add_argument('--arm64-candidate', action='store_true')
    args = parser.parse_args()
    if args.arm64_candidate:
        verify_arm64(args.artifact)
        if os.getenv('N42_PREVIOUS_APK'):
            parser.error('Candidate builds require a full APK without a delta base')
        stage(args.artifact, Path('build/website/candidates/arm64-v8a'))
    elif args.artifact.suffix == '.aab':
        verify_play(args.artifact)
    else:
        stage(args.artifact, Path('build/website/updates/android'))
