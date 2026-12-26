import 'package:web3auth_flutter/input.dart' show UserCancelledException;
import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider;

import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/mpc/mpc_provider.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';

/// MPC 无助记词钱包创建页面
///
/// 用户通过社交登录（Google/Apple/Email）创建钱包，
/// 无需记录或保管助记词和私钥。
class CreateMpcWallet extends ConsumerStatefulWidget {
  const CreateMpcWallet({super.key});

  @override
  ConsumerState<CreateMpcWallet> createState() => _CreateMpcWalletState();
}

class _CreateMpcWalletState extends ConsumerState<CreateMpcWallet> {
  Load _loginLoad = Load.finish;
  String _errorMsg = '';
  MpcLoginType? _selectedType;

  static const _loginOptions = [
    (type: MpcLoginType.google, icon: Icons.g_mobiledata, label: 'Google'),
    (type: MpcLoginType.apple, icon: Icons.apple, label: 'Apple'),
    (type: MpcLoginType.facebook, icon: Icons.facebook, label: 'Facebook'),
    (type: MpcLoginType.email, icon: Icons.email_outlined, label: 'Email'),
    (type: MpcLoginType.phone, icon: Icons.phone_outlined, label: 'Phone'),
    (type: MpcLoginType.twitter, icon: Icons.close, label: 'X (Twitter)'),
    (type: MpcLoginType.discord, icon: Icons.discord, label: 'Discord'),
  ];

  Future<void> _loginWith(MpcLoginType type) async {
    if (_loginLoad == Load.loading) return;
    final wap = ref.read(wapBridgeProvider);
    final owner = wap.userUUID;
    final provider = MpcProviderRegistry.instance.defaultProvider;
    if (provider == null) {
      setState(() => _errorMsg = S.of(context).g_key_error_19);
      return;
    }

    setState(() {
      _loginLoad = Load.loading;
      _selectedType = type;
      _errorMsg = '';
    });

    try {
      if (!provider.isInitialized) {
        await provider.initialize();
      }

      final result = await provider.login(type);

      if (!mounted ||
          wap.userUUID != owner ||
          wap.walletDataOwnerUuid != owner) {
        await provider.logout();
        return;
      }
      // Recover the existing entry instead of adding the same wallet again.
      final existing = wap.walletInfoList.indexWhere(
        (wallet) =>
            wallet.isMpc &&
            wallet.mpcProvider == result.provider &&
            (wallet.coinInfo?['ETH']?['address'] as String?)?.toLowerCase() ==
                result.address.toLowerCase(),
      );
      if (existing >= 0) {
        wap.walletIndex = existing;
        wap.refresh();
        Navigator.of(context).pop(true);
        return;
      }

      // Create wallet info from MPC result
      final walletInfo = WalletInfo(
        walletName: 'MPC Wallet',
        walletUuid: wap.userUUID,
        timestamp: DateTime.now().millisecondsSinceEpoch.toString(),
      );
      walletInfo.isMpc = true;
      walletInfo.mpcProvider = result.provider;
      walletInfo.mpcUserId = result.userId;
      walletInfo.mpcRecoveryFactors = [result.loginHint];

      // MPC wallets: the private key lives in the MPC session,
      // not in local storage. Signing goes through the MpcProvider.
      // We store the EVM address as watchAddress for balance tracking,
      // and mark isMpc=true so the signing layer knows to use MpcProvider.
      walletInfo.coinInfo = {
        'ETH': {'address': result.address},
      };

      await wap.addWalletInfo(walletInfo);

      if (!mounted) return;

      // Success — navigate back to wallet list
      final nav = Navigator.of(context);
      nav.pop(true); // The caller closes the create-wallet menu once.
    } on UserCancelledException {
      // Closing provider authorization is a normal cancellation.
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loginLoad = Load.finish;
        _errorMsg = S.of(context).g_key_error_19;
      });
    } finally {
      if (mounted) setState(() => _loginLoad = Load.finish);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_ui_create_wallet),
      title: s.g_ui_mpc_no_phrase,
      description: s.g_ui_mpc_intro,
      children: [
        if (MpcProviderRegistry.instance.defaultProvider == null) ...[
          WalletNotice(s.g_key_error_19, tone: WalletNoticeTone.warning),
          SizedBox(height: AppSpacing.space6),
        ],
        for (final option in _loginOptions) ...[
          _buildLoginButton(
            type: option.type,
            icon: option.icon,
            // Brand names stay as-is; generic methods are localized.
            label: switch (option.type) {
              MpcLoginType.email => s.login_email,
              MpcLoginType.phone => s.g_ui3_phone,
              _ => option.label,
            },
          ),
          SizedBox(height: AppSpacing.space4),
        ],
        if (_errorMsg.isNotEmpty) ...[
          WalletNotice(_errorMsg, tone: WalletNoticeTone.danger),
          SizedBox(height: AppSpacing.space4),
        ],
        SizedBox(height: AppSpacing.space4),
        WalletNotice(s.g_ui_mpc_security, icon: Icons.shield_outlined),
      ],
    );
  }

  Widget _buildLoginButton({
    required MpcLoginType type,
    required IconData icon,
    required String label,
  }) {
    final c = AppColorTokens.of(context);
    final isLoading = _loginLoad == Load.loading && _selectedType == type;
    final isDisabled =
        _loginLoad == Load.loading ||
        MpcProviderRegistry.instance.defaultProvider == null;

    return OutlinedButton.icon(
      onPressed: isDisabled ? null : () => _loginWith(type),
      icon: isLoading
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon, size: 24),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        side: BorderSide.none,
        backgroundColor: c.bgSurface,
        foregroundColor: c.textPrimary,
        disabledForegroundColor: c.textTertiary,
        iconColor: c.textPrimary,
        disabledIconColor: c.textTertiary,
        textStyle: AppTypography.body,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brLg),
        alignment: AlignmentDirectional.centerStart,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      ),
    );
  }
}
