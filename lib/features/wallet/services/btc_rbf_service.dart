// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/api/sender/btc_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';

/// An unconfirmed BTC transaction this wallet can replace (BIP-125).
class BtcReplaceableTx {
  const BtcReplaceableTx({
    required this.txid,
    required this.utxos,
    required this.inputTotal,
    required this.fee,
    required this.vsize,
    required this.outputCount,
    this.recipient,
    this.recipientAmount,
  });

  final String txid;

  /// Inputs in the native signer's UTXO format (txid, vout, value, script).
  final List<Map<String, dynamic>> utxos;
  final int inputTotal;
  final int fee;
  final int vsize;
  final int outputCount;

  /// The single external output, when there is exactly one. Speed-up needs
  /// it; a batch payment can only be cancelled.
  final String? recipient;
  final int? recipientAmount;

  bool get canSpeedUp => recipient != null && recipientAmount != null;

  double get feeRate => fee / vsize;
}

/// Builds BIP-125 replacements (speed up / cancel) for BTC sends.
///
/// The replacement spends exactly the original inputs, so it always
/// conflicts with the original. Since Bitcoin Core 28 nodes accept full RBF
/// by default, older transactions without the RBF sequence can be replaced
/// too; new sends also signal it explicitly (sequence 0xFFFFFFFD).
class BtcRbfService {
  BtcRbfService({BtcSender? sender}) : _sender = sender ?? BtcSender();

  final BtcSender _sender;

  /// Loads [txid] from the Esplora API. Returns null when it is confirmed,
  /// unknown, or spends any input that is not [ownAddress] (only inputs this
  /// wallet can sign may be re-spent).
  Future<BtcReplaceableTx?> load(
    String txid,
    String ownAddress, {
    bool isTest = false,
  }) async {
    final api = RequestUrl().getUrl2(CoinType.BTC.name, 'api', isTest: isTest);
    if (api.isEmpty) return null;
    final Object? tx;
    try {
      tx = await BaseApi.requestEmptyH.get('${api}tx/$txid', params: {});
    } catch (_) {
      return null;
    }
    if (tx is! Map || tx['txid'] != txid) return null;
    return parse(tx, ownAddress);
  }

  /// Parses an Esplora `/tx/:txid` response (exposed for tests).
  static BtcReplaceableTx? parse(Object? tx, String ownAddress) {
    final txidPattern = RegExp(r'^[0-9a-fA-F]{64}$');
    if (ownAddress.isEmpty ||
        tx is! Map ||
        tx['txid'] is! String ||
        !txidPattern.hasMatch(tx['txid'])) {
      return null;
    }
    final status = tx['status'];
    if (status is! Map || status['confirmed'] != false) return null;
    final vin = tx['vin'];
    final vout = tx['vout'];
    final fee = tx['fee'];
    final weight = tx['weight'];
    if (vin is! List || vin.isEmpty || vout is! List || vout.isEmpty) {
      return null;
    }
    if (fee is! int || fee <= 0 || weight is! int || weight <= 0) return null;

    final utxos = <Map<String, dynamic>>[];
    var inputTotal = 0;
    for (final input in vin) {
      if (input is! Map) return null;
      final prevout = input['prevout'];
      if (prevout is! Map ||
          prevout['scriptpubkey_address'] != ownAddress ||
          prevout['value'] is! int ||
          prevout['value'] <= 0 ||
          prevout['scriptpubkey'] is! String ||
          !RegExp(r'^(?:[0-9a-fA-F]{2})+$').hasMatch(prevout['scriptpubkey']) ||
          input['txid'] is! String ||
          !txidPattern.hasMatch(input['txid']) ||
          input['vout'] is! int ||
          input['vout'] < 0 ||
          input['vout'] > 0xffffffff) {
        return null;
      }
      final value = prevout['value'] as int;
      inputTotal += value;
      utxos.add({
        'txid': input['txid'],
        'vout': input['vout'],
        'value': value.toString(),
        'script': prevout['scriptpubkey'],
      });
    }

    if (vout.any((o) => o is! Map || o['value'] is! int || o['value'] < 0)) {
      return null;
    }
    final outputTotal = vout.fold<int>(
      0,
      (sum, o) => sum + (o['value'] as int),
    );
    if (inputTotal - outputTotal != fee) return null;

    final external = [
      for (final o in vout)
        if (o is Map && o['scriptpubkey_address'] != ownAddress) o,
    ];
    final single = external.length == 1 ? external.single : null;
    return BtcReplaceableTx(
      txid: '${tx['txid']}',
      utxos: utxos,
      inputTotal: inputTotal,
      fee: fee,
      vsize: (weight + 3) ~/ 4,
      outputCount: vout.length,
      recipient: single?['scriptpubkey_address']?.toString(),
      recipientAmount: single?['value'] is int ? single!['value'] as int : null,
    );
  }

  /// Starting fee rate for a replacement: strictly above the original rate
  /// (+25%, at least +1 sat/vB) and at least the current market rate.
  static int startingRate(BtcReplaceableTx tx, int marketRate) {
    final bumped = (tx.feeRate * 1.25).ceil();
    final plusOne = tx.feeRate.ceil() + 1;
    return [bumped, plusOne, marketRate].reduce((a, b) => a > b ? a : b);
  }

  /// BIP-125 rules 3 & 4: the new absolute fee must cover the old fee plus
  /// the new size at the incremental relay rate (1 sat/vB).
  static bool meetsReplacementFee(
    BtcReplaceableTx tx,
    int newVBytes,
    int rate,
  ) => newVBytes > 0 && newVBytes * rate >= tx.fee + newVBytes;

  /// Send parameters for the replacement, priced so it satisfies BIP-125.
  /// [base] supplies coin, path, key and own address. Returns null when no
  /// rate up to [maxRate] works (e.g. the inputs cannot cover the fee).
  Future<SendParams?> buildReplacement(
    BtcReplaceableTx tx, {
    required SendParams base,
    required bool cancel,
    required int marketRate,
    int maxRate = 1000,
  }) async {
    if (!cancel && !tx.canSpeedUp) return null;
    SendParams withRate(int rate) => SendParams(
      coinType: base.coinType,
      fromAddress: base.fromAddress,
      toAddress: cancel ? base.fromAddress : tx.recipient!,
      amount: cancel ? tx.inputTotal / 1e8 : tx.recipientAmount! / 1e8,
      decimalAmountOverride: _btcString(
        cancel ? tx.inputTotal : tx.recipientAmount!,
      ),
      decimals: 8,
      path: base.path,
      isTest: base.isTest,
      privateKey: base.privateKey,
      sendMax: cancel,
      prebuiltUtxos: tx.utxos,
      btcFeeRate: rate,
    );

    var rate = startingRate(tx, marketRate);
    for (var attempt = 0; attempt < 4 && rate <= maxRate; attempt++) {
      final params = withRate(rate);
      final size = await _sender.estimateSignedVBytes(params, rate);
      if (size <= 0) return null;
      if (meetsReplacementFee(tx, size, rate)) {
        // Speed-up keeps the payment: inputs must still cover it plus fee.
        if (!cancel && tx.recipientAmount! + size * rate > tx.inputTotal) {
          return null;
        }
        if (cancel && size * rate >= tx.inputTotal) return null;
        return params;
      }
      rate = ((tx.fee + size) / size).ceil();
    }
    return null;
  }

  static String _btcString(int sats) {
    final s = sats.toString().padLeft(9, '0');
    return '${s.substring(0, s.length - 8)}.${s.substring(s.length - 8)}';
  }
}
