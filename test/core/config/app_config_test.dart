// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/config/app_config.dart';

void main() {
  group('AppConfig', () {
    test('group check-in is separate from wallet airdrops', () {
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(AppConfig.checkInRoom(''), isNull);
      expect(AppConfig.checkInRoom('https://example.org'), isNull);
      expect(AppConfig.checkInRoom('!one two'), isNull);
      expect(AppConfig.checkInRoom('!one:server'), '!one:server');
      expect(AppConfig.checkInRoom('!opaque'), '!opaque');
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(AppConfig.pointsAirdropEnabled, isFalse);
      expect(AppConfig.checkInRoom('*'), '*');
      expect(AppConfig.checkInRoom('!one:server'), '!one:server');
    });

    // ── Constants ─────────────────────────────────────────────────────────

    test('walletNameMaxLength is 12', () {
      expect(AppConfig.walletNameMaxLength, 12);
    });

    test('walletPasswordLength is 8', () {
      expect(AppConfig.walletPasswordLength, 8);
    });

    // ── Mining URLs ─────────────────────────────────────────────────────

    group('mining URLs', () {
      test('miningWebSocketUrl is not empty', () {
        expect(AppConfig.miningWebSocketUrl.isNotEmpty, true);
      });

      test('miningRpcUrl is not empty', () {
        expect(AppConfig.miningRpcUrl.isNotEmpty, true);
      });

      test('miningRpcUrl default starts with http', () {
        // Default value is http://5.161.252.59:8545
        expect(AppConfig.miningRpcUrl.startsWith('http'), true);
      });

      test('miningWebSocketUrl default starts with ws', () {
        expect(AppConfig.miningWebSocketUrl.startsWith('ws'), true);
      });
    });

    // ── API URL helpers ─────────────────────────────────────────────────

    group('getApiUrlOnline', () {
      test('returns URL for the selected environment', () {
        final url = AppConfig.getApiUrlOnline('marketHost');
        expect(
          url,
          AppConfig.isOnline
              ? 'https://api.n42.world/market/v1'
              : 'https://5.78.28.90:9398/v1',
        );
      });

      test('returns string for non-map entries', () {
        final url = AppConfig.getApiUrlOnline('ipfsHost');
        expect(url, 'https://api.n42.world');
      });

      test('returns empty string for unknown key', () {
        final url = AppConfig.getApiUrlOnline('nonExistentKey');
        expect(url, '');
      });
    });

    test('ID Hub CAIP-2 chain follows the selected environment', () {
      expect(
        AppConfig.idHubChainCaip2,
        AppConfig.isOnline
            ? AppConfig.idHubMainnetChainCaip2
            : AppConfig.idHubTestnetChainCaip2,
      );
    });

    test('swap entry points are hidden only on iOS', () {
      final previousPlatform = debugDefaultTargetPlatformOverride;
      try {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        expect(AppConfig.swapFeatureEnabled, isFalse);

        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        expect(AppConfig.swapFeatureEnabled, isTrue);
      } finally {
        debugDefaultTargetPlatformOverride = previousPlatform;
      }
    });

    // ── API URL map ──────────────────────────────────────────────────────

    group('apiUrl entries', () {
      test('marketHost test URL uses HTTPS', () {
        final marketHost = AppConfig.apiUrl['marketHost'] as Map;
        expect(
          (marketHost['test'] as String).startsWith('https://'),
          true,
          reason: 'Test market URL should use HTTPS',
        );
      });

      test('all main URLs use HTTPS', () {
        void checkMainUrls(Map<String, dynamic> map, String path) {
          for (final entry in map.entries) {
            if (entry.value is Map) {
              final main = (entry.value as Map)['main'];
              // 空字符串是显式的功能开关（如 idHubHost：留空=功能保持关闭
              // 的优雅降级），只对已配置的 URL 强制 HTTPS。
              if (main is String && main.isNotEmpty) {
                expect(
                  main.startsWith('https://'),
                  true,
                  reason: '$path.${entry.key}.main should use HTTPS: $main',
                );
              }
            } else if (entry.value is String) {
              final url = entry.value as String;
              if (url.startsWith('http')) {
                expect(
                  url.startsWith('https://'),
                  true,
                  reason: '$path.${entry.key} should use HTTPS: $url',
                );
              }
            }
          }
        }

        checkMainUrls(AppConfig.apiUrl, 'apiUrl');
      });
    });

    // ── validateUrlsInDebug ──────────────────────────────────────────────

    group('validateUrlsInDebug', () {
      test('does not throw', () {
        // validateUrlsInDebug only prints warnings, never throws
        expect(() => AppConfig.validateUrlsInDebug(), returnsNormally);
      });
    });

    // ── Environment helpers ──────────────────────────────────────────────

    group('environment helpers', () {
      test('environmentName matches isOnline', () {
        if (AppConfig.isOnline) {
          expect(AppConfig.environmentName, 'Production');
        } else {
          expect(AppConfig.environmentName, 'Development');
        }
      });
    });
  });

  group('initAppConfig', () {
    test('does not throw', () {
      expect(() => initAppConfig(), returnsNormally);
    });
  });
}
