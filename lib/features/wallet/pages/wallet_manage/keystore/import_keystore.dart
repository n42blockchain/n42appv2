import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/keystore/keystore_flow_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/choose_import_coin.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class ImportKeystore extends ConsumerStatefulWidget {
  const ImportKeystore({super.key});

  @override
  ConsumerState<ImportKeystore> createState() => _ImportKeystoreState();
}

class _ImportKeystoreState extends ConsumerState<ImportKeystore> {
  final _keystoreController = TextEditingController();
  final _passwordController = TextEditingController();
  Load load = Load.finish;
  Map<String, dynamic> selectChain = allChainUrlMap[CoinType.N.name];

  @override
  void dispose() {
    _keystoreController.clear();
    _passwordController.clear();
    _keystoreController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pasteFromClipboard() async {
    final text = await readClipboardText();
    if (!mounted || text == null) return;
    _keystoreController.text = text;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final keystoreJson = _keystoreController.text.trim();
    if (keystoreJson.isEmpty) {
      ToastUtils.show(S.of(context).g_key_ex_keystore_18);
      return;
    }
    await createWallet(selectChain, keystoreJson, _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_wallet_m22),
      actions: [
        AppButton(
          label: s.g_key_78,
          loading: load == Load.loading,
          onPressed: _submit,
        ),
      ],
      children: [
        WalletFormField(
          label: s.g_key_keystore_22,
          hint: s.g_key_ex_keystore_17,
          controller: _keystoreController,
          sensitive: true,
          minLines: 6,
          maxLines: 10,
          trailing: WalletFieldAction(
            label: s.g_key_166,
            onTap: _pasteFromClipboard,
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.login_password,
          hint: s.g_key_21,
          secret: true,
          controller: _passwordController,
        ),
        SizedBox(height: AppSpacing.space12),
        ImportChainRow(
          selectChain: selectChain,
          onChanged: (chain) => setState(() => selectChain = chain),
        ),
      ],
    );
  }

  Future<void> createWallet(
    Map<String, dynamic> cInfo,
    String keystoreJson,
    String password,
  ) async {
    var completedWithExit = false;
    final importFailed = S.of(context).g_key_keystore_21;
    try {
      setState(() => load = Load.loading);

      final coinType = resolveSelectedImportCoinType(cInfo);
      final walletInfo = await Trustdart().getWalletInfoWithKeyStore(
        keystoreJson,
        coinType,
        password,
      );
      if (!mounted) return;

      final privateKey = normalizeImportedPrivateKey(
        walletInfo['privateKey']?.toString() ?? '',
      );
      final address = extractImportedWalletAddress(walletInfo);

      if (privateKey.isEmpty || address.isEmpty) {
        ToastUtils.show(S.of(context).g_key_keystore_21);
        return;
      }

      AppLogger.d('ImportKeystore', 'createWallet address: $address');
      final name = cInfo['baseInfo']['coinType'];
      final info = WalletInfo(
        walletName: name,
        password: password,
        walletUuid: ref.read(wapBridgeProvider).userUUID,
        privateKey: privateKey,
        coinInfo: {selectChain['baseInfo']['mKey']: selectChain},
      );
      final res = await ref.read(wapBridgeProvider).addImportWalletInfo(info);
      if (!mounted) return;
      if (res) {
        completedWithExit = true;
        Navigator.of(context).pop(true);
      } else {
        ToastUtils.show(S.of(context).g_key_keystore_19);
      }
    } catch (err) {
      // The error text may quote the keystore, so only its type is logged.
      AppLogger.w('ImportKeystore', 'import failed: ${err.runtimeType}');
      ToastUtils.show(importFailed);
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => load = Load.finish);
      }
    }
  }
}
