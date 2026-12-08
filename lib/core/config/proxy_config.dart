import 'package:n42_wallet/core/utils/app_logger.dart';

/// API proxy configuration
///
/// Services are routed through proxy ONLY when it makes sense:
/// - Shared/cacheable data (market prices, gas fees) → proxy with server cache
/// - API key protection (explorer, bundler) → proxy
/// - Per-user streaming/heavy content (AI chat, speech, giphy) → direct client
///
/// Proxy URL configured via --dart-define=PROXY_BASE_URL
class ProxyConfig {
  ProxyConfig._();

  static const String baseUrl = String.fromEnvironment(
    'PROXY_BASE_URL',
    defaultValue: 'https://api.n42.world/proxy',
  );

  static const String authToken = String.fromEnvironment(
    'PROXY_AUTH_TOKEN',
    defaultValue: '',
  );

  /// Debug assertion: warns if auth token is empty (likely missing --dart-define).
  static bool _debugCheckToken() {
    if (authToken.isEmpty) {
      AppLogger.w(
        'ProxyConfig',
        'PROXY_AUTH_TOKEN is empty — pass --dart-define=PROXY_AUTH_TOKEN=<token>',
      );
    }
    return true;
  }

  // ignore: unused_field
  static final bool _tokenChecked = _debugCheckToken();

  static String get _normalizedBaseUrl => baseUrl.endsWith('/')
      ? baseUrl.substring(0, baseUrl.length - 1)
      : baseUrl;

  static String get walletCatalog => '$_normalizedBaseUrl/v2/chains/coins/v2';
  static String get walletChainTokens => '$_normalizedBaseUrl/v1/chains/coins';
  static String ethereumEns(String operation) =>
      '$_normalizedBaseUrl/v1/ens/$operation';

  // ==================== Market (shared, cacheable) ====================
  static String get marketBase => '$_normalizedBaseUrl/v1/market';
  static String get marketOhlcv => '$_normalizedBaseUrl/v1/market/ohlcv';
  static String get marketChart => '$_normalizedBaseUrl/v1/market/chart';
  static String get marketSimplePrice =>
      '$_normalizedBaseUrl/v1/market/simple_price';
  static String get marketTrending => '$_normalizedBaseUrl/v1/market/trending';
  static String get marketSearch => '$_normalizedBaseUrl/v1/market/search';

  // ==================== TokenView (shared gas data, cacheable) ====================
  static String get tokenviewGasNextBlock =>
      '$_normalizedBaseUrl/v1/tokenview/gas/nextblock';
  static String get tokenviewPendingStat =>
      '$_normalizedBaseUrl/v1/tokenview/pendingstat';
  static String get tokenviewPendingTx =>
      '$_normalizedBaseUrl/v1/tokenview/pending/tx';
  static String get tokenviewContractCreator =>
      '$_normalizedBaseUrl/v1/tokenview/contract/creator';
  static String get tokenviewChainHeights =>
      '$_normalizedBaseUrl/v1/tokenview/chain/heights';
  static String get tokenviewChainInfo =>
      '$_normalizedBaseUrl/v1/tokenview/chain/info';
  static String get tokenviewTokenInfo =>
      '$_normalizedBaseUrl/v1/tokenview/token/info';
  static String get tokenviewTokenSupply =>
      '$_normalizedBaseUrl/v1/tokenview/token/supply';
  static String get tokenviewMarketInfo =>
      '$_normalizedBaseUrl/v1/tokenview/market/info';
  static String get tokenviewStablecoinEvents =>
      '$_normalizedBaseUrl/v1/tokenview/stablecoin/events';

  // ==================== Bundler (API key protection, low volume) ====================
  static String bundler(String chainId) =>
      '$_normalizedBaseUrl/v1/bundler/$chainId';

  // ==================== Explorer (API key protection, per-address) ====================
  static String explorerTxlist(String chain) =>
      '$_normalizedBaseUrl/v1/explorer/$chain/txlist';
  static String explorerTokentx(String chain) =>
      '$_normalizedBaseUrl/v1/explorer/$chain/tokentx';
  static String get explorerSonic => '$_normalizedBaseUrl/v1/explorer/sonic';

  // ==================== TRX (API key protection) ====================
  static String trxPath(String path, {bool isTest = false}) =>
      '$_normalizedBaseUrl/v1/trx/${isTest ? 'test' : 'main'}/${_normalizePath(path)}';

  // ==================== NFT (API key protection, low volume) ====================
  static String get nftBase => '$_normalizedBaseUrl/v1/nft';

  // ==================== RPC (read ops cacheable, writes need direct) ====================
  static String get ethRpc => '$_normalizedBaseUrl/v1/rpc/eth';
  static String get tonRpc => '$_normalizedBaseUrl/v1/rpc/ton';

  // ==================== Alchemy ====================
  static String alchemyChain(String chain) =>
      '$_normalizedBaseUrl/v1/alchemy/$chain';

  // ============================================================
  // NOT proxied — direct client access is better for these:
  //
  // AI Chat:    per-user streaming, high bandwidth, proxy = bottleneck
  // Translate:  per-message, low latency needed, free API quota sufficient
  // Giphy:      per-user search, image bandwidth heavy, free API key
  // Speech:     audio stream, very high bandwidth, proxy can't help
  // DeBank:     per-address, large responses, free tier adequate
  // Subscan:    per-address, free API available
  // ============================================================

  static bool isProxyUrl(String url) {
    final uri = Uri.tryParse(url);
    final baseUri = Uri.tryParse(_normalizedBaseUrl);
    if (uri == null || baseUri == null) return false;
    final basePath = baseUri.path.endsWith('/')
        ? baseUri.path.substring(0, baseUri.path.length - 1)
        : baseUri.path;
    final pathMatches =
        basePath.isEmpty ||
        uri.path == basePath ||
        uri.path.startsWith('$basePath/');
    return uri.host == baseUri.host &&
        uri.scheme == baseUri.scheme &&
        pathMatches;
  }

  static Map<String, String> mergeAuthHeaders(
    String url, [
    Map<String, String>? headers,
    String? tokenOverride,
  ]) {
    final merged = <String, String>{...?headers};
    final hasAuthorizationHeader = merged.keys.any(
      (key) => key.toLowerCase() == 'authorization',
    );
    final effectiveToken = tokenOverride ?? authToken;
    if (!isProxyUrl(url) || effectiveToken.isEmpty || hasAuthorizationHeader) {
      return merged;
    }
    merged['Authorization'] = 'Bearer $effectiveToken';
    return merged;
  }

  static String _normalizePath(String path) {
    return path.startsWith('/') ? path.substring(1) : path;
  }
}
