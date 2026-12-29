// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:n42_wallet/core/utils/app_logger.dart';

/// Phishing URL Detection Service
///
/// Provides synchronous URL phishing checks with three-layer protection:
/// 1. Embedded seed blocklist — offline, immediate, no I/O
/// 2. SharedPreferences cache — survives app restarts
/// 3. MetaMask eth-phishing-detect remote refresh — every 6 hours
///
/// [checkUrl] is always synchronous (in-memory Set lookup, O(n) worst-case).
/// Call [initialize] once at app startup before the first URL is opened.
///
/// Session whitelist: URLs that the user explicitly approved via
/// "Proceed Anyway" are remembered for the duration of the app session.
class PhishingDetector {
  PhishingDetector._() : _cacheFileProvider = null;

  @visibleForTesting
  PhishingDetector.forTest({Future<File?> Function()? cacheFileProvider})
    : _cacheFileProvider = cacheFileProvider;

  static final PhishingDetector instance = PhishingDetector._();

  // SharedPreferences key — only stores the last-fetch timestamp (int, trivially small)
  static const String _spCacheTimeKey = 'phishing_blocklist_time_v1';
  // File name for the blocklist cache (stored in app support dir, not NSUserDefaults)
  static const String _cacheFileName = 'phishing_blocklist_v1.json';
  static const Duration _cacheTtl = Duration(hours: 6);

  /// MetaMask community-maintained phishing blocklist.
  /// JSON format: { "blacklist": [...], "whitelist": [...], "fuzzylist": [...] }
  static const String _remoteUrl =
      'https://raw.githubusercontent.com/MetaMask/eth-phishing-detect/master/src/config.json';

  /// Seed blocklist — covers the most prevalent crypto phishing domains.
  /// Applied immediately on first launch before the remote list loads.
  static const List<String> _seedBlocklist = [
    'metamask-login.com',
    'metamask-wallet.com',
    'metamask-support.com',
    'metamask.io.live',
    'myetherwallet.xyz',
    'myetherwallet.us',
    'myetherwallet.info',
    'wallet-connect.live',
    'walletconnect.io.live',
    'walletconnect-app.com',
    'uniswap.exchange.live',
    'uniswap.org.live',
    'pancakeswap.finance.live',
    'pancakeswap-farm.com',
    'airdrop-claim.xyz',
    'crypto-airdrop.io',
    'claim-nft.xyz',
    'nft-claim.live',
    'nft-airdrop.xyz',
    'nft-free.xyz',
    'free-nft.live',
    'wallet-recovery.net',
    'coinbase-wallet.live',
    'trustwallet.live',
    'trustwallet-app.com',
    'opensea-io.live',
    'opensea.io.live',
    'etherscan.io.live',
    'connect-wallet.live',
    'connect-metamask.io',
    'claim-reward.live',
    'crypto-claim.xyz',
    'defi-airdrop.xyz',
    'aave.finance.live',
    'compound.finance.live',
    'yearn.finance.live',
    'metamask-io.com',
    'metamask-io.net',
    'metamaskwallet.io',
    'metamaskapp.com',
    'metamask-airdrop.com',
    'metamask-giveaway.com',
    'etherscanio.live',
    'claim-tokens.live',
    'token-airdrop.live',
    'receive-nft.com',
  ];

  final Set<String> _blocklist = Set<String>.from(_seedBlocklist);
  final Set<String> _whitelist = {};

  /// Per-session whitelist: cleared on every app restart.
  final Set<String> _sessionWhitelist = {};
  final Future<File?> Function()? _cacheFileProvider;

  bool _initialized = false;

  /// User-controlled master switch for phishing blocking. Defaults to true;
  /// when disabled, [checkUrl] always reports [PhishingCheckResult.safe].
  bool _enabled = true;

  /// Enables or disables phishing blocking at runtime.
  void setEnabled(bool enabled) => _enabled = enabled;

  bool get isEnabled => _enabled;
  SharedPreferences? _prefs;

  // ── Public API ──────────────────────────────────────────────────────────────

  /// Initialize the detector. Must be called once at app startup.
  ///
  /// Loads the cached blocklist from [prefs] into memory, then triggers
  /// a non-blocking background network refresh.
  Future<void> initialize(SharedPreferences prefs) async {
    if (_initialized) return;
    _prefs = prefs;
    _initialized = true;
    // Remove the old large SharedPreferences key (stored pre-fix) to free
    // NSUserDefaults space. The list is now cached in a file instead.
    await _migrateOldSpCache(prefs);
    await _loadFromCache();
    // Fire-and-forget — do NOT await so we don't block startup
    unawaited(_refreshInBackground());
  }

  /// One-time migration: remove the legacy large SharedPreferences key that
  /// previously stored the full phishing blocklist JSON (~4 MB) in
  /// NSUserDefaults, which exceeds the iOS 4 MB per-plist limit.
  static Future<void> _migrateOldSpCache(SharedPreferences prefs) async {
    const legacyKey = 'phishing_blocklist_v1';
    if (prefs.containsKey(legacyKey)) {
      await prefs.remove(legacyKey);
      AppLogger.d(
        'PhishingDetector',
        'removed legacy NSUserDefaults cache key',
      );
    }
  }

  /// Synchronously check whether [rawUrl] is a phishing site.
  ///
  /// Fail-open: returns [PhishingCheckResult.safe] if not yet initialized.
  PhishingCheckResult checkUrl(String rawUrl) {
    if (!_enabled || !_initialized) return PhishingCheckResult.safe;

    final host = _extractHost(rawUrl);
    if (host == null || host.isEmpty) return PhishingCheckResult.safe;

    // User chose "Proceed Anyway" for this host — respect for this session
    if (_sessionWhitelist.contains(host)) return PhishingCheckResult.safe;

    // Explicit remote whitelist always overrides blocklist
    if (_isWhitelisted(host)) return PhishingCheckResult.safe;

    if (_isBlocked(host)) return PhishingCheckResult.phishing;

    return PhishingCheckResult.safe;
  }

  /// Whitelist a URL for the current app session (user clicked "Proceed Anyway").
  ///
  /// The host extracted from [rawUrl] is stored in the session whitelist only;
  /// it is NOT persisted and does NOT modify the shared blocklist.
  void allowForSession(String rawUrl) {
    final host = _extractHost(rawUrl);
    if (host != null && host.isNotEmpty) {
      _sessionWhitelist.add(host);
    }
  }

  // ── Private helpers ─────────────────────────────────────────────────────────

  String? _extractHost(String rawUrl) {
    try {
      return Uri.parse(rawUrl).host.toLowerCase();
    } catch (_) {
      return null;
    }
  }

  bool _isBlocked(String host) {
    return _matchesDomainSet(host, _blocklist);
  }

  bool _isWhitelisted(String host) {
    return _matchesDomainSet(host, _whitelist);
  }

  /// O(k) domain match (k = number of dots in host, typically 2-4).
  /// Checks exact match first, then walks parent domains.
  /// e.g. "a.b.evil.com" checks: a.b.evil.com → b.evil.com → evil.com → com
  static bool _matchesDomainSet(String host, Set<String> domainSet) {
    if (domainSet.contains(host)) return true;
    var idx = host.indexOf('.');
    while (idx != -1 && idx < host.length - 1) {
      final parent = host.substring(idx + 1);
      if (domainSet.contains(parent)) return true;
      idx = host.indexOf('.', idx + 1);
    }
    return false;
  }

  Future<File?> _cacheFile() async {
    final cacheFileProvider = _cacheFileProvider;
    if (cacheFileProvider != null) return cacheFileProvider();
    try {
      final dir = await getApplicationSupportDirectory();
      return File('${dir.path}/$_cacheFileName');
    } catch (_) {
      return null;
    }
  }

  Future<void> _loadFromCache() async {
    try {
      final file = await _cacheFile();
      if (file == null || !file.existsSync()) return;

      final cachedJson = await file.readAsString();
      // Multi-MB list: decode off the UI isolate.
      final (blacklist, whitelist) = await compute(_parseLists, cachedJson);
      _blocklist.addAll(blacklist);
      _whitelist.addAll(whitelist);
      AppLogger.d(
        'PhishingDetector',
        'cache loaded: ${blacklist.length} blocked, ${whitelist.length} whitelisted',
      );
    } catch (e) {
      AppLogger.w('PhishingDetector', 'cache parse error: $e');
    }
  }

  Future<void> _refreshInBackground() async {
    final prefs = _prefs;
    if (prefs == null) return;

    // Check cache freshness
    final lastFetchMs = prefs.getInt(_spCacheTimeKey) ?? 0;
    final ageMs = DateTime.now().millisecondsSinceEpoch - lastFetchMs;
    if (lastFetchMs > 0 && ageMs < _cacheTtl.inMilliseconds) {
      AppLogger.d('PhishingDetector', 'cache still fresh, skipping refresh');
      return;
    }

    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 10);

      final request = await client.getUrl(Uri.parse(_remoteUrl));
      final response = await request.close();

      if (response.statusCode != 200) {
        await response.drain<void>(); // consume body to free socket
        client.close();
        AppLogger.w(
          'PhishingDetector',
          'remote returned ${response.statusCode}',
        );
        return;
      }

      final body = await response.transform(utf8.decoder).join();
      client.close();

      // Multi-MB list: decode off the UI isolate.
      final (blacklist, whitelist) = await compute(_parseLists, body);

      _blocklist.addAll(blacklist);
      _whitelist.addAll(whitelist);

      // Persist to file (avoids NSUserDefaults 4 MB limit on iOS)
      final file = await _cacheFile();
      if (file != null) {
        await file.writeAsString(
          jsonEncode({'blacklist': blacklist, 'whitelist': whitelist}),
        );
      }
      await prefs.setInt(
        _spCacheTimeKey,
        DateTime.now().millisecondsSinceEpoch,
      );

      AppLogger.d(
        'PhishingDetector',
        'remote refresh done: ${blacklist.length} blocked, ${whitelist.length} whitelisted',
      );
    } catch (e) {
      // Non-fatal: seed list + cached list continue to protect the user
      AppLogger.w('PhishingDetector', 'background refresh failed: $e');
    }
  }
}

/// Result of [PhishingDetector.checkUrl].
enum PhishingCheckResult {
  /// URL appears safe — allow navigation.
  safe,

  /// URL is on the phishing blocklist — block and warn user.
  phishing,
}

/// Parses the `{blacklist, whitelist}` JSON; top-level so [compute] can run it.
(List<String>, List<String>) _parseLists(String json) {
  final map = jsonDecode(json) as Map<String, dynamic>;
  List<String> strings(Object? v) =>
      v is List ? v.whereType<String>().toList() : <String>[];
  return (strings(map['blacklist']), strings(map['whitelist']));
}
