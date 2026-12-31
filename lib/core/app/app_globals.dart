// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// Author: Jiang Yiwei

import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:n42_chat/n42_chat.dart';
import 'package:n42_wallet/shared/domain/entities/user_info.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/security/secure_storage.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
// TODO(arch): Extract provider interfaces to shared/ to eliminate layer violation
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/core/di/provider_container.dart' show globalProviderContainer;
import 'package:n42_wallet/shared/domain/entities/wallet_info.dart';

/// Application Globals
///
/// Centralized storage for application-wide state.
///
/// For new code, prefer using Riverpod providers from `core_providers.dart`:
/// - `currentUserProvider` for user info
/// - `themeModeProvider` for theme
/// - `localeProvider` for locale
///
/// This class provides static access for legacy code compatibility.
/// The underlying data is synchronized with Riverpod providers.
class AppGlobals {
  /// Global Navigator Key
  ///
  /// This is the preferred way to access navigation from outside the widget tree.
  /// Use `navigatorKey.currentContext` to get the current context if needed.
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Route Observer for navigation tracking
  static RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

  /// Global BuildContext
  ///
  /// This is a convenience accessor that returns `navigatorKey.currentContext`.
  /// For new code, prefer passing context through the widget tree.
  ///
  /// Usage:
  /// - Access: `AppGlobals.appContext` (may be null if navigator not mounted)
  /// - Set: `AppGlobals.appContext = context;` (sets the backing context)
  static BuildContext get appContext {
    // Try to get context from navigatorKey first
    final navContext = navigatorKey.currentContext;
    if (navContext != null) return navContext;
    // Fallback to manually set context
    if (_appContext != null) return _appContext!;
    throw StateError(
      'AppGlobals.appContext: no BuildContext available. '
      'Ensure the navigator is mounted before accessing appContext.',
    );
  }

  static set appContext(BuildContext context) {
    _appContext = context;
  }

  static BuildContext? _appContext;

  /// Current logged-in user
  static UserInfo? userInfo;

  /// Stable storage namespace for wallet data. Host-authenticated accounts use
  /// their UUID; chat-only accounts use their Matrix user ID so separate
  /// registrations on one device do not share the anonymous wallet.
  static String get walletStorageUuid {
    final hostUuid = userInfo?.uuid?.trim();
    if (hostUuid != null && hostUuid.isNotEmpty) return hostUuid;

    final chatUserId = N42Chat.currentUser?.userId.trim();
    if (chatUserId != null && chatUserId.isNotEmpty) return chatUserId;

    return 'AstranetWallet';
  }

  /// Current active ID (use nextId for thread-safe auto-increment)
  static int _currentId = 0;
  static int get nextId => ++_currentId;

  /// Handle user login
  ///
  /// Sets up user state and initializes related services.
  /// Also syncs the auth token to SecureStorage so both storage paths stay consistent.
  static Future<void> login(UserInfo info) => switchUser(
    info,
    persist: () {
      final secureStorage = SecureStorage();
      final syncTasks = <Future<void>>[];
      if (info.token != null && info.token!.isNotEmpty) {
        syncTasks.add(secureStorage.saveToken(info.token!));
      }
      if (info.uuid != null && info.uuid!.isNotEmpty) {
        syncTasks.add(secureStorage.saveUuid(info.uuid!));
      }
      if (info.email != null && info.email!.isNotEmpty) {
        syncTasks.add(secureStorage.saveEmail(info.email!));
      }
      syncTasks.add(secureStorage.saveUserInfo(info.toJson()));
      return Future.wait(syncTasks);
    },
    publish: () => globalProviderContainer
        .read(currentUserProvider.notifier)
        .setUser(SharedUserInfo.fromLegacyUserInfo(info)),
    isolate: () {
      globalProviderContainer.invalidate(walletListProvider);
      globalProviderContainer.invalidate(selectedWalletIndexProvider);
      globalProviderContainer.invalidate(miningWalletIndexProvider);
      globalWapAdapter.initWallet(shouldInitCoinInfo: true);
      globalWcpInstance.cleanDataLogout();
    },
  );

  /// Same cap as the startup account sync: flutter_secure_storage can block
  /// indefinitely while the Android Keystore is unavailable.
  static const loginStorageTimeout = Duration(seconds: 6);

  /// Switch the in-memory session to [info]. Persistence ([persist], then
  /// [publish]) is best effort and capped by [timeout]; the account isolation
  /// step ([isolate]: provider invalidation, wallet reload and WalletConnect
  /// cleanup) always runs, so a failed or stuck secure-storage write can
  /// never leave the previous account's wallets or sessions active under the
  /// new user. A persistence error is rethrown after isolation; a timeout is
  /// logged, as at startup.
  @visibleForTesting
  static Future<void> switchUser(
    UserInfo info, {
    required Future<void> Function() persist,
    required Future<void> Function() publish,
    required void Function() isolate,
    Duration timeout = loginStorageTimeout,
  }) async {
    userInfo = info;
    Object? error;
    StackTrace? stack;
    for (final step in [persist, publish]) {
      try {
        await step().timeout(timeout);
      } on TimeoutException {
        AppLogger.w('AppGlobals', 'login storage timed out; continuing');
      } catch (e, s) {
        error ??= e;
        stack ??= s;
      }
    }
    isolate();
    if (error != null) Error.throwWithStackTrace(error, stack!);
  }

  /// Handle user logout
  ///
  /// Clears user state from both SharedPreferences and SecureStorage.
  static Future<void> logout() async {
    LocalAnalytics.instance.reset();
    try {
      await SPUtil().saveUserInfo(null);
      await SecureStorage().clearUserData();
      userInfo = null;
      globalProviderContainer.read(currentUserProvider.notifier).clearUser();
      globalProviderContainer.invalidate(walletListProvider);
      globalProviderContainer.invalidate(selectedWalletIndexProvider);
      globalProviderContainer.invalidate(miningWalletIndexProvider);
      globalWapAdapter.initWallet();
      globalWcpInstance.cleanDataLogout();
    } catch (err) {
      AppLogger.w('AppGlobals', 'logout error: $err');
    }
  }

  /// Check if user is logged in
  static bool get isLoggedIn => userInfo != null;

  /// Get current user UUID
  static String? get currentUserUuid => userInfo?.uuid;

  /// Get current user email
  static String? get currentUserEmail => userInfo?.email;

  /// Get current user token
  static String? get currentUserToken => userInfo?.token;
}
