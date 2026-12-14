part of 'token_view_api.dart';

// -- Name Services (ENS / N42NS / Unstoppable Domains / SNS) -------------------

extension TokenViewApiNameService on TokenViewApi {
  /// Name service GET 请求通用模板
  Future<MessageModel> _nsGet(
    String operation,
    Map<String, String> params,
  ) async {
    final endpoint = "${url}v1/n42/ens/$operation";
    try {
      final a = await BaseApi.requestEmptyH.get(
        endpoint,
        params: params,
        header: ProxyConfig.mergeAuthHeaders(endpoint, header),
      );
      if (a['code'] == 200) {
        return MessageModel()..data = a['data'];
      }
      return MessageModel.error()..data = errorMessage(a['msg']);
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  Future<MessageModel> _ethereumEnsLookup(
    String operation,
    Map<String, String> query,
  ) => _readWalletResource(
    ProxyConfig.ethereumEns(operation),
    query,
    legacyPath: 'v1/ens/$operation',
  );

  // -- ENS (Ethereum Name Service) --------------------------------------------

  /// ENS 正向解析
  Future<MessageModel> getEnsResolve(String domain) =>
      _ethereumEnsLookup('resolve', {'domain': domain});

  /// N42 链专用 ENS 解析（支持 .n42 后缀域名）
  Future<MessageModel> getN42EnsResolve(String domain) =>
      _nsGet('resolve', {'domain': domain});

  /// ENS 反向解析（地址 -> 名称）
  Future<MessageModel> getEnsReverseResolve(String address) =>
      _ethereumEnsLookup('reverse', {'address': address});

  /// N42 ENS 反向解析
  Future<MessageModel> getN42ReverseResolve(String address) =>
      _nsGet('reverse', {'address': address});

  /// 获取 ENS 头像
  Future<MessageModel> getEnsAvatar(String domain) =>
      _ethereumEnsLookup('avatar', {'domain': domain});

  /// 获取 ENS 文本记录（email、twitter、github 等）
  Future<MessageModel> getEnsTextRecords(String domain) =>
      _ethereumEnsLookup('text-records', {'domain': domain});

  // -- Unstoppable Domains ----------------------------------------------------

  /// Unstoppable Domains 正向解析
  ///
  /// [domain] -- 域名（如 alice.crypto）
  /// [ticker] -- 目标链代币符号（ETH / BNB / MATIC / BTC / SOL 等）
  Future<MessageModel> getUdResolve(String domain, {String? ticker}) =>
      _readWalletResource(ProxyConfig.unstoppableDomains('resolve'), {
        'domain': domain,
        'ticker': ?ticker,
      });

  /// Unstoppable Domains 反向解析
  Future<MessageModel> getUdReverseResolve(String address, {String? ticker}) =>
      _readWalletResource(ProxyConfig.unstoppableDomains('reverse'), {
        'address': address,
        'ticker': ?ticker,
      });

  // -- Solana Name Service (SNS / Bonfida) ------------------------------------

  /// SNS 正向解析：.sns 或 .sol 域名 -> Solana 地址
  Future<MessageModel> getSnsResolve(String domain) => _readWalletResource(
    ProxyConfig.solanaNameService('resolve'),
    {'domain': domain},
  );

  /// SNS 反向解析：Solana 地址 -> .sns 主域名
  Future<MessageModel> getSnsReverseResolve(String address) =>
      _readWalletResource(ProxyConfig.solanaNameService('reverse'), {
        'address': address,
      });
}
