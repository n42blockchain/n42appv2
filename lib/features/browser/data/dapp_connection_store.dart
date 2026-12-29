// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/storage/sp_util.dart';

/// Persists origin → connected addresses for the in-browser EIP-1193 provider.
///
/// Only origins explicitly approved by the user are stored; revoking an origin
/// removes every address granted to it so the next request prompts again.
class DAppConnectionStore {
  DAppConnectionStore({SPUtil? spUtil}) : _sp = spUtil ?? SPUtil();

  final SPUtil _sp;

  Future<Map<String, Set<String>>> load() async {
    final raw = await _sp.getBrowserConnectedDApps();
    return {
      for (final entry in raw.entries)
        entry.key: entry.value.map((address) => address.toLowerCase()).toSet()
          ..removeWhere((address) => address.isEmpty),
    }..removeWhere((_, addresses) => addresses.isEmpty);
  }

  Future<void> save(Map<String, Set<String>> connections) async {
    await _sp.setBrowserConnectedDApps({
      for (final entry in connections.entries)
        if (entry.value.isNotEmpty) entry.key: entry.value.toList(),
    });
  }
}
