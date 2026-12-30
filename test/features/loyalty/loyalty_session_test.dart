import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_wallet/features/loyalty/services/loyalty_service.dart';

void main() {
  final address = '0x${'A' * 40}';
  final nonce = 'a' * 64;
  final token = 'b' * 64;
  test('offchain session signs a fixed message and never sends host credentials', () async {
    final calls = <String>[];
    final service = LoyaltyService(
      offchain: true,
      client: MockClient((request) async {
        calls.add(request.url.path);
        expect(request.followRedirects, isFalse);
        expect(request.headers['UUID'], isNull);
        expect(request.headers['Token'], isNull);
        final data = switch (request.url.pathSegments.last) {
          'challenge' => {'nonce': nonce},
          'verify' => {'ledger': 'offchain', 'token': token},
          'check-in' => {'points_earned': 10, 'ledger': 'offchain'},
          'logout' => {},
          _ => throw StateError('unexpected request'),
        };
        if (calls.length > 2) {
          expect(request.headers['Authorization'], 'Bearer $token');
        }
        return http.Response(jsonEncode({'code': 200, 'data': data}), 200);
      }),
    );
    await expectLater(
      service.checkIn(address),
      throwsA(isA<LoyaltyServiceException>()),
    );
    expect(calls, isEmpty);
    await service.signIn(address, (message) async {
      expect(
        message,
        'N42 Wallet | api.n42.world\nSign in to off-chain points only. No transaction or asset approval.\nWallet: ${address.toLowerCase()}\nNonce: $nonce',
      );
      return '0x${'1' * 130}';
    });
    expect(service.signedIn, true);
    await expectLater(
      service.checkIn('0x${'2' * 40}'),
      throwsA(isA<LoyaltyServiceException>()),
    );
    expect((await service.checkIn(address)).transactionHash, isNull);
    await service.logout();
    expect(service.signedIn, false);
    expect(calls.length, 4);
    service.dispose();
  });

  test('unexpected challenge content is never signed', () async {
    final service = LoyaltyService(
      offchain: true,
      client: MockClient(
        (_) async =>
            http.Response('{"data":{"nonce":"sign something else"}}', 200),
      ),
    );
    await expectLater(
      service.signIn(address, (_) async => fail('must not sign')),
      throwsA(isA<LoyaltyServiceException>()),
    );
    expect(service.signedIn, false);
    service.dispose();
  });
}
