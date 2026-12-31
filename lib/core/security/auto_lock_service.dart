// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';

/// Coordinates the opt-in "lock when app goes to background" protection.
///
/// Kept as a small notifier pair so the app root and the Security settings
/// page stay in sync without coupling them through Riverpod.
class AutoLockService {
  AutoLockService._();

  static final AutoLockService instance = AutoLockService._();

  /// Whether the user enabled background auto-lock.
  final ValueNotifier<bool> enabled = ValueNotifier<bool>(false);

  /// Whether the app is currently locked and requires biometric unlock.
  final ValueNotifier<bool> locked = ValueNotifier<bool>(false);

  Future<void> load() async {
    enabled.value = await SPUtil().getAutoLockEnabled();
    if (!enabled.value) locked.value = false;
  }

  Future<void> setEnabled(bool value) async {
    await SPUtil().setAutoLockEnabled(value);
    enabled.value = value;
    if (!value) locked.value = false;
  }

  /// Called when the app is sent to the background.
  void onBackground() {
    if (enabled.value && !locked.value) {
      LocalAnalytics.instance.lock();
      locked.value = true;
    }
  }

  void unlock() => locked.value = false;
}
