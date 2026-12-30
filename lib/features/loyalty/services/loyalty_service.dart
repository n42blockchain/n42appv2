// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/loyalty/models/loyalty_models.dart';

class LoyaltyService {
  LoyaltyService({http.Client? client, String? baseUrl, this.offchain = false})
    : _client = client ?? http.Client(),
      _baseUrl = _normalizeBaseUrl(baseUrl ?? configuredBaseUrl);

  static const configuredBaseUrl = String.fromEnvironment(
    'LOYALTY_API_BASE_URL',
    defaultValue: 'https://api.n42.world/loyalty/v1',
  );

  final http.Client _client;
  final String _baseUrl;

  Future<LoyaltySnapshot> load(String walletAddress) async {
    // account/tasks 撑起页面主体，失败必须冒泡让用户看到错误状态；其余四项
    // 只是补充分区，任一子服务抖动不该连带把签到入口一起打没。
    final failed = <String>{};
    final results = await Future.wait<dynamic>([
      _get('/account', walletAddress),
      _get('/tasks', walletAddress),
      _getOptional('/rewards', walletAddress, failed),
      _getOptional('/history', walletAddress, failed),
      _getOptional('/referral/list', walletAddress, failed),
      _getOptional('/leaderboard', walletAddress, failed),
    ]);

    final account = _mapData(results[0]);
    if (offchain &&
        (account['ledger'] != 'offchain' ||
            account['wallet_address']?.toString().toLowerCase() !=
                walletAddress.toLowerCase())) {
      throw const LoyaltyServiceException('Invalid points account');
    }
    return LoyaltySnapshot(
      account: LoyaltyAccount.fromJson(account),
      tasks: _listData(results[1])
          .map(LoyaltyTask.fromJson)
          .toList(growable: false),
      rewards: _optionalList(
        '/rewards',
        results[2],
        LoyaltyReward.fromJson,
        failed,
      ),
      history: _optionalList(
        '/history',
        results[3],
        LoyaltyHistoryItem.fromJson,
        failed,
      ),
      referrals: _optionalList(
        '/referral/list',
        results[4],
        LoyaltyReferral.fromJson,
        failed,
      ),
      leaderboard: _optionalList(
        '/leaderboard',
        results[5],
        LoyaltyLeaderboardEntry.fromJson,
        failed,
      ),
      failedSections: failed,
    );
  }

  Future<dynamic> _getOptional(
    String path,
    String walletAddress,
    Set<String> failed,
  ) async {
    if (offchain && (path == '/rewards' || path == '/referral/list')) {
      return const <dynamic>[];
    }
    try {
      return await _get(path, walletAddress);
    } catch (_) {
      failed.add(path);
      return const <dynamic>[];
    }
  }

  static List<T> _optionalList<T>(
    String path,
    dynamic response,
    T Function(Map<String, dynamic>) fromJson,
    Set<String> failed,
  ) {
    try {
      return _listData(response).map(fromJson).toList(growable: false);
    } catch (_) {
      failed.add(path);
      return <T>[];
    }
  }

  Future<LoyaltyCheckInResult> checkIn(String walletAddress) async {
    final result = await _post('/check-in', walletAddress);
    final data = _mapData(result);
    final value = data['points_earned'];
    final points = value is num ? value.toInt() : int.tryParse('$value') ?? 0;
    if (points <= 0 ||
        (offchain &&
            (data['ledger'] != 'offchain' || data['tx_hash'] != null))) {
      throw const LoyaltyServiceException('Invalid check-in response');
    }
    final txHash = data['tx_hash']?.toString().trim();
    return LoyaltyCheckInResult(
      points: points,
      transactionHash: txHash?.isEmpty == false ? txHash : null,
    );
  }

  final bool offchain;
  String? _session;
  String? _wallet;
  bool get signedIn => !offchain || _session != null;
  int _epoch = 0;

  Future<void> signIn(
    String address,
    Future<String?> Function(String) sign,
  ) async {
    if (!offchain ||
        _baseUrl != 'https://api.n42.world/loyalty/v1' ||
        !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(address)) {
      throw const LoyaltyServiceException('Invalid points login');
    }
    final epoch = ++_epoch;
    final wallet = address.toLowerCase();
    final challenge = _mapData(
      await _send('/auth/challenge', body: {'wallet': wallet}),
    );
    final nonce = challenge['nonce'];
    if (nonce is! String || !RegExp(r'^[a-f0-9]{64}$').hasMatch(nonce)) {
      throw const LoyaltyServiceException('Invalid points challenge');
    }
    if (_epoch != epoch) return;
    final signature = await sign(
      'N42 Wallet | api.n42.world\nSign in to off-chain points only. No transaction or asset approval.\nWallet: $wallet\nNonce: $nonce',
    );
    if (signature == null || _epoch != epoch) return;
    final reply = _mapData(
      await _send(
        '/auth/verify',
        body: {'wallet': wallet, 'nonce': nonce, 'signature': signature},
      ),
    );
    final token = reply['token'];
    if (reply['ledger'] != 'offchain' ||
        token is! String ||
        !RegExp(r'^[0-9a-f]{64}$').hasMatch(token)) {
      throw const LoyaltyServiceException('Invalid points session');
    }
    if (_epoch != epoch) return;
    _wallet = wallet;
    _session = token;
  }

  Future<void> logout() async {
    _epoch++;
    final token = _session;
    _session = null;
    _wallet = null;
    if (token == null) return;
    try {
      await _send('/auth/logout', body: const {}, token: token);
    } catch (_) {
      // The local session is already gone. Server sessions expire in 15 minutes.
    }
  }

  Future<dynamic> _get(String path, String walletAddress) =>
      _send(path, address: walletAddress);

  Future<dynamic> _post(String path, String walletAddress) =>
      _send(path, address: walletAddress, body: {'wallet': walletAddress});

  Future<dynamic> _send(
    String path, {
    String? address,
    Map<String, String>? body,
    String? token,
  }) async {
    if (offchain && address != null) {
      if (_wallet != address.toLowerCase() || _session == null) {
        throw const LoyaltyServiceException('Sign in required');
      }
      token = _session;
    }
    final uri = Uri.parse('$_baseUrl$path')
        .replace(queryParameters: body == null ? {'wallet': address!} : null);
    final user = AppGlobals.userInfo;
    final request = http.Request(body == null ? 'GET' : 'POST', uri)
      ..followRedirects = false
      ..headers.addAll({
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
        if (!offchain && user?.uuid?.isNotEmpty == true) 'UUID': user!.uuid!,
        if (!offchain && user?.token?.isNotEmpty == true) 'Token': user!.token!,
      });
    if (body != null) request.body = jsonEncode(body);
    final response = await _client
        .send(request)
        .then(http.Response.fromStream)
        .timeout(const Duration(seconds: 12));
    if (response.statusCode == 401 && token != null && token == _session) {
      _session = null;
      _wallet = null;
    }
    return _decode(response);
  }

  dynamic _decode(http.Response response) {
    if (response.statusCode != 200 && response.statusCode != 201) {
      throw LoyaltyServiceException('HTTP ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      final code = decoded['code'];
      if (code != null && code != 200) {
        throw LoyaltyServiceException(
          decoded['message']?.toString() ?? 'Service error $code',
        );
      }
    }
    return decoded;
  }

  static Map<String, dynamic> _mapData(dynamic response) {
    final data = response is Map<String, dynamic>
        ? response['data'] ?? response
        : null;
    if (data is! Map) {
      throw const LoyaltyServiceException('Invalid loyalty response');
    }
    return data.cast<String, dynamic>();
  }

  static List<Map<String, dynamic>> _listData(dynamic response) {
    final data = response is Map<String, dynamic>
        ? response['data'] ?? response['items']
        : response;
    if (data is! List) {
      throw const LoyaltyServiceException('Invalid loyalty response');
    }
    return data
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .toList(growable: false);
  }

  void dispose() {
    logout().whenComplete(_client.close);
  }

  static String _normalizeBaseUrl(String value) {
    final trimmed = value.trim();
    return trimmed.endsWith('/')
        ? trimmed.substring(0, trimmed.length - 1)
        : trimmed;
  }
}

class LoyaltyServiceException implements Exception {
  const LoyaltyServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}
