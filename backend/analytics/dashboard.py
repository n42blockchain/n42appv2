"""Private Compose entrypoint. Only the dashboard mounts the access token."""
import os
import secrets
import threading
import time
from pathlib import Path

from scripts.wallet_service_check import snapshot
from .server import Store, make_server


def start_checks():
    latest = None

    def update():
        nonlocal latest
        while True:
            latest = snapshot()
            time.sleep(300)

    threading.Thread(target=update, daemon=True).start()
    return lambda: latest


if __name__ == '__main__':
    os.umask(0o077)
    admin = Path('/run/secrets/admin').read_text(encoding='ascii').strip()
    viewer = (Path('/run/secrets/viewer').read_text(encoding='ascii').strip()
              if os.environ.get('N42_VIEWER') == '1' else secrets.token_urlsafe(32))
    operators = Path('/run/operators/users.json') if os.environ.get('N42_OPERATORS') == '1' else None
    services = start_checks() if os.environ.get('N42_SERVICE_CHECKS') == '1' else None
    with make_server(Store(os.environ['N42_COLLECTOR_DB']), 8742, admin,
                     viewer, operators=operators, services=services, collector_db=True, bind='0.0.0.0') as server:
        server.serve_forever()
