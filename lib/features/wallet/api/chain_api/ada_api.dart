import 'dart:typed_data';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'koios_api.dart';

/// Cardano (ADA) — Koios first (free, no key), Blockfrost as fallback.
///
/// Koios is the default read/write source so the send page works without a
/// Blockfrost project_id. A configured project_id enables the Blockfrost
/// fallback for the reads; a broadcast is never retried once bytes may have
/// reached a node. Injecting any Blockfrost transport stub (lookup /
/// readChainTip / readUtxoPage / submit) switches this back to pure Blockfrost
/// so the existing transport unit tests stay hermetic.
class AdaApi {
  static const _coinType = CoinType.ADA;

  final String projectId;
  final KoiosProvider _koios;

  /// Whether Koios is tried before Blockfrost. Disabled automatically when a
  /// Blockfrost transport stub is injected (test isolation), or explicitly.
  final bool koiosEnabled;
  final Future<dynamic> Function(
    String url,
    Uint8List bytes, {
    required Map<String, dynamic> header,
    required bool enableRetry,
  })?
  _submit;

  final Future<dynamic> Function(
    String url,
    Map<String, dynamic> query,
    Map<String, String> header,
  )?
  _readUtxoPage;

  final Future<dynamic> Function(String url, Map<String, String> header)?
  _readChainTip;

  final Future<HttpStatusResult> Function(
    String url,
    Map<String, String> header,
  )?
  _lookup;

  AdaApi({
    required this.projectId,
    Future<HttpStatusResult> Function(String url, Map<String, String> header)?
    lookup,
    Future<dynamic> Function(String url, Map<String, String> header)?
    readChainTip,
    Future<dynamic> Function(
      String url,
      Map<String, dynamic> query,
      Map<String, String> header,
    )?
    readUtxoPage,
    Future<dynamic> Function(
      String url,
      Uint8List bytes, {
      required Map<String, dynamic> header,
      required bool enableRetry,
    })?
    submit,
    KoiosProvider? koios,
    bool? enableKoios,
  }) : _submit = submit,
       _readUtxoPage = readUtxoPage,
       _readChainTip = readChainTip,
       _lookup = lookup,
       _koios = koios ?? KoiosProvider(),
       koiosEnabled =
           enableKoios ??
           (koios != null ||
               (lookup == null &&
                   readChainTip == null &&
                   readUtxoPage == null &&
                   submit == null));

  String _base(bool isTest) =>
      RequestUrl().getUrl2(_coinType.name, 'rpc', isTest: isTest);

  Map<String, String> get _header => {
    'Content-Type': 'application/json',
    'project_id': projectId,
  };

  static MessageModel _err(dynamic e) => MessageModel.error()..data = e;

  /// Cardano native (ADA) balance for the send page, in lovelace.
  ///
  /// Blockfrost returns `amount` as an array of `{unit, quantity}`; the ADA
  /// entry uses `unit == 'lovelace'` and `quantity` is a lovelace string.
  /// A missing project_id, non-2xx status or malformed body is an error, so a
  /// failed read is never shown as a zero balance.
  Future<MessageModel> getBalance(String address, {bool isTest = false}) async {
    if (koiosEnabled) {
      try {
        final lovelace = await _koios.getBalance(address, isTest: isTest);
        return MessageModel()..data = lovelace;
      } on KoiosException {
        // Fall through to Blockfrost only when a key is configured.
      }
    }
    if (projectId.trim().isEmpty) {
      return _err('Cardano: no balance source available');
    }
    try {
      final response = await _blockfrostLookup(
        '/addresses/${Uri.encodeComponent(address)}',
        isTest: isTest,
      );
      final status = response.statusCode;
      if (status == null || status < 200 || status >= 300) {
        return _err('Cardano address lookup failed (status $status)');
      }
      final body = response.jsonObject;
      final amounts = body?['amount'];
      if (amounts is! List) {
        return _err('Invalid Cardano address response');
      }
      BigInt? lovelace;
      for (final entry in amounts) {
        if (entry is Map && entry['unit'] == 'lovelace') {
          lovelace = BigInt.tryParse(entry['quantity']?.toString() ?? '');
          break;
        }
      }
      if (lovelace == null) {
        return _err('Missing Cardano lovelace balance');
      }
      return MessageModel()..data = lovelace;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取地址信息（余额，单位 lovelace，1 ADA = 1,000,000 lovelace）
  Future<MessageModel> getAddressInfo(
    String address, {
    bool isTest = false,
  }) async {
    if (koiosEnabled) {
      try {
        final data = await _koios.getAddressInfo(address, isTest: isTest);
        return MessageModel()..data = data;
      } on KoiosException {
        // Fall through to Blockfrost only when a key is configured.
      }
    }
    if (projectId.trim().isEmpty) {
      return _err('Cardano: no address source available');
    }
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/addresses/$address',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取地址 UTxO 列表（构造交易所需）
  Future<MessageModel> getAddressUtxos(
    String address, {
    bool isTest = false,
  }) async {
    if (koiosEnabled) {
      try {
        final data = await _koios.getAddressUtxos(address, isTest: isTest);
        return MessageModel()..data = data;
      } on KoiosException {
        // Fall through to Blockfrost only when a key is configured.
      }
    }
    if (projectId.trim().isEmpty) {
      return _err('Cardano: no UTxO source available');
    }
    try {
      const pageSize = 100;
      const maxPages = 100;
      final base = _base(isTest);
      final url = '$base/addresses/${Uri.encodeComponent(address)}/utxos';
      final header = _header;
      Future<(String, int, int)> tip() async {
        final data = _readChainTip != null
            ? await _readChainTip('$base/blocks/latest', header)
            : await BaseApi.requestEmptyH.get(
                '$base/blocks/latest',
                params: {},
                defaultReturn: false,
                header: header,
              );
        if (data is! Map) {
          throw const FormatException('Invalid Cardano chain tip');
        }
        final hash = data['hash'];
        final height = data['height'];
        final slot = data['slot'];
        if (hash is! String ||
            !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash) ||
            height is! int ||
            height < 0 ||
            slot is! int ||
            slot < 0) {
          throw const FormatException('Invalid Cardano chain tip');
        }
        return (hash.toLowerCase(), height, slot);
      }

      final openingTip = await tip();
      final inputs = <Map<String, dynamic>>[];
      final seen = <String>{};
      for (var page = 1; page <= maxPages; page++) {
        final query = <String, dynamic>{
          'page': page,
          'count': pageSize,
          'order': 'asc',
        };
        final data = _readUtxoPage != null
            ? await _readUtxoPage(url, query, header)
            : await BaseApi.requestEmptyH.get(
                url,
                params: query,
                defaultReturn: false,
                header: header,
              );
        if (data is! List || data.length > pageSize) {
          return _err('Invalid Cardano UTxO page');
        }
        for (final item in data) {
          if (item is! Map<String, dynamic>) {
            return _err('Invalid Cardano UTxO');
          }
          final hash = item['tx_hash'];
          final index = item['output_index'];
          if (hash is! String ||
              !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash) ||
              index is! int ||
              index < 0 ||
              index > 0xffffffff) {
            return _err('Invalid Cardano UTxO outpoint');
          }
          // Do not deduplicate silently: overlap can indicate a moving page
          // boundary or a server that ignored pagination. Discard the scan.
          if (!seen.add('${hash.toLowerCase()}:$index')) {
            return _err(
              'Cardano UTxO pages changed or repeated; refresh required',
            );
          }
          inputs.add(Map<String, dynamic>.from(item));
        }
        if (data.length < pageSize) {
          // Pagination has no block-pinned endpoint. Reject observed chain
          // movement, including same-height forks; never return a partial Max.
          // This cannot prove atomicity against an inconsistent remote indexer.
          if (await tip() != openingTip) {
            return _err(
              'Cardano chain changed during input scan; refresh required',
            );
          }
          return MessageModel()..data = inputs;
        }
      }
      return _err(
        'Cardano UTxO scan limit reached; complete input set unavailable',
      );
    } catch (e) {
      return _err(e);
    }
  }

  /// 广播已签名交易（CBOR 编码，Base16/hex 字符串）
  Future<MessageModel> sendTransaction(
    String txCborHex, {
    bool isTest = false,
  }) async {
    try {
      final hex = txCborHex.startsWith('0x')
          ? txCborHex.substring(2)
          : txCborHex;
      if (hex.isEmpty ||
          hex.length.isOdd ||
          !RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
        return _err('Invalid signed Cardano transaction encoding');
      }
      final bytes = Uint8List(hex.length ~/ 2);
      for (var i = 0; i < bytes.length; i++) {
        bytes[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
      }

      if (koiosEnabled) {
        try {
          final txid = await _koios.submit(bytes, isTest: isTest);
          return MessageModel()..data = txid;
        } on KoiosException catch (e) {
          // A definitive ledger rejection means the tx is not on chain.
          final status = e.statusCode;
          if (e.pushed && status != null && status >= 400 && status < 500) {
            return _err(
              BroadcastRejected(
                'Cardano rejected the transaction (status=$status)',
              ),
            );
          }
          if (e.pushed) {
            // Bytes may already be on chain: never push to another node.
            // AdaSender turns this into SendResult.uncertain.
            return _err('Cardano submission status is unknown');
          }
          // Nothing was sent (Koios cooling down): safe to try Blockfrost.
        }
      }

      // The native bridge returns hex, but Blockfrost accepts raw CBOR bytes.
      // Keep replay disabled: a lost response does not mean rejection.
      final header = <String, dynamic>{
        'content-type': 'application/cbor',
        'project_id': projectId,
      };
      final url = '${_base(isTest)}/tx/submit';
      final dynamic raw = _submit != null
          ? await _submit(url, bytes, header: header, enableRetry: false)
          : await BaseApi.requestEmptyH.requestWithStatus(
              url,
              method: 'POST',
              data: bytes,
              header: header,
            );
      final response = raw is HttpStatusResult
          ? raw
          : HttpStatusResult(200, raw);
      final status = response.statusCode;
      if (status == 400) {
        // Blockfrost answers 400 when the node refused the transaction
        // (ledger validation failure): it is not in any mempool.
        final problem = response.jsonObject;
        if (problem != null &&
            problem['status_code'] == 400 &&
            problem['error'] == 'Bad Request') {
          final message = problem['message'];
          return _err(
            BroadcastRejected(
              message is String && message.isNotEmpty
                  ? 'Cardano rejected the transaction: $message'
                  : 'Cardano rejected the transaction',
            ),
          );
        }
      }
      if (status == null || status < 200 || status > 202) {
        return _err('Cardano submission status is unknown');
      }
      final data = response.data;
      if (data is! String || !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(data)) {
        return _err('Invalid Cardano submission response; status is unknown');
      }
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// Blockfrost-only GET, bypassing the Koios layer. Used by getBalance's
  /// fallback and as the underlying source for the public [lookup].
  Future<HttpStatusResult> _blockfrostLookup(
    String path, {
    required bool isTest,
  }) {
    final url = '${_base(isTest)}$path';
    if (_lookup != null) return _lookup(url, _header);
    return BaseApi.requestEmptyH.requestWithStatus(
      url,
      method: 'GET',
      header: _header,
      timeout: const Duration(seconds: 15),
    );
  }

  /// Single GET that exposes the HTTP status (no retry, no error mapping) so
  /// a definite 404 can be told apart from a transport failure.
  Future<HttpStatusResult> lookup(String path, {required bool isTest}) async {
    if (koiosEnabled) {
      final result = await _koios.lookup(path, isTest: isTest);
      if (result.statusCode != null) return result;
      if (projectId.trim().isEmpty) return result;
      // Koios transport failed; fall back to Blockfrost if a key exists.
    }
    return _blockfrostLookup(path, isTest: isTest);
  }

  /// 查询交易详情
  Future<MessageModel> getTransaction(
    String txHash, {
    bool isTest = false,
  }) async {
    if (koiosEnabled) {
      try {
        final data = await _koios.getTransaction(txHash, isTest: isTest);
        return MessageModel()..data = data;
      } on KoiosException {
        // Fall through to Blockfrost only when a key is configured.
      }
    }
    if (projectId.trim().isEmpty) {
      return _err('Cardano: no transaction source available');
    }
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/txs/$txHash',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取最新区块信息（协议参数、slot、epoch）
  Future<MessageModel> getLatestBlock({bool isTest = false}) async {
    if (koiosEnabled) {
      try {
        final data = await _koios.getLatestBlock(isTest: isTest);
        return MessageModel()..data = data;
      } on KoiosException {
        // Fall through to Blockfrost only when a key is configured.
      }
    }
    if (projectId.trim().isEmpty) {
      return _err('Cardano: no chain-tip source available');
    }
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/blocks/latest',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取当前 epoch 协议参数（手续费、min UTxO 等）
  Future<MessageModel> getLatestEpochParams({bool isTest = false}) async {
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/epochs/latest/parameters',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }
}
