// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/features/identity/services/id_hub_scan.dart';
import 'package:n42_wallet/features/wallet/utils/eip681.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_list.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

/// Computes the largest transferable on-chain amount after fees and reserve.
///
/// Returns zero instead of a negative value when the available balance cannot
/// cover fees or reserve requirements.
BigInt maxTransferableAmount({
  required BigInt balance,
  required BigInt fee,
  BigInt? reserve,
}) {
  final spendable = balance - fee - (reserve ?? BigInt.zero);
  return spendable > BigInt.zero ? spendable : BigInt.zero;
}

/// Shows both ends of an address on one line; short values stay whole.
String shortenAddress(String address) => address.length <= 18
    ? address
    : '${address.substring(0, 8)}…${address.substring(address.length - 8)}';

/// Fiat value of [amount], or null when the price or amount is unknown.
String? fiatText(double amount, double coinPrice) {
  if (coinPrice <= 0 || amount <= 0) return null;
  final usd = amount * coinPrice;
  return usd < 0.01 ? '< \$0.01' : '≈ \$${usd.toStringAsFixed(2)}';
}

/// The coin that pays the network fee: the coin itself, or the chain's native
/// coin for a token. Null while the native coin is not loaded.
CoinModel? feeCoinOf(CoinModel coinModel, CoinModel? chainModel) =>
    coinModel.config.isContract ? chainModel : coinModel;

/// Fee amount with its unit. A fee that is not estimated yet shows as "—",
/// never as 0; [allowZero] is for chains where a zero fee is a real answer.
String sendFeeText(
  CoinModel coinModel,
  CoinModel? chainModel,
  BigInt fee, {
  bool allowZero = false,
}) {
  final payer = feeCoinOf(coinModel, chainModel);
  if (payer == null || (fee == BigInt.zero && !allowZero)) return '—';
  final amount = toEther(fee.toString(), payer.config.decimals);
  return '$amount ${coinModel.config.coinType}';
}

/// Fiat value of the network fee, null when the native price is unknown.
String? sendFeeFiat(CoinModel coinModel, CoinModel? chainModel, BigInt fee) {
  final payer = feeCoinOf(coinModel, chainModel);
  if (payer == null) return null;
  return fiatText(
    toEther(fee.toString(), payer.config.decimals).toDouble(),
    payer.coinPrice,
  );
}

/// Scan QR code and fill in address.
Future<void> performScanQR(
  BuildContext context, {
  required TextEditingController controller,
  required ValueChanged<String> onAddress,
}) async {
  final String? scanValue = await Navigator.push<String>(
    context,
    MaterialPageRoute(builder: (_) => ScanPage()),
  );
  if (!context.mounted) return;
  if (scanValue != null) {
    // n42id:// scan-to-sign QR: route to the deep-link pipeline, not the address.
    if (tryHandleIdHubScan(scanValue)) return;
    // M2: 若扫到 EIP-681 支付请求，取其收款地址而非原始 URI。
    final address = Eip681.resolveRecipient(scanValue);
    controller.text = address;
    onAddress(address);
  }
}

/// Paste clipboard content into address field.
Future<void> performPasteAddress(
  BuildContext context, {
  required TextEditingController controller,
  required ValueChanged<String> onAddress,
}) async {
  final cd = await Clipboard.getData(Clipboard.kTextPlain);
  if (!context.mounted) return;
  if (cd?.text != null && cd!.text != 'null') {
    controller.text = cd.text!;
    onAddress(cd.text!);
  }
}

/// Pick an address from the address book.
Future<void> performPickAddress(
  BuildContext context, {
  required String coinType,
  required TextEditingController controller,
  required ValueChanged<String> onAddress,
}) async {
  final address = await Navigator.push<dynamic>(
    context,
    MaterialPageRoute(builder: (_) => AddressBookList(coinName: coinType)),
  );
  if (!context.mounted || address is! String) return;
  controller.text = address;
  onAddress(address);
}

/// Recent address quick-select bar above the address input field.
///
/// Hidden when no history exists. Shows horizontal scrolling [ActionChip]s.
class RecentAddressBar extends StatefulWidget {
  final String coinType;
  final ValueChanged<String> onSelected;
  final Future<List<RecentAddressEntry>> Function(String)? historyLoader;

  const RecentAddressBar({
    required this.coinType,
    required this.onSelected,
    this.historyLoader,
    super.key,
  });

  @override
  State<RecentAddressBar> createState() => _RecentAddressBarState();
}

class _RecentAddressBarState extends State<RecentAddressBar> {
  List<RecentAddressEntry> _entries = [];
  String? _loadedUser;
  int _request = 0;
  bool _failed = false;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant RecentAddressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.coinType != widget.coinType ||
        _loadedUser != RecentAddressService.currentUser) {
      _entries = [];
      _load();
    }
  }

  Future<void> _load() async {
    final request = ++_request;
    final user = RecentAddressService.currentUser;
    final coin = widget.coinType;
    setState(() {
      _loadedUser = user;
      _loading = true;
      _failed = false;
      _entries = [];
    });
    bool current() =>
        mounted &&
        request == _request &&
        user == RecentAddressService.currentUser &&
        coin == widget.coinType;
    try {
      final list =
          await (widget.historyLoader?.call(coin) ??
              RecentAddressService.load(
                coin,
                maxCount: 5,
                reportReadErrors: true,
              ));
      if (current()) setState(() => _entries = list);
    } catch (_) {
      if (current()) setState(() => _failed = true);
    } finally {
      if (current()) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loadedUser != RecentAddressService.currentUser) {
      return const SizedBox.shrink();
    }
    if (_failed || _loading) {
      return TextButton.icon(
        onPressed: _loading ? null : _load,
        icon: Icon(_failed ? Icons.refresh : Icons.history),
        label: Text(
          _failed
              ? '${S.of(context).g_key_5} ${S.of(context).g_key_retry}'
              : S.of(context).g_key_coin_search_recent,
        ),
      );
    }
    if (_entries.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _entries.map((entry) {
            final name = entry.name?.trim() ?? '';
            return Padding(
              padding: EdgeInsets.only(right: AppSpacing.space2),
              child: Tooltip(
                message: entry.address,
                child: ActionChip(
                  label: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 260.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (name.isNotEmpty)
                          Text(name, style: AppTypography.caption),
                        Text(
                          entry.address,
                          style: AppTypography.caption,
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                  onPressed: () {
                    if (_loadedUser == RecentAddressService.currentUser) {
                      widget.onSelected(entry.address);
                    }
                  },
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
