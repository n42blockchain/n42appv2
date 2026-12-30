"""Private Compose entrypoint. Only the dashboard mounts the access token."""
import os
import secrets
from pathlib import Path

from .server import Store, make_server


if __name__ == '__main__':
    os.umask(0o077)
    admin = Path('/run/secrets/admin').read_text(encoding='ascii').strip()
    with make_server(Store(os.environ['N42_COLLECTOR_DB']), 8742, admin,
                     secrets.token_urlsafe(32), collector_db=True, bind='0.0.0.0') as server:
        server.serve_forever()
