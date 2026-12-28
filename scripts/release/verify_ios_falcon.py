#!/usr/bin/env python3
"""Check actual dyld exports after App Store archive stripping and export."""
import argparse
import plistlib
import subprocess
import tempfile
import zipfile
from pathlib import Path

REQUIRED = {'_n42_pq_keypair', '_n42_pq_sign', '_n42_pq_verify'}


def verify(ipa):
    with zipfile.ZipFile(ipa) as archive, tempfile.TemporaryDirectory() as tmp:
        root = 'Payload/Runner.app/'
        name = plistlib.loads(archive.read(root + 'Info.plist'))['CFBundleExecutable']
        if name != 'Runner' or archive.namelist().count(root + name) != 1:
            raise ValueError('Unexpected Runner executable')
        binary = Path(tmp) / 'Runner'
        binary.write_bytes(archive.read(root + name))
        output = subprocess.check_output(
            ['xcrun', 'dyld_info', '-exports', str(binary)], text=True)
        exports = {parts[1] for line in output.splitlines()
                   if len(parts := line.split()) >= 2 and parts[0].startswith('0x')}
        missing = REQUIRED - exports
        if missing:
            raise ValueError('Missing Falcon exports: ' + ', '.join(sorted(missing)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('ipa', type=Path)
    verify(parser.parse_args().ipa)
    print('Falcon FFI exports verified in the exported IPA')
