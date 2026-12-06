import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/token/sol_token_api.dart';
import 'package:n42_wallet/features/wallet/api/token/token_api_base.dart';

class _Http extends Mock implements BaseHttp {}

class _Api extends TokenApiBase with SolTokenApiMixin {
  @override
  final httpClient = _Http();

  @override
  String errorMessage(int code) => 'Service error $code';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const channel = MethodChannel('trustdart');
  setUp(() => messenger.setMockMethodCallHandler(channel, (_) async => 'ata'));
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  for (final (label, code, amount, expected) in [
    ('service unavailable', 500, null, null),
    ('missing amount', 200, null, null),
    ('negative amount', 200, '-1', null),
    ('fractional amount', 200, '1.2', null),
    ('confirmed zero', 200, '0', BigInt.zero),
    (
      'exact integer',
      200,
      '9007199254740993',
      BigInt.parse('9007199254740993'),
    ),
  ]) {
    test('indexed token balance: $label', () async {
      final api = _Api();
      when(
        () => api.httpClient.post<dynamic>(
          any(),
          params: any(named: 'params'),
          data: any(named: 'data'),
          header: any(named: 'header'),
        ),
      ).thenAnswer(
        (_) async => {
          'code': code,
          'data': {
            'error': {'code': 0},
            'result': {
              'value': {if (amount != null) 'amount': amount},
            },
          },
        },
      );
      final response = await api.getBalanceSolana('SOL', 'owner', 'mint');
      expect(response.error, expected == null);
      if (expected != null) expect(response.data, expected);
    });
  }
}
