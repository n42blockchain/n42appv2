"""Check public wallet contracts without accounts, transactions or chat content."""
import http.client
import json
import time
from urllib.parse import urlsplit

URLS = {
    'ai': 'https://m.si46.world/n42/ai/v1/chat/completions',
    'rtc': 'https://m.si46.world/.well-known/matrix/client',
    'loyalty': 'https://api.n42.world/loyalty/v1/tasks?wallet=0x' + '0' * 40,
    'swap': 'https://api.n42.world/swap/v1/dex/tokens?chain=ETH',
    'rtc_auth': 'https://m.si46.world/livekit/jwt/sfu/get',
    'social': 'https://n42.world/v1/auth/n42/capabilities',
    'swap_auth': 'https://api.n42.world/swap/v2/dex/history',
    'community': 'https://m.si46.world/n42/community/api/points/config',
}


def fetch(name):
    url = urlsplit(URLS[name])
    conn = http.client.HTTPSConnection(url.hostname, timeout=12)
    try:
        path = url.path + ('?' + url.query if url.query else '')
        if name in ('ai', 'rtc_auth'):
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
    if name == 'community':
        return status == 401 and payload == {}
    if name == 'ai':
        return status == 401 and payload.get('error') == {'message': 'Authentication required'}
    if name == 'loyalty':
        return status == 401 and payload.get('code') == 1 and payload.get('message') == 'unauthorized'
    if name == 'rtc_auth':
        return status == 400 and payload.get('errcode') == 'M_BAD_JSON'
    if name == 'swap_auth':
        return status == 401 and payload.get('code') == 400 and payload.get('err') == 'unauthorized'
    if name == 'social':
        native = payload.get('native_oidc_providers')
        web = payload.get('web_providers')
        return (status == 200 and payload.get('web_oauth') is True
                and isinstance(native, list) and isinstance(web, list)
                and all(p in native for p in ('apple', 'facebook'))
                and all(p in web for p in ('google', 'apple', 'facebook')))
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


def snapshot():
    checks = {}
    for name in URLS:
        try:
            status, payload = fetch(name)
            ok = matches(name, status, payload)
        except (OSError, http.client.HTTPException, RecursionError) as exc:
            status, ok = type(exc).__name__, False
        checks[name] = {'status': status, 'ok': ok}
    return {'checked': int(time.time()), 'checks': checks}


def main():
    checks = snapshot()['checks']
    for name, result in checks.items():
        print(name, result['status'], 'PASS' if result['ok'] else 'FAIL')
    return int(not all(result['ok'] for result in checks.values()))


if __name__ == '__main__':
    raise SystemExit(main())
