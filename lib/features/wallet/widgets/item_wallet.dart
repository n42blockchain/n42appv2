import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/utils/validation/address_validator.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';

class ItemWallet extends StatelessWidget {
  final String iconPath;
  final String fullName;
  final String coinType;
  final String coinAddress;
  final GestureTapCallback? onTap;
  const ItemWallet({
    required this.iconPath,
    required this.coinType,
    required this.coinAddress,
    this.fullName = "",
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) => WalletRow(
    leading: coinType == CoinType.N.name
        ? Image.asset(
            'assets/img/ast.png',
            width: 36,
            height: 36,
            cacheWidth: 108,
          )
        : ImageNetWork(
            imageUrl: iconPath,
            width: 36,
            height: 36,
            placeholder: 'assets/img/list_default.png',
          ),
    title: fullName.isEmpty ? coinType : fullName,
    // Both ends stay visible; the full address is on the next page.
    subtitle: coinAddress.isEmpty
        ? '—'
        : AddressValidator.getAddressPreview(coinAddress),
    value: coinType,
    onTap: onTap,
  );
}
