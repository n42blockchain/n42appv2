"""Exercise an isolated, disposable Compose project without touching live reports."""
import json
import os
import secrets
import subprocess
import tempfile
from datetime import datetime, timezone
from http.client import HTTPConnection
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main():
    with tempfile.TemporaryDirectory() as folder:
        tmp = Path(folder)
        token = secrets.token_urlsafe(40)
        (tmp / 'admin').write_text(token, encoding='ascii')
        override = tmp / 'test.yaml'
        override.write_text('''services:
  collector:
    ports: !override ["127.0.0.1::8743"]
  dashboard:
    ports: !override ["127.0.0.1::8742"]
''', encoding='ascii')
        project = 'wallet-check-' + secrets.token_hex(6)

        def compose(*args):
            return subprocess.check_output(
                ['docker', 'compose', '-p', project, '-f', str(ROOT / 'compose.yaml'),
                 '-f', str(override), *args], text=True,
                env={**os.environ, 'N42_CONFIG': folder},
            ).strip()

        def request(path, body=None, status=200, admin=True):
            port = 8742 if admin else 8743
            headers = {'Host': f'127.0.0.1:{port}', 'Content-Type': 'application/json'}
            if admin:
                headers['Authorization'] = 'Bearer ' + token
            # Docker may reallocate the published port on restart.
            service = 'dashboard' if admin else 'collector'
            published = compose('port', service, str(port)).rsplit(':', 1)[1]
            conn = HTTPConnection('127.0.0.1', int(published), timeout=5)
            try:
                conn.request('GET' if body is None else 'POST', path,
                             None if body is None else json.dumps(body), headers)
                response = conn.getresponse()
                if response.status != status:
                    raise RuntimeError(f'{path} expected {status}, got {response.status}')
                return json.loads(response.read() or 'null')
            finally:
                conn.close()

        try:
            compose('up', '-d', '--no-build', '--wait', '--wait-timeout', '60')
            route = '/v1/analytics/reports'
            day = datetime.now(timezone.utc).date().isoformat()
            report = dict(schema=1, id='a'*32, scope='wallet', day=day,
                          rows=[['tx_submit', 'pending', 'lt1s', 3]])
            request('/api/dashboard', status=404, admin=False)
            request('/api/import', report, 403)
            request(route, report, 204, admin=False)
            compose('restart', 'collector')
            compose('up', '-d', '--no-build', '--wait', '--wait-timeout', '60')
            request(route, report, 204, admin=False)
            view = request('/api/dashboard')
            if not view['collector'] or view['rows'] != [[day, *report['rows'][0]]]:
                raise RuntimeError('Shared database, restart or replay check failed')
            request('/api/collection', {'enabled': False})
            request(route, report, 503, admin=False)
            print('Dashboard isolation, collector restart, deduplication and pause passed')
        finally:
            compose('down', '-v')


if __name__ == '__main__':
    main()
