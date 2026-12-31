import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

/// In-memory EOA session for the Ethereum WETH/USDC pilot.
class DexSession extends DexSwapApi {
  DexSession(this.wallet, {http.Client? client})
    : _client = client ?? http.Client();
  static const weth = '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2';
  static const usdc = '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';
  static const router = '0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45';
  static bool supports(String? a, String? b) =>
      {a?.toLowerCase(), b?.toLowerCase()}.containsAll({weth, usdc});
  static bool validUnits(String token, int decimals) =>
      (token.toLowerCase() == weth && decimals == 18) ||
      (token.toLowerCase() == usdc && decimals == 6);

  final _ended = Completer<void>();
  Future<void> get ended => _ended.future;
  final String wallet;
  final http.Client _client;
  String? _token;
  bool _closed = false;
  bool get active => !_closed && _token != null;

  Future<dynamic> _call(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? query,
  }) async {
    final auth = path == 'auth/challenge' || path == 'auth/verify';
    if (_closed && path != 'auth/logout') throw StateError('Closed');
    if (!auth && _token == null) throw StateError('Sign in required');
    final req =
        http.Request(
            body == null ? 'GET' : 'POST',
            Uri.https('api.n42.world', '/swap/v2/dex/$path', query),
          )
          ..followRedirects = false
          ..headers.addAll({
            'Content-Type': 'application/json',
            if (!auth) 'Authorization': 'Bearer $_token',
          });
    if (body != null) req.body = jsonEncode(body);
    final response = await _client
        .send(req)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 20));
    if (response.statusCode == 401) {
      _token = null;
      unawaited(close());
    }
    if (response.statusCode != 200) throw StateError('Swap unavailable');
    final result = jsonDecode(response.body) as Map<String, dynamic>;
    if (result['code'] != 200) throw const FormatException();
    return result['data'];
  }

  Future<void> login(Future<String?> Function(String) sign) async {
    if (_closed || active) throw StateError('Invalid session');
    final address = wallet.toLowerCase();
    final challenge = await _call('auth/challenge', body: {'wallet': address});
    final nonce = challenge['nonce'];
    if (nonce is! String ||
        !RegExp(r'^[a-f0-9]{64}$').hasMatch(nonce) ||
        !RegExp(r'^0x[a-f0-9]{40}$').hasMatch(address)) {
      throw const FormatException();
    }
    if (_closed) return;
    final sig = await sign(
      'N42 Wallet | api.n42.world\nSign in to Swap only. No transaction or asset approval.\nWallet: $address\nNonce: $nonce',
    );
    if (_closed || sig == null) return;
    final result = await _call(
      'auth/verify',
      body: {'wallet': address, 'nonce': nonce, 'signature': sig},
    );
    final token = result['token'];
    if (token is! String || !RegExp(r'^[a-f0-9]{64}$').hasMatch(token)) {
      throw const FormatException();
    }
    if (!_closed) _token = token;
  }

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    _ended.complete();
    try {
      if (_token != null) await _call('auth/logout', body: {});
    } catch (_) {
      /* Server sessions expire independently after 15 minutes. */
    } finally {
      _token = null;
      _client.close();
    }
  }

  static bool validSwap(
    String data,
    String input,
    String output,
    String recipient,
    BigInt amount,
    BigInt minimum,
  ) {
    if (!RegExp(r'^0x04e45aaf[0-9a-fA-F]{448}$').hasMatch(data) ||
        minimum <= BigInt.zero) {
      return false;
    }
    String word(int i) =>
        data.substring(10 + 64 * i, 74 + 64 * i).toLowerCase();
    String address(String s) => s.substring(2).toLowerCase().padLeft(64, '0');
    BigInt number(int i) => BigInt.parse(word(i), radix: 16);
    return word(0) == address(input) &&
        word(1) == address(output) &&
        (number(2) == BigInt.from(500) || number(2) == BigInt.from(3000)) &&
        word(3) == address(recipient) &&
        number(4) == amount &&
        number(5) == minimum &&
        number(6) == BigInt.zero;
  }

  @override
  Future<MessageModel> getQuote({
    required String chain,
    required String tokenIn,
    required String tokenOut,
    required String amountIn,
    required String userAddr,
    String? uuid,
    int slippageBps = 50,
  }) async {
    try {
      if (chain != 'ETH' ||
          !supports(tokenIn, tokenOut) ||
          wallet.toLowerCase() != userAddr.toLowerCase() ||
          slippageBps < 1 ||
          slippageBps > 100) {
        return MessageModel.error();
      }
      final q = await _call(
        'quote',
        body: {
          'chain': chain,
          'token_in': tokenIn,
          'token_out': tokenOut,
          'amount_in': amountIn,
          'user_addr': wallet,
          'slippage_bps': slippageBps,
        },
      );
      final min =
          BigInt.parse(q['amount_out_raw'] as String) *
          BigInt.from(10000 - slippageBps) ~/
          BigInt.from(10000);
      if (q['chain'] != 'ETH' ||
          !RegExp(r'^eth_[a-f0-9-]{36}$').hasMatch(q['order_id'] as String) ||
          q['tx_value'] != '0' ||
          (q['router_addr'] as String).toLowerCase() != router ||
          !validSwap(
            q['calldata'] as String,
            tokenIn,
            tokenOut,
            wallet,
            BigInt.parse(amountIn),
            min,
          )) {
        return MessageModel.error();
      }
      return MessageModel()..data = q;
    } catch (_) {
      return MessageModel.error();
    }
  }

  Future<bool> preflight(String id) async {
    try {
      return await _call('preflight', query: {'order_id': id}) == true &&
          active;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<MessageModel> commit(
    String uuid,
    String orderId,
    String txHash,
  ) async {
    try {
      if (await _call(
            'commit',
            body: {'order_id': orderId, 'tx_hash': txHash},
          ) ==
          true) {
        return MessageModel()..data = true;
      }
    } catch (_) {
      return MessageModel.error();
    }
    return MessageModel.error();
  }

  @override
  Future<MessageModel> getHistory(
    String uuid, {
    int page = 1,
    int size = 20,
  }) async {
    try {
      final result = await _call(
        'history',
        query: {'page': '$page', 'size': '$size'},
      );
      return MessageModel()..data = result['list'] as List;
    } catch (_) {
      return MessageModel.error();
    }
  }
}
