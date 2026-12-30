"""Check public wallet contracts without accounts, transactions or chat content."""
import http.client
import json
from urllib.parse import urlsplit

URLS = {
    'ai': 'https://m.si46.world/n42/ai/v1/chat/completions',
    'rtc': 'https://m.si46.world/.well-known/matrix/client',
    'loyalty': 'https://api.n42.world/loyalty/v1/tasks?wallet=0x' + '0' * 40,
    'swap': 'https://api.n42.world/swap/v1/dex/tokens?chain=ETH',
}


def fetch(name):
    url = urlsplit(URLS[name])
    conn = http.client.HTTPSConnection(url.hostname, timeout=12)
    try:
        path = url.path + ('?' + url.query if url.query else '')
        if name == 'ai':
            conn.request('POST', path, b'{}', {'Content-Type': 'application/json'})
        else:
            conn.request('GET', path)
        response = conn.getresponse()
        try:
            return response.status, json.loads(response.read(4 * 1024 * 1024))
        except (ValueError, UnicodeError):
            return response.status, None
    finally:
        conn.close()


def matches(name, status, payload):
    if not isinstance(payload, dict):
        return False
    if name == 'ai':
        return status == 401 and payload.get('error') == {'message': 'Authentication required'}
    if name == 'loyalty':
        return status == 401 and payload.get('code') == 1 and payload.get('message') == 'unauthorized'
    if name == 'rtc':
        foci = payload.get('org.matrix.msc4143.rtc_foci')
        return status == 200 and isinstance(foci, list) and any(
            isinstance(item, dict) and item.get('type') == 'livekit'
            and item.get('livekit_service_url') == 'https://m.si46.world/livekit/jwt'
            for item in foci
        )
    tokens = payload.get('data')
    return (name == 'swap' and status == 200 and payload.get('code') == 200
            and isinstance(tokens, list) and any(
                isinstance(t, dict) and t.get('chain') == 'ETH'
                and t.get('symbol') and t.get('address') for t in tokens
            ))


def main():
    failed = False
    for name in URLS:
        try:
            status, payload = fetch(name)
            ok = matches(name, status, payload)
        except (OSError, http.client.HTTPException) as exc:
            status, ok = type(exc).__name__, False
        print(name, status, 'PASS' if ok else 'FAIL')
        failed |= not ok
    return int(failed)


if __name__ == '__main__':
    raise SystemExit(main())
