// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/services/btc_address_discovery.dart';
import 'package:n42_wallet/features/wallet/services/btc_path_compat.dart';
import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Warns when the wallet's mnemonic holds BTC on addresses this app does not
/// manage, so funds created by another wallet do not look lost.
class BtcOtherAddressesBanner extends StatefulWidget {
  const BtcOtherAddressesBanner({
    required this.coinModel,
    required this.mnemonic,
    super.key,
  });

  final CoinModel coinModel;
  final String mnemonic;

  @override
  State<BtcOtherAddressesBanner> createState() =>
      _BtcOtherAddressesBannerState();
}

class _BtcOtherAddressesBannerState extends State<BtcOtherAddressesBanner> {
  /// Per managed address, once per app session: the scan costs ~40 lookups.
  static final Map<String, Future<List<BtcFoundAddress>>> _cache = {};

  Future<List<BtcFoundAddress>>? _found;

  @override
  void initState() {
    super.initState();
    final cm = widget.coinModel;
    final address = cm.address ?? '';
    final path = cm.config.pathForAddrType(cm.addrType);
    if (address.isEmpty || path == null || widget.mnemonic.isEmpty) return;
    _found = _cache.putIfAbsent(
      '${cm.isTest}:$address',
      () =>
          BtcAddressDiscovery.live(
            mnemonic: widget.mnemonic,
            addrType: cm.addrType,
            isTest: cm.isTest,
          ).scanAll([
            path,
            // Native SegWit: also the other root (this app's former m/84'/1' or
            // standard m/84'/0'), so funds on either are surfaced.
            ?BtcPathCompat.alternateSegwitPath(path),
          ], address),
    );
  }

  @override
  Widget build(BuildContext context) {
    final future = _found;
    if (future == null) return const SizedBox.shrink();
    return FutureBuilder<List<BtcFoundAddress>>(
      future: future,
      builder: (context, snapshot) {
        final found = snapshot.data;
        if (found == null || found.isEmpty) return const SizedBox.shrink();
        final total = found.fold<int>(0, (s, f) => s + f.sats);
        final colors = AppColorTokens.of(context);
        return Container(
          margin: EdgeInsets.all(AppSpacing.space6),
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: colors.bgSurface,
            borderRadius: AppRadius.brMd,
            border: Border.all(color: colors.warning),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, color: colors.warning),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  S
                      .of(context)
                      .g_ui3_btc_other_addresses(
                        bigIntToDecimalString(BigInt.from(total), 8),
                        found.length,
                      ),
                  style: AppTypography.bodySm.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
