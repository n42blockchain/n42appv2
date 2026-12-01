// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/security/tx_simulation_result.dart';
import 'package:n42_wallet/core/utils/abi_string.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';

/// Balance changes of a transaction's sender, traced with `eth_simulateV1`
/// (`traceTransfers: true`), supported by geth-based public RPCs on Ethereum,
/// OP Stack chains, Arbitrum and BSC. Native transfers appear as pseudo
/// Transfer logs from [nativePseudoToken].
class AssetChangeTracer {
  AssetChangeTracer._();

  static const transferTopic =
      '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';
  static const nativePseudoToken = '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee';

  /// A pending fungible delta or NFT movement before metadata is attached.
  static ({Map<String, BigInt> fungible, List<(String, BigInt, int)> nfts})
  netTransfers(List<dynamic> logs, String owner) {
    final me = owner.toLowerCase().replaceFirst('0x', '').padLeft(64, '0');
    final fungible = <String, BigInt>{};
    final nfts = <(String, BigInt, int)>[];
    for (final log in logs) {
      if (log is! Map) continue;
      final topics = log['topics'];
      if (topics is! List || topics.isEmpty) continue;
      if ('${topics[0]}'.toLowerCase() != transferTopic) continue;
      final address = '${log['address']}'.toLowerCase();
      String word(int i) => '${topics[i]}'.toLowerCase().replaceFirst('0x', '');
      if (topics.length == 3) {
        final data = '${log['data']}'.replaceFirst('0x', '');
        if (data.isEmpty) continue;
        final value = BigInt.parse(data.substring(0, 64), radix: 16);
        final from = word(1) == me;
        final to = word(2) == me;
        if (from == to) continue; // unrelated, or a self-transfer
        fungible[address] =
            (fungible[address] ?? BigInt.zero) + (to ? value : -value);
      } else if (topics.length == 4) {
        final tokenId = BigInt.parse(word(3), radix: 16);
        if (word(1) == me && word(2) != me) nfts.add((address, tokenId, -1));
        if (word(2) == me && word(1) != me) nfts.add((address, tokenId, 1));
      }
    }
    fungible.removeWhere((_, v) => v == BigInt.zero);
    return (fungible: fungible, nfts: nfts);
  }

  /// Simulates [call] (from/to/value/data) and returns the sender's asset
  /// changes, or an empty list when the RPC cannot trace it.
  static Future<List<AssetChange>> trace({
    required Map<String, dynamic> call,
    required String coinType,
    required bool isTest,
    required String nativeSymbol,
    String? rpc,
  }) async {
    final api = EthAPI.init(null, rpc, null);
    final res = await api.baseRPCEth(
      'eth_simulateV1',
      [
        {
          'blockStateCalls': [
            {
              'calls': [call],
            },
          ],
          'traceTransfers': true,
          'validation': false,
        },
        'latest',
      ],
      coinType: coinType,
      isTest: isTest,
      enableRetry: false,
    );
    final blocks = res.valueOrNull;
    if (blocks is! List || blocks.isEmpty) return const [];
    final calls = (blocks.first as Map?)?['calls'];
    if (calls is! List || calls.isEmpty) return const [];
    final first = calls.first as Map;
    if (first['status'] != '0x1') return const [];
    final net = netTransfers(
      first['logs'] as List? ?? const [],
      '${call['from']}',
    );

    Future<(String, int)> meta(String token) async {
      // Independent lookups: NFT contracts usually have a symbol but no
      // decimals().
      var symbol = '${token.substring(0, 6)}…${token.substring(38)}';
      var decimals = 0;
      try {
        final sym = await api.baseRPCEth(
          'eth_call',
          [
            {'to': token, 'data': '0x95d89b41'},
            'latest',
          ],
          coinType: coinType,
          isTest: isTest,
          enableRetry: false,
        );
        final decoded = decodeAbiStringOrBytes32(sym.valueOrNull);
        if (decoded.isNotEmpty) symbol = decoded;
      } catch (_) {}
      try {
        final dec = await api.baseRPCEth(
          'eth_call',
          [
            {'to': token, 'data': '0x313ce567'},
            'latest',
          ],
          coinType: coinType,
          isTest: isTest,
          enableRetry: false,
        );
        final raw = '${dec.valueOrNull}';
        if (raw.startsWith('0x') && raw.length == 66) {
          final d = int.parse(raw.substring(2), radix: 16);
          if (d <= 36) decimals = d;
        }
      } catch (_) {}
      return (symbol, decimals);
    }

    final changes = <AssetChange>[];
    for (final entry in net.fungible.entries) {
      final native = entry.key == nativePseudoToken;
      final (symbol, decimals) = native
          ? (nativeSymbol, 18)
          : await meta(entry.key);
      changes.add(
        AssetChange(
          asset: native ? 'native' : entry.key,
          symbol: symbol,
          decimals: decimals,
          amount: entry.value,
        ),
      );
    }
    for (final (token, id, direction) in net.nfts) {
      final (symbol, _) = await meta(token);
      changes.add(
        AssetChange(
          asset: token,
          symbol: symbol,
          decimals: 0,
          amount: BigInt.from(direction),
          tokenId: id,
        ),
      );
    }
    // Outgoing first: that is what the user is giving up.
    changes.sort((a, b) => a.amount.sign.compareTo(b.amount.sign));
    return changes;
  }
}
