"""From the repo root: python3 -B -m backend.analytics.verify"""
import json
import subprocess
import tempfile
from pathlib import Path

from .server import CATALOG, Store


def main():
    with tempfile.TemporaryDirectory() as temp:
        path = Path(temp) / 'synthetic.json'
        subprocess.run([
            'flutter', 'test', '--no-pub', '--reporter', 'expanded',
            f'--dart-define=N42_SYNTHETIC_REPORTS={path}',
            'test/core/analytics/diagnostic_report_test.dart',
        ], check=True)
        reports = json.loads(path.read_text(encoding='utf8'))
        store = Store(Path(temp) / 'test.sqlite3')
        if len(reports) != 60 or not all(store.ingest(r) for r in reports):
            raise RuntimeError('Missing or duplicate synthetic reports')
        if any(store.ingest(r) for r in reports):
            raise RuntimeError('Replay accepted')
        rows = store.dashboard()['rows']
        counts = {event: n for _, event, _, _, n in rows}
        expected = {event: 150 if item['kind'] == 'aggregate' else 30
                    for event, item in CATALOG.items()}
        if counts != expected or len(rows) != len(expected):
            raise RuntimeError('Flutter and dashboard counts differ')
        print(f'{len(reports)} reports, {len(rows)} events, {sum(counts.values())} samples')


if __name__ == '__main__':
    main()
