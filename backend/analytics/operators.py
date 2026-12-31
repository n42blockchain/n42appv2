"""Host-only operator enrollment. Accept a token digest, never a bearer token."""
import argparse
import fcntl
import json
import os
import sys
import tempfile
from pathlib import Path

from .server import read_operators


def update(path, name, role, digest=None):
    with (path.parent / '.lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        current = read_operators(path)
        users = {k: v for k, v in current.items() if v[0] != name}
        if role == 'revoke':
            if users == current:
                raise ValueError('Unknown operator')
        else:
            if name.startswith('legacy-') or digest in current:
                raise ValueError('Reserved name or existing digest')
            users[digest] = [name, role]
        if not any(v[1] == 'admin' for v in users.values()):
            raise ValueError('Cannot remove the last administrator')
        with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as tmp:
            staged = Path(tmp.name)
            try:
                tmp.write(json.dumps(users).encode('ascii'))
                tmp.flush()
                read_operators(staged)
                os.fchown(tmp.fileno(), -1, path.stat().st_gid)
                os.fchmod(tmp.fileno(), 0o640)
                os.fsync(tmp.fileno())
                staged.replace(path)
            finally:
                staged.unlink(missing_ok=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('name')
    parser.add_argument('role', choices=('admin', 'viewer', 'revoke'))
    args = parser.parse_args()
    update(Path('/etc/n42-wallet/operators/users.json'), args.name, args.role,
           None if args.role == 'revoke' else sys.stdin.readline().strip())
