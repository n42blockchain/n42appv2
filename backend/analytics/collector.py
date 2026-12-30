"""Write-only WSGI entrypoint. Never mount the admin application here."""
import json
import os
import sqlite3
from http import HTTPStatus

from .server import Store, unique_object


def collector(store):
    def application(env, start):
        def reply(code):
            start(f'{code} {HTTPStatus(code).phrase}', [('Cache-Control', 'no-store')])
            return []

        if env['PATH_INFO'] != '/v1/analytics/reports':
            return reply(404)
        if env['REQUEST_METHOD'] != 'POST':
            return reply(405)
        if env.get('QUERY_STRING') or env.get('HTTP_CONTENT_ENCODING'):
            return reply(400)
        if env.get('CONTENT_TYPE', '').split(';')[0] != 'application/json':
            return reply(415)
        try:
            size = int(env.get('CONTENT_LENGTH') or 0)
            if not 0 < size <= 262144:
                return reply(413)
            raw = env['wsgi.input'].read(size)
            if len(raw) != size:
                return reply(400)
            store.ingest(json.loads(raw.decode(), object_pairs_hook=unique_object))
        except (ValueError, RecursionError):
            return reply(400)
        except (OSError, sqlite3.Error):
            return reply(503)
        return reply(204)

    return application


def create_app():
    os.umask(0o077)
    return collector(Store(os.environ['N42_COLLECTOR_DB']))
