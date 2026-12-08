import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/config/rpc_config.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/toncenter_queue.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';
import 'package:n42_wallet/core/utils/message_model_bridge.dart';
import 'package:n42_wallet/core/utils/result.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

class TonApi {
  String url = "";
  final bool isTestNet;
  TonApi({bool isTest = false}) : isTestNet = isTest {
    // TON RPC now goes through server proxy — API key injected server-side.
    url = isTest
        ? RequestUrl().getUrl2(CoinType.TON.name, "rpc", isTest: true)
        : '${ProxyConfig.tonRpc}/';
  }
  Future<MessageModel> getBalanceTon(String address) async {
    final result = await baseRPCTon("getAddressBalance", {
      "address": address,
    }, 'jsonRPC');
    final rmm = resultToMessageModel(result);
    if (rmm.error == false) {
      rmm.data = BigInt.parse(rmm.data);
    }
    return rmm;
  }

  Future<MessageModel> getSeqnoTon(String address) async {
    final result = await baseRPC2Ton({
      "address": address,
      "method": "seqno",
      "stack": [],
    }, 'runGetMethod');
    final rmm = resultToMessageModel(result);
    if (rmm.error == false) {
      if (rmm.data['exit_code'] == 0) {
        rmm.data = int.parse(rmm.data['stack'][0][1]);
      } else {
        rmm.data = 0;
      }
    }
    return rmm;
  }

  //发送交易（明确禁用重试，防止双发）
  Future<MessageModel> submitTon(String signStr) async {
    final result = await baseRPC2Ton(
      {"boc": signStr},
      'sendBoc',
      enableRetry: false,
    );
    final rmm = resultToMessageModel(result);
    if (rmm.error == false) {
      rmm.data = rmm.data['@extra'];
    }
    return rmm;
  }

  /// State of the transaction an external message created, by message hash
  /// (toncenter v3): 1 = succeeded, 2 = failed (aborted, or a compute/action
  /// phase failed), 0 = not on chain yet, -1 = lookup failed.
  Future<int> getTxStateByMessageHash(String msgHash) async {
    try {
      return tonTxState(
        await _v3Get('transactionsByMessage', {
          'msg_hash': msgHash,
          'direction': 'in',
        }),
      );
    } catch (_) {
      return -1;
    }
  }

  String get _v3 =>
      isTestNet ? RpcConfig.tonCenterV3Testnet : RpcConfig.tonCenterV3Mainnet;

  /// GET on toncenter v3 through the app-wide [TonCenterQueue] (spacing and
  /// 429 retries). Non-200 responses throw: callers must not read them as
  /// empty results.
  Future<Map<String, dynamic>> _v3Get(
    String path,
    Map<String, dynamic> query,
  ) async {
    final uri = Uri.parse('$_v3$path').replace(
      queryParameters: query.map((k, v) => MapEntry(k, '$v')),
    );
    final r = await TonCenterQueue.shared.run(
      () => BaseApi.requestEmptyH.requestWithStatus(
        uri.toString(),
        method: 'GET',
        timeout: const Duration(seconds: 10),
      ),
    );
    final body = r.jsonObject;
    if (r.statusCode != 200 || body == null) {
      throw FormatException('toncenter v3 HTTP ${r.statusCode}');
    }
    return body;
  }

  /// [owner]'s jetton wallet for [master]: its address and balance. Null when
  /// it does not exist yet (never received this jetton, i.e. balance 0).
  /// Throws on transport or shape errors, which must not read as zero.
  Future<TonJettonWallet?> getJettonWallet(String owner, String master) async {
    final data = await _v3Get('jetton/wallets', {
      'owner_address': owner,
      'jetton_address': master,
      'limit': 1,
    });
    return parseJettonWallet(data, owner: owner, master: master);
  }

  /// Jetton balance of [owner] (MessageModel with BigInt data, like the
  /// other balance getters).
  Future<MessageModel> getJettonBalance(String owner, String master) async {
    try {
      final w = await getJettonWallet(owner, master);
      return MessageModel()..data = w?.balance ?? BigInt.zero;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// Name/symbol/decimals of the jetton master [master], or null when it is
  /// not a jetton master. Throws on transport or shape errors.
  Future<TonJettonInfo?> getJettonInfo(String master) async {
    return parseJettonInfo(
      await _v3Get('jetton/masters', {'address': master, 'limit': 1}),
      master,
    );
  }

  /// Whether [address] is itself a jetton wallet contract. Tokens sent "to"
  /// a jetton wallet as owner are lost, so the send flow refuses them.
  Future<bool> isJettonWallet(String address) async {
    final data = await _v3Get('jetton/wallets', {'address': address, 'limit': 1});
    final rows = data['jetton_wallets'];
    if (rows is! List) {
      throw const FormatException('Invalid jetton wallet response');
    }
    return rows.isNotEmpty;
  }

  /// State of a jetton transfer started by the external message [msgHash]:
  /// 1 delivered, 2 failed, 0 not finished yet, -1 lookup failed.
  Future<int> getJettonTransferState(String msgHash) async {
    try {
      return tonJettonTraceState(await _v3Get('traces', {'msg_hash': msgHash}));
    } catch (_) {
      return -1;
    }
  }

  Future<Result<dynamic, AppError>> baseRPCTon(
    String method,
    dynamic value,
    String path, {
    bool enableRetry = true,
  }) async {
    try {
      Map<String, dynamic> postData = {
        "jsonrpc": "2.0",
        "method": method,
        "params": value,
        "id": AppGlobals.nextId,
      };
      final data = await BaseApi.requestEmptyH.post(
        url + path,
        params: {},
        data: postData,
        enableRetry: enableRetry,
      );
      if (data['ok'] == false) {
        return Result.failure(
          AppError.blockchain(
            data['description']?.toString() ??
                data['error']?.toString() ??
                'RPC error',
            code: 'TON_RPC_ERROR',
            originalError: data,
          ),
        );
      }
      return Result.success(data['result']);
    } catch (e, st) {
      // BaseHttp converts DioException to a localized String upstream.
      return Result.failure(
        AppError.network(e.toString(), originalError: e, stackTrace: st),
      );
    }
  }

  Future<Result<dynamic, AppError>> baseRPC2Ton(
    dynamic value,
    String path, {
    bool enableRetry = true,
  }) async {
    try {
      final data = await BaseApi.requestEmptyH.post(
        url + path,
        params: {},
        data: value,
        header: {'Content-Type': 'application/json'},
        enableRetry: enableRetry,
      );
      if (data['ok'] == false) {
        return Result.failure(
          AppError.blockchain(
            data['description']?.toString() ??
                data['error']?.toString() ??
                'RPC error',
            code: 'TON_RPC2_ERROR',
            originalError: data,
          ),
        );
      }
      return Result.success(data['result']);
    } catch (e, st) {
      // BaseHttp converts DioException to a localized String upstream.
      return Result.failure(
        AppError.network(e.toString(), originalError: e, stackTrace: st),
      );
    }
  }
}

/// See [TonApi.getTxStateByMessageHash].
int tonTxState(Object? data) {
  if (data is! Map || data['transactions'] is! List) return -1;
  final txs = data['transactions'] as List;
  if (txs.isEmpty) return 0;
  final tx = txs.first;
  final d = tx is Map ? tx['description'] : null;
  if (d is! Map) return -1;
  final compute = d['compute_ph'];
  final action = d['action'];
  if (d['aborted'] == true ||
      (compute is Map && (compute['success'] == false || compute['skipped'] == true)) ||
      (action is Map && action['success'] == false)) {
    return 2;
  }
  if (d['aborted'] != false || compute is! Map || compute['success'] != true ||
      action is! Map || action['success'] != true || action['msgs_created'] is! int) {
    return -1;
  }
  return action['msgs_created'] == 1 ? 1 : 2;
}

class TonJettonWallet {
  const TonJettonWallet(this.address, this.balance);

  /// Raw address of the jetton wallet contract.
  final String address;
  final BigInt balance;
}

/// Parses toncenter v3 `jetton/wallets`; checks the row really belongs to
/// [owner] and [master] (addresses compared across encodings).
TonJettonWallet? parseJettonWallet(
  Object? data, {
  required String owner,
  required String master,
}) {
  if (data is! Map || data['jetton_wallets'] is! List) {
    throw const FormatException('Invalid jetton wallet response');
  }
  final rows = data['jetton_wallets'] as List;
  if (rows.isEmpty) return null;
  final row = rows.first;
  if (row is! Map) throw const FormatException('Invalid jetton wallet row');
  final address = row['address'], balance = row['balance'];
  if (address is! String ||
      TonAddress.tryParse(address) == null ||
      !TonAddress.same('${row['owner']}', owner) ||
      !TonAddress.same('${row['jetton']}', master) ||
      balance is! String ||
      !RegExp(r'^\d+$').hasMatch(balance)) {
    throw const FormatException('Jetton wallet does not match');
  }
  return TonJettonWallet(address, BigInt.parse(balance));
}

/// Jetton transfer outcome from a toncenter v3 trace. Success needs both the
/// sender jetton wallet's `transfer` (0x0f8a7ea5) and the recipient jetton
/// wallet's `internal_transfer` (0x178d4519). The final
/// `transfer_notification` to a plain wallet routinely aborts (no handler)
/// and is ignored.
int tonJettonTraceState(Object? data) {
  if (data is! Map || data['traces'] is! List) return -1;
  final traces = data['traces'] as List;
  if (traces.isEmpty) return 0;
  final trace = traces.first;
  if (trace is! Map || trace['transactions'] is! Map) return -1;
  bool? transferOk, internalOk;
  for (final tx in (trace['transactions'] as Map).values) {
    if (tx is! Map) continue;
    final op = (tx['in_msg'] as Map?)?['opcode']?.toString().toLowerCase();
    final d = tx['description'];
    if (d is! Map) continue;
    final ok =
        d['aborted'] != true &&
        (d['compute_ph'] as Map?)?['success'] != false &&
        (d['action'] as Map?)?['success'] != false;
    if (op == '0x0f8a7ea5') transferOk = (transferOk ?? true) && ok;
    if (op == '0x178d4519') internalOk = (internalOk ?? true) && ok;
  }
  if (transferOk == false || internalOk == false) return 2;
  if (transferOk == true && internalOk == true) return 1;
  // Not all hops executed yet; a finished trace missing a hop failed.
  return trace['is_incomplete'] == true ? 0 : 2;
}

class TonJettonInfo {
  const TonJettonInfo(this.symbol, this.name, this.decimals);

  final String symbol;
  final String name;
  final int decimals;
}

/// toncenter v3 `jetton/masters`: symbol and name from `metadata` (the
/// indexer resolves off-chain metadata there), decimals from
/// `jetton_content` (TEP-64 default 9).
TonJettonInfo? parseJettonInfo(Object? data, String master) {
  if (data is! Map || data['jetton_masters'] is! List) {
    throw const FormatException('Invalid jetton master response');
  }
  final rows = data['jetton_masters'] as List;
  if (rows.isEmpty) return null;
  final row = rows.first;
  if (row is! Map || !TonAddress.same('${row['address']}', master)) {
    throw const FormatException('Jetton master does not match');
  }
  final content = row['jetton_content'];
  final decimals = content is Map
      ? int.tryParse('${content['decimals'] ?? 9}')
      : 9;
  if (decimals == null || decimals < 0 || decimals > 255) return null;
  String symbol = '', name = '';
  final meta = data['metadata'];
  if (meta is Map) {
    for (final entry in meta.values) {
      final infos = entry is Map ? entry['token_info'] : null;
      if (infos is! List) continue;
      for (final info in infos) {
        if (info is Map && info['type'] == 'jetton_masters') {
          symbol = '${info['symbol'] ?? ''}'.trim();
          name = '${info['name'] ?? ''}'.trim();
        }
      }
    }
  }
  if (symbol.isEmpty && content is Map) {
    symbol = '${content['symbol'] ?? ''}'.trim();
    name = '${content['name'] ?? ''}'.trim();
  }
  return TonJettonInfo(symbol, name.isEmpty ? symbol : name, decimals);
}
