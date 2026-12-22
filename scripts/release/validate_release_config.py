#!/usr/bin/env python3
"""Validate release defines without printing their values."""

import argparse
import json
import re
import sys
from pathlib import Path
from urllib.parse import urlparse


PLACEHOLDER_VALUES = {'', 'undefined', 'null', 'changeme', 'replace-me'}
URL_KEYS = {
    'PROXY_BASE_URL',
    'N42_TESTNET_RPC',
    'ETH_RPC_URL',
    'BTC_TESTNET_RPC',
    'BTC_MAINNET_RPC',
    'MINING_WS_URL',
    'MINING_RPC_URL',
    'MINING_EXPLORER_URL',
    'N42_NATIVE_AUTH_URL',
    'N42_MATRIX_HOMESERVER',
}


def parse_dotenv(text):
    values = {}
    duplicates = set()
    for number, raw in enumerate(text.splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        if line.startswith('export '):
            line = line[7:].lstrip()
        if '=' not in line:
            raise ValueError(f'line {number} is not KEY=VALUE')
        key, value = line.split('=', 1)
        key = key.strip()
        if not re.fullmatch(r'[A-Z][A-Z0-9_]*', key):
            raise ValueError(f'line {number} has an invalid key')
        if key in values:
            duplicates.add(key)
        value = value.strip()
        if len(value) >= 2 and value[0] == value[-1] and value[0] in "'\"":
            value = value[1:-1]
        values[key] = value
    if duplicates:
        raise ValueError('duplicate keys: ' + ', '.join(sorted(duplicates)))
    return values


def load_values(path):
    text = Path(path).read_text()
    if Path(path).suffix.lower() == '.json':
        try:
            values = json.loads(text)
        except json.JSONDecodeError as error:
            raise ValueError(f'invalid JSON: {error.msg}') from error
        if not isinstance(values, dict) or any(not isinstance(key, str) or not isinstance(value, (str, int, float, bool)) for key, value in values.items()):
            raise ValueError('JSON configuration must be an object of scalar values')
        return {key: str(value) for key, value in values.items()}
    return parse_dotenv(text)


def validate(values):
    errors = []
    tokenview = values.get('TOKENVIEW_API_KEY', '').strip().lower()
    if tokenview not in PLACEHOLDER_VALUES:
        errors.append('TOKENVIEW_API_KEY is deprecated and must be removed')
    for key, value in values.items():
        normalized = value.strip().lower()
        if normalized in PLACEHOLDER_VALUES and key in URL_KEYS:
            errors.append(f'{key} is empty or a placeholder')
            continue
        if 'undefined' in normalized or 'null' == normalized:
            errors.append(f'{key} contains an unresolved placeholder')
        if key in URL_KEYS and value.strip():
            parsed = urlparse(value.strip())
            expected = 'wss' if key == 'MINING_WS_URL' else 'https'
            if parsed.scheme != expected or not parsed.netloc:
                errors.append(f'{key} must use {expected}:// with a host')
    return errors


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('path', type=Path)
    args = parser.parse_args()
    try:
        values = load_values(args.path)
        errors = validate(values)
    except (OSError, ValueError) as error:
        print(f'Release configuration failed: {error}', file=sys.stderr)
        return 1
    if errors:
        print('Release configuration failed:', file=sys.stderr)
        for error in errors:
            print(f'- {error}', file=sys.stderr)
        return 1
    print(json.dumps({'keys': len(values), 'validated': True}, sort_keys=True))
    return 0


if __name__ == '__main__':
    sys.exit(main())
