import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_ens.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';

class _Field extends StatefulWidget {
  const _Field();
  @override
  State<_Field> createState() => _FieldState();
}

class _FieldState extends State<_Field> with EnsResolveMixin {
  final answer = Completer<EnsResolutionResult>();
  @override
  EnsService get ensService => _Resolver(answer);
  @override
  Widget build(BuildContext context) => const SizedBox();
}

class _Resolver extends EnsService {
  _Resolver(this.answer);
  final Completer<EnsResolutionResult> answer;

  @override
  Future<EnsResolutionResult> resolveName(
    String domainName, {
    String? preferredChain,
    bool useCache = true,
  }) => answer.future;
}

void main() {
  const quote = {
    'currency': 'USDC',
    'baseUnits': '8000021',
    'premiumUnits': '2000000',
    'totalUnits': '10000021',
    'years': 1,
    'nameLength': 5,
    'decimals': 6,
  };
  test('shows mainnet micro-USDC without rounding or ETH relabeling', () {
    expect(EnsPrice.fromJson(quote).formattedTotalPrice, '10.000021 USDC');
  });
  test('fails closed on inconsistent quotes', () {
    for (final change in [
      {'totalUnits': '1'},
      {'decimals': 18},
      {'currency': 'BTC'},
      {'baseUnits': '-3'},
    ]) {
      expect(
        () => EnsPrice.fromJson({...quote, ...change}),
        throwsFormatException,
      );
    }
  });
  test('cannot collapse repeated suffixes or exceed DNS size', () {
    final service = EnsRegistrationService();
    expect(service.isValidEnsName('alice.eth.eth'), isFalse);
    expect(service.isValidEnsName('a' * 64), isFalse);
    expect(service.isValidEnsName('alice.eth'), isTrue);
  });
  test(
    'Ethereum domains on N42 never resolve through the N42 namespace',
    () async {
      final calls = <Uri>[];
      final service = EnsService(
        tokenViewApi: TokenViewApi(
          walletRead: (uri) async {
            calls.add(uri);
            return const HttpStatusResult(200, {
              'code': 200,
              'data': '0x0000000000000000000000000000000000000000',
            });
          },
        ),
      );
      final result = await service.resolveName(
        'alice.eth',
        preferredChain: 'N',
      );
      expect(result.success, isFalse);
      expect(calls.single.path, endsWith('/v1/ens/resolve'));
    },
  );
  test('native labels never reach Ethereum metadata endpoints', () async {
    final calls = <Uri>[];
    final service = EnsService(
      tokenViewApi: TokenViewApi(
        walletRead: (uri) async {
          calls.add(uri);
          return const HttpStatusResult(200, {'code': 200, 'data': {}});
        },
      ),
    );
    await service.getAvatar('alice.n42');
    await service.getTextRecords(' Alice.N42 ');
    expect(calls, isEmpty);
  });
  testWidgets('a late ENS response cannot overwrite a cleared destination', (
    tester,
  ) async {
    await tester.pumpWidget(const _Field());
    final state = tester.state<_FieldState>(find.byType(_Field));
    state.onToAddressInputChanged('alice.eth', 'ETH');
    await tester.pump(const Duration(milliseconds: 510));
    state.onToAddressInputChanged('', 'ETH');
    state.answer.complete(
      EnsResolutionResult.success(address: '0x${'1' * 40}'),
    );
    await tester.pump();
    expect(state.ensResult, isNull);
  });
}
