"""Restart the debug probe on a dedicated, already booted simulator."""
import argparse
import json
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
    args = parser.parse_args()
    if args.cycles < 1:
        parser.error('At least one restart is required')
    if args.platform == 'ios':
        base = ['xcrun', 'simctl']
        container = command(*base, 'get_app_container', args.device, APP, 'data')
        path = Path(container) / 'Documents/chat-qa.json'

        def read():
            return path.read_text() if path.exists() else ''

        def launch():
            command(*base, 'launch', '--terminate-running-process', args.device, APP)
    else:
        if not args.device.startswith('emulator-'):
            parser.error('Only Android emulators are supported')
        base = ['adb', '-s', args.device, 'shell']

        def read():
            return command(*base, 'run-as', APP, 'cat', 'app_flutter/chat-qa.json',
                           check=False)

        def launch():
            command(*base, 'am', 'force-stop', APP)
            command(*base, 'am', 'start', '-n', APP + '/.MainActivity')

    prior = json.loads(read() or '{"cycle": 0}')['cycle']
    for index in range(args.cycles + 1):
        start = time.monotonic()
        launch()
        while time.monotonic() - start < 90:
            time.sleep(0.5)
            raw = read()
            if not raw:
                continue
            data = json.loads(raw)
            if data.get('passed') is not True:
                raise RuntimeError(data)
            if data['cycle'] == prior:
                continue
            if data['cycle'] != prior + 1:
                raise RuntimeError('Unexpected cycle number')
            prior += 1
            print(args.platform, 'seed' if not index else 'restart', index,
                  'pass', round(time.monotonic() - start, 2), flush=True)
            break
        else:
            raise TimeoutError('No fresh probe result')


if __name__ == '__main__':
    main()
