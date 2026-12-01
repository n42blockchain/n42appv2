// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';
import 'dart:typed_data';

import 'package:web3dart/web3dart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';

/// How a rollup exposes its L1 data fee.
class L1FeeOracle {
  const L1FeeOracle(this.address, {this.scaleByTokenRatio = false});

  /// Contract implementing `getL1Fee(bytes)`.
  final String address;

  /// Mantle charges in MNT: `getL1Fee` returns an ETH-denominated amount that
  /// must be multiplied by the same contract's `tokenRatio()`.
  final bool scaleByTokenRatio;
}

/// L1 data fee for rollups that bill it outside `eth_estimateGas`
/// (OP Stack chains, Scroll, Mantle).
///
/// Every transaction on these chains pays, on top of `gasUsed × gasPrice`,
/// a fee for posting its bytes to Ethereum. `eth_estimateGas` does not include
/// it, so balance checks and "send max" must add it separately or the node
/// rejects the transaction with `insufficient funds`.
///
/// The fee is read from the chain's own oracle contract via `getL1Fee(bytes)`,
/// which follows whatever formula the chain currently runs. Arbitrum, zkSync
/// and Linea fold L1 cost into `eth_estimateGas` and are intentionally absent.
class L1DataFee {
  L1DataFee._();

  static const opStackOracle = '0x420000000000000000000000000000000000000F';
  static const scrollOracle = '0x5300000000000000000000000000000000000002';

  static const _opStack = L1FeeOracle(opStackOracle);
  static const _scroll = L1FeeOracle(scrollOracle);
  static const _mantle = L1FeeOracle(opStackOracle, scaleByTokenRatio: true);

  /// EIP-155 chain ID → oracle for every chain that charges an L1 data fee.
  static const oracles = <int, L1FeeOracle>{
    // OP Stack mainnets
    10: _opStack, // OP Mainnet
    8453: _opStack, // Base
    288: _opStack, // Boba (Ethereum)
    7777777: _opStack, // Zora
    34443: _opStack, // Mode
    81457: _opStack, // Blast
    204: _opStack, // opBNB
    252: _opStack, // Fraxtal
    1135: _opStack, // Lisk
    130: _opStack, // Unichain
    57073: _opStack, // Ink
    480: _opStack, // World Chain
    1868: _opStack, // Soneium
    // OP Stack testnets
    11155420: _opStack, // OP Sepolia
    84532: _opStack, // Base Sepolia
    28882: _opStack, // Boba Sepolia
    999999999: _opStack, // Zora Sepolia
    919: _opStack, // Mode Sepolia
    168587773: _opStack, // Blast Sepolia
    5611: _opStack, // opBNB testnet
    2522: _opStack, // Fraxtal testnet
    4202: _opStack, // Lisk Sepolia
    1301: _opStack, // Unichain Sepolia
    763373: _opStack, // Ink Sepolia
    4801: _opStack, // World Chain Sepolia
    1946: _opStack, // Soneium Minato
    // Scroll
    534352: _scroll, // Scroll
    534351: _scroll, // Scroll Sepolia
    // Mantle (fee paid in MNT)
    5000: _mantle, // Mantle
    5003: _mantle, // Mantle Sepolia
  };

  static bool appliesTo(int? chainId) =>
      chainId != null && oracles.containsKey(chainId);

  /// Approximate serialized size (bytes) of a signed EIP-1559 transaction,
  /// used for the pre-signing fee preview.
  static const nativeTransferTxSize = 130;
  static const tokenTransferTxSize = 200;

  static Uint8List _selector(String signature) => Uint8List.fromList(
    keccak256(Uint8List.fromList(utf8.encode(signature))).sublist(0, 4),
  );

  static final Uint8List _getL1FeeSelector = _selector('getL1Fee(bytes)');
  static final String tokenRatioCall =
      '0x${bytesToHex(_selector('tokenRatio()'))}';

  /// ABI-encodes `getL1Fee(bytes txData)`.
  static String encodeGetL1Fee(Uint8List txData) {
    final padded = (txData.length + 31) ~/ 32 * 32;
    final out = BytesBuilder()
      ..add(_getL1FeeSelector)
      ..add(_uint256(BigInt.from(32)))
      ..add(_uint256(BigInt.from(txData.length)))
      ..add(txData)
      ..add(Uint8List(padded - txData.length));
    return '0x${bytesToHex(out.toBytes())}';
  }

  /// L1 fee in the chain's native unit for the given serialized transaction,
  /// or null when the chain has no L1 fee or the oracle cannot be queried.
  ///
  /// Passing a signed transaction over-estimates (the oracles already pad for
  /// a signature; measured +30–50% on Scroll and Mantle), which is the safe
  /// direction for reservation.
  static Future<BigInt?> fetch({
    required int chainId,
    required String txHex,
    String? rpc,
    String? coinType,
    bool isTest = false,
  }) {
    final clean = txHex.startsWith('0x') ? txHex.substring(2) : txHex;
    return _query(
      chainId,
      Uint8List.fromList(hexToBytes(clean)),
      rpc,
      coinType,
      isTest,
    );
  }

  /// Fee preview before a transaction exists: queries the oracle with
  /// incompressible bytes of the expected size, giving an upper bound.
  static Future<BigInt?> estimateForSize(
    int txSize, {
    required int chainId,
    String? rpc,
    String? coinType,
    bool isTest = false,
  }) {
    final data = Uint8List.fromList(
      List<int>.generate(txSize, (i) => (i * 131 + 7) % 255 + 1),
    );
    return _query(chainId, data, rpc, coinType, isTest);
  }

  /// Adds a 20% margin: L1 base/blob fees can move between estimation and
  /// inclusion, and the node re-checks the balance at the current L1 price.
  static BigInt withBuffer(BigInt fee) =>
      (fee * BigInt.from(6) + BigInt.from(4)) ~/ BigInt.from(5);

  static Future<BigInt?> _query(
    int chainId,
    Uint8List txData,
    String? rpc,
    String? coinType,
    bool isTest,
  ) async {
    final oracle = oracles[chainId];
    if (oracle == null) return null;
    Future<BigInt?> call(String data) =>
        _ethCall(oracle.address, data, rpc, coinType, isTest);

    final results = await Future.wait([
      call(encodeGetL1Fee(txData)),
      if (oracle.scaleByTokenRatio) call(tokenRatioCall),
    ]);
    final fee = results.first;
    if (fee == null) return null;
    if (!oracle.scaleByTokenRatio) return fee;
    final ratio = results[1];
    // Without the ratio the MNT amount would be ~4000× too small; report
    // "unknown" rather than an under-estimate.
    if (ratio == null || ratio <= BigInt.zero) return null;
    return fee * ratio;
  }

  static Future<BigInt?> _ethCall(
    String to,
    String data,
    String? rpc,
    String? coinType,
    bool isTest,
  ) async {
    try {
      final result = await EthAPI.init(null, rpc, null).baseRPCEth(
        'eth_call',
        [
          {'to': to, 'data': data},
          'latest',
        ],
        coinType: coinType,
        isTest: isTest,
        enableRetry: false,
      );
      return decodeUint256(result.valueOrNull);
    } catch (_) {
      return null;
    }
  }

  /// Decodes a single uint256 return value; null for empty/malformed output
  /// (e.g. no contract at the oracle address).
  static BigInt? decodeUint256(Object? raw) {
    if (raw is! String || !raw.startsWith('0x') || raw.length != 66) {
      return null;
    }
    return BigInt.tryParse(raw.substring(2), radix: 16);
  }

  static Uint8List _uint256(BigInt v) {
    final hex = v.toRadixString(16).padLeft(64, '0');
    return Uint8List.fromList(hexToBytes(hex));
  }
}
