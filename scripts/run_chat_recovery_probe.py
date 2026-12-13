"""Restart the debug probe on a dedicated, already booted simulator."""
import argparse
import json
import shutil
from pathlib import Path
import subprocess
import time

APP = 'ai.n42.www'


def command(*args, check=True):
    return subprocess.run(args, capture_output=True, text=True, timeout=120,
                          check=check).stdout.strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('platform', choices=['ios', 'android'])
    parser.add_argument('device', help='Simulator UDID or emulator serial')
    parser.add_argument('--cycles', type=int, default=25)
    parser.add_argument('--loopback-invite', type=Path,
                        help='Disposable local registration token file for CHAT_LOOPBACK_QA')
    args = parser.parse_args()
    if args.cycles < 1:
        parser.error('At least one restart is required')
    if args.platform == 'ios':
        base = ['xcrun', 'simctl']
        container = command(*base, 'get_app_container', args.device, APP, 'data')
        path = Path(container) / 'Documents/chat-qa.json'

        def prepare():
            path.with_suffix('.launch').unlink(missing_ok=True)
            shutil.copyfile(args.loopback_invite, path.with_suffix('.invite'))

        def cleanup():
            path.with_suffix('.invite').unlink(missing_ok=True)

        def read():
            return path.read_text() if path.exists() else ''

        def launch():
            command(*base, 'launch', '--terminate-running-process', args.device, APP)
    else:
        if not args.device.startswith('emulator-'):
            parser.error('Only Android emulators are supported')
        base = ['adb', '-s', args.device, 'shell']

        def prepare():
            command(*base, 'run-as', APP, 'mkdir', '-p', 'app_flutter')
            command(*base, 'run-as', APP, 'rm', '-f', 'app_flutter/chat-qa.launch')
            with args.loopback_invite.open('rb') as token:
                subprocess.run([*base, '-T', 'run-as', APP, 'sh', '-c',
                                "'cat > app_flutter/chat-qa.invite'"],
                               stdin=token, check=True, timeout=15)

        def cleanup():
            command(*base, 'run-as', APP, 'rm', '-f', 'app_flutter/chat-qa.invite')

        def read():
            return command(*base, 'run-as', APP, 'cat', 'app_flutter/chat-qa.json',
                           check=False)

        def launch():
            command(*base, 'am', 'force-stop', APP)
            command(*base, 'am', 'start', '-n', APP + '/.MainActivity')

    try:
        if args.loopback_invite:
            prepare()
        run_cycles(args, read, launch)
    finally:
        if args.loopback_invite:
            cleanup()


def run_cycles(args, read, launch):
    initial = read()
    prior = json.loads(initial or '{"cycle": 0}')['cycle']
    for index in range(args.cycles + 1):
        start = time.monotonic()
        launch()
        while time.monotonic() - start < 90:
            time.sleep(0.5)
            raw = read()
            if not raw or (index == 0 and raw == initial):
                continue
            data = json.loads(raw)
            if data.get('passed') is not True:
                raise RuntimeError(data)
            if data['cycle'] == prior:
                continue
            if data['cycle'] != prior + 1:
                raise RuntimeError('Unexpected cycle number')
            if args.loopback_invite:
                if data.get('loopback') is not True or data.get('replay') is not (index > 0):
                    raise RuntimeError('Missing live or cross-process replay evidence')
                if data.get('membership') is not True:
                    raise RuntimeError('Missing joined history verification')
            timings = data.get('decodeUs', {})
            if data.get('privacy') is not True or any(
                type(timings.get(key)) is not int or timings[key] < minimum
                for key, minimum in [('avif', -1), ('webp', 0), ('jpg', 0)]
            ):
                raise RuntimeError('Missing privacy or codec evidence')
            prior += 1
            print(args.platform, 'seed' if not index else 'restart', index,
                  'pass', round(time.monotonic() - start, 2), json.dumps(timings), flush=True)
            break
        else:
            raise TimeoutError('No fresh probe result')


if __name__ == '__main__':
    main()
