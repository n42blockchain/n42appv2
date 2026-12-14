"""Summarize anonymous, matched USD-cost observations offline. No header."""
import csv
import json
import re
import sys


def _p95(values):
    return sorted(values)[(95 * len(values) - 1) // 100] if values else None


def summarize(rows):
    groups = {'control': {}, 'pilot': {}}
    for user, arm, cycle, state, cost, seconds, recovery, voluntary in rows:
        key = (user, cycle)
        if (user == 'p00' or not re.fullmatch(r'p[0-9]{2}', user) or arm not in groups
                or cycle not in ('1', '2') or key in groups[arm]
                or voluntary not in ('0', '1')
                or (voluntary == '1' and (cycle != '2' or state != 'settled'))):
            raise ValueError('Invalid or duplicate observation')
        required = {'settled': (True, True, False), 'refunded': (True, False, True),
                    'pending': (False, False, False)}
        fields = (cost, seconds, recovery)
        if (tuple(map(bool, fields)) != required.get(state)
                or any(x and not re.fullmatch(r'[0-9]{1,12}', x) for x in fields)):
            raise ValueError('Invalid outcome or units')
        groups[arm][key] = (state, int(cost or 0), int(seconds or 0),
                             int(recovery or 0), voluntary == '1')

    result = {}
    for arm, records in groups.items():
        paid = {key for key, row in records.items() if row[0] == 'settled'}
        refunds = [row[3] for row in records.values() if row[0] == 'refunded']
        result[arm] = dict(
            attempts=len(records), settled=len(paid),
            funded_users=len({user for user, _ in paid}),
            voluntary_repeat_users=sum(records[user, cycle][4] and (user, '1') in paid
                                       for user, cycle in paid if cycle == '2'),
            total_cost_cents=sum(row[1] for row in records.values()),
            pending=len(records) - len(paid) - len(refunds), refunded=len(refunds),
            settlement_p95_seconds=_p95([records[key][2] for key in paid]),
            recovery_p95_seconds=_p95(refunds))
    return result


if __name__ == '__main__':
    print(json.dumps(summarize(csv.reader(sys.stdin)), indent=2))
