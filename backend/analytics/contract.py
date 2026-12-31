"""Closed event vocabulary shared by the synthetic fixture and local dashboard."""
import csv
from pathlib import Path

CATALOG_PATH = Path(__file__).resolve().parents[2] / 'docs/plans/analytics/events.csv'
with CATALOG_PATH.open(encoding='utf8', newline='') as file:
    CATALOG = {
        item['event']: dict(item, scope='chat' if item['event'].startswith('chat_') else 'wallet')
        for item in csv.DictReader(file)
    }

LATENCY = ('lt250ms', 'lt1s', 'lt3s', 'lt10s', 'lt30s', 'longer')


def outcomes(event):
    item = CATALOG[event]
    if item['kind'] == 'view':
        return ('wallet', 'market')
    if item['scope'] == 'chat':
        results = ('success', 'failed', 'empty', 'timeout', 'unknown')
        return results if item['phase'] == 'P0' else results + ('cancelled',)
    results = ('success', 'failed', 'rejected', 'cancelled', 'unknown', 'pending')
    if event == 'asset_refresh':
        return results + ('empty', 'partial')
    if event == 'market_search' or item['kind'] == 'aggregate':
        return results + ('empty',)
    return results
