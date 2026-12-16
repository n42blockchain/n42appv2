import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/swap_ast_api.dart';

void main() {
  group('SwapAstApi.extractOrderList', () {
    test('returns the list on a normal success payload', () {
      final list = [
        {'id': 1},
      ];
      final result = SwapAstApi.extractOrderList({
        'code': 200,
        'data': {'list': list, 'total': 1},
        'err': '',
      });
      expect(result, same(list));
    });

    test('accepts a string success code', () {
      final result = SwapAstApi.extractOrderList({
        'code': '200',
        'data': {
          'list': [
            {'id': 2},
          ],
        },
      });
      expect(result, hasLength(1));
    });

    test('returns empty on the backend code=400 / data=[] response', () {
      // HTTP 200 but business failure when uuid is empty — the exact shape
      // that used to throw on data['data']['list'] and show a false error.
      final result = SwapAstApi.extractOrderList({
        'code': 400,
        'data': [],
        'err': "Field validation for 'UUID' failed",
      });
      expect(result, isEmpty);
    });

    test('returns empty when list is null for a valid uuid', () {
      final result = SwapAstApi.extractOrderList({
        'code': 200,
        'data': {'list': null, 'total': 0},
      });
      expect(result, isEmpty);
    });

    test('returns empty when data is null', () {
      expect(SwapAstApi.extractOrderList({'code': 200, 'data': null}), isEmpty);
    });

    test('returns empty for non-map or null responses', () {
      expect(SwapAstApi.extractOrderList(null), isEmpty);
      expect(SwapAstApi.extractOrderList([]), isEmpty);
      expect(SwapAstApi.extractOrderList('garbage'), isEmpty);
    });
  });
}
