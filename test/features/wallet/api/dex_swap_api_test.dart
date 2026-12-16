import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';

void main() {
  group('DexSwapApi.extractHistoryList', () {
    test('returns the list on a normal success payload', () {
      final list = [
        {'order_id': 'o-1'},
      ];
      final result = DexSwapApi.extractHistoryList({
        'code': 200,
        'data': {'list': list, 'total': 1},
        'err': '',
      });
      expect(result, same(list));
    });

    test('accepts a string success code', () {
      final result = DexSwapApi.extractHistoryList({
        'code': '200',
        'data': {
          'list': [
            {'order_id': 'o-2'},
          ],
        },
      });
      expect(result, hasLength(1));
    });

    test('returns empty on business failure even when data is a list', () {
      // HTTP 200 with code=400 is a business failure, not a network error.
      final result = DexSwapApi.extractHistoryList({
        'code': 400,
        'data': [],
        'err': "Field validation for 'UUID' failed",
      });
      expect(result, isEmpty);
    });

    test('returns empty for null list, null data or non-map payloads', () {
      expect(
        DexSwapApi.extractHistoryList({
          'code': 200,
          'data': {'list': null},
        }),
        isEmpty,
      );
      expect(
        DexSwapApi.extractHistoryList({'code': 200, 'data': null}),
        isEmpty,
      );
      expect(DexSwapApi.extractHistoryList(null), isEmpty);
      expect(DexSwapApi.extractHistoryList([]), isEmpty);
      expect(DexSwapApi.extractHistoryList('garbage'), isEmpty);
    });
  });
}
