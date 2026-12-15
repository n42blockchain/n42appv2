// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

// T: token loading status / retry — regression for "Select does nothing".

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'bridge_provider_approval_test.dart' show FakeBridgeApiClient;

class _TokenApi extends FakeBridgeApiClient {
  _TokenApi({required this.results});

  final List<MessageModel> results;
  int calls = 0;

  @override
  Future<MessageModel> getTokens({int? chainId}) async {
    final index = calls < results.length ? calls : results.length - 1;
    calls++;
    return results[index];
  }
}

BridgeToken _token(int chainId) => BridgeToken(
  address: '0x0000000000000000000000000000000000000000',
  symbol: 'ETH',
  name: 'Ether',
  decimals: 18,
  chainId: chainId,
  logoUri: '',
);

void main() {
  group('BridgeProvider token loading status', () {
    test('defaults to idle for an unloaded chain', () {
      final provider = BridgeProvider(lifiApi: _TokenApi(results: []));
      addTearDown(provider.dispose);

      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.idle);
      expect(provider.tokenLoadError(1), isNull);
    });

    test('successful load marks status loaded and caches tokens', () async {
      final api = _TokenApi(
        results: [
          MessageModel()..data = [_token(1)],
        ],
      );
      final provider = BridgeProvider(lifiApi: api);
      addTearDown(provider.dispose);

      await provider.loadTokensForChain(1);

      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.loaded);
      expect(provider.tokenLoadError(1), isNull);
      expect(provider.getTokensForChain(1), hasLength(1));
      expect(api.calls, 1);
    });

    test('cached chain is not re-fetched unless force is used', () async {
      final api = _TokenApi(
        results: [
          MessageModel()..data = [_token(1)],
        ],
      );
      final provider = BridgeProvider(lifiApi: api);
      addTearDown(provider.dispose);

      await provider.loadTokensForChain(1);
      await provider.loadTokensForChain(1);
      expect(api.calls, 1);

      await provider.reloadTokens(1);
      expect(api.calls, 2);
    });

    test('failed load is visible as error status, not swallowed', () async {
      final api = _TokenApi(results: [MessageModel.error()..data = 'timeout']);
      final provider = BridgeProvider(lifiApi: api);
      addTearDown(provider.dispose);

      await provider.loadTokensForChain(1);

      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.error);
      expect(provider.tokenLoadError(1), 'timeout');
      expect(provider.getTokensForChain(1), isEmpty);
      // Global state recovers so other controls remain usable.
      expect(provider.state, BridgeState.idle);
    });

    test('reload after failure recovers to loaded', () async {
      final api = _TokenApi(
        results: [
          MessageModel.error()..data = 'timeout',
          MessageModel()..data = [_token(1)],
        ],
      );
      final provider = BridgeProvider(lifiApi: api);
      addTearDown(provider.dispose);

      await provider.loadTokensForChain(1);
      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.error);

      await provider.reloadTokens(1);

      expect(api.calls, 2);
      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.loaded);
      expect(provider.tokenLoadError(1), isNull);
      expect(provider.getTokensForChain(1), hasLength(1));
    });

    test('concurrent loads for a chain reuse the in-flight request', () async {
      final api = _TokenApi(
        results: [
          MessageModel()..data = [_token(1)],
        ],
      );
      final provider = BridgeProvider(lifiApi: api);
      addTearDown(provider.dispose);

      await Future.wait([
        provider.loadTokensForChain(1),
        provider.loadTokensForChain(1),
      ]);

      expect(api.calls, 1);
      expect(provider.tokenLoadStatus(1), BridgeTokenLoadStatus.loaded);
    });
  });
}
