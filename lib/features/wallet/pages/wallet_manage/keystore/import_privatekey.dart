import 'dart:convert';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_password.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/keystore/keystore_flow_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/choose_import_coin.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:fast_base58/fast_base58.dart' as fast;
import 'package:crypto/crypto.dart';
import 'package:web3dart/web3dart.dart';

class ImportPrivatekey extends ConsumerStatefulWidget {
  const ImportPrivatekey({super.key});

  @override
  ConsumerState<ImportPrivatekey> createState() => _ImportPrivatekeyState();
}

class _ImportPrivatekeyState extends ConsumerState<ImportPrivatekey> {
  final _keystoreController = TextEditingController();
  Load load = Load.finish;
  String errorMessage = "";
  Map<String, dynamic> selectChain = allChainUrlMap[CoinType.N.name];

  String get _selectedCoinType => resolveSelectedImportCoinType(selectChain);

  void _showError(String message) {
    errorMessage = message;
    setState(() {});
    ToastUtils.show(errorMessage);
  }

  Future<MessageModel> checkPraviteKey(String pk) async {
    final mm = MessageModel();
    final invalidKeyMsg = S.of(context).g_key_210;
    pk = pk.trim();

    MessageModel invalidKey() {
      mm.error = true;
      mm.data = invalidKeyMsg;
      return mm;
    }

    if (pk.length == 66) {
      if (pk.substring(0, 2).toLowerCase() != "0x") return invalidKey();
      if (!Regular().regularHex(pk)) return invalidKey();
    } else if (pk.length == 64) {
      if (!Regular().regularHex(pk)) return invalidKey();
    } else if (pk.length == 51 || pk.length == 52) {
      if (!Regular().regularBase58(pk)) return invalidKey();
      final wifResult = decodeWIF(pk);
      if (wifResult.error) {
        wifResult.data = 'Invalid WIF checksum';
        return wifResult;
      }
      if (!await _verifyPrivateKeyCanGenerateAddress(wifResult.data)) {
        wifResult.error = true;
        wifResult.data = 'Private key cannot generate valid address';
      }
      return wifResult;
    } else {
      if (!Regular().regularBase58(pk)) return invalidKey();
      return decodeBase58(pk);
    }

    if (!await _verifyPrivateKeyCanGenerateAddress(pk)) {
      mm.error = true;
      mm.data = 'Private key cannot generate valid address';
      return mm;
    }

    mm.data = pk;
    return mm;
  }

  Future<bool> _verifyPrivateKeyCanGenerateAddress(String privateKey) async {
    try {
      final rm = await Trustdart().generateAddress(
        _selectedCoinType,
        selectChain['baseInfo']['path'][selectChain['addrType']],
        selectChain['addrType'],
        mnemonic: "",
        pk: privateKey,
        isImport: true,
      );
      final address = rm['legacy'];
      if (address == null || address.toString().isEmpty) return false;
      return await Trustdart().validateAddress(
        _selectedCoinType,
        address.toString(),
      );
    } catch (e) {
      AppLogger.w('ImportPrivateKey', 'verification failed: ${e.runtimeType}');
      return false;
    }
  }

  Uint8List sha256Twice(Uint8List data) {
    final first = sha256.convert(data).bytes;
    final second = sha256.convert(first).bytes;
    return Uint8List.fromList(second);
  }

  MessageModel decodeBase58(String bs58) {
    final mm = MessageModel();
    final decoded = Uint8List.fromList(fast.Base58Decode(bs58));
    mm.data = bytesToHex(decoded);
    return mm;
  }

  MessageModel decodeWIF(String wif) {
    final mm = MessageModel();
    final decoded = Uint8List.fromList(fast.Base58Decode(wif));
    if (decoded.length < 37) return mm..error = true;

    final payload = decoded.sublist(0, decoded.length - 4);
    final checksum = decoded.sublist(decoded.length - 4);
    final calculatedChecksum = sha256Twice(payload).sublist(0, 4);

    if (!listEquals(checksum, calculatedChecksum)) return mm..error = true;
    if (payload[0] != 0x80) return mm..error = true;

    final isCompressed = payload.length == 34 && payload.last == 0x01;
    final privateKey = isCompressed
        ? payload.sublist(1, 33)
        : payload.sublist(1);
    mm.data = bytesToHex(privateKey);
    return mm;
  }

  bool listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  void dispose() {
    _keystoreController.clear();
    _keystoreController.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final text = await readClipboardText();
    if (!mounted || text == null) return;
    _keystoreController.text = text;
  }

  Future<void> _onSubmit() async {
    if (!mounted) return;
    var completedWithExit = false;
    final s = S.of(context);
    final navigator = Navigator.of(context);
    FocusScope.of(context).unfocus();
    setState(() => load = Load.loading);
    try {
      String keystoreJson = _keystoreController.text.trim();
      if (keystoreJson.isEmpty) {
        _showError(s.g_key_210);
        return;
      }
      final mm = await checkPraviteKey(keystoreJson);
      if (!mounted) return;
      if (mm.error) {
        _showError(s.g_key_210);
        return;
      }
      keystoreJson = mm.data;
      final rm = await Trustdart().generateAddress(
        _selectedCoinType,
        selectChain['baseInfo']['path'][selectChain['addrType']],
        selectChain['addrType'],
        mnemonic: "",
        pk: keystoreJson,
        isImport: true,
      );
      if (!mounted) return;
      final address = rm['legacy'];
      if (address is String && address.trim().isNotEmpty) {
        final ksjByte = hexToBytes(keystoreJson);
        final base64Str = base64Encode(ksjByte);
        final walletProvider = ref.read(wapBridgeProvider);
        final beforeWalletCount = walletProvider.walletInfoLsit.length;
        final findWalletInfo = walletProvider.findWallet(pk: base64Str);
        if (findWalletInfo != null) {
          _showError(s.g_key_214(findWalletInfo.walletName ?? ""));
          return;
        }
        final wInfo = WalletInfo(
          walletName: "",
          password: "",
          walletUuid: ref.read(wapBridgeProvider).userUUID,
          mnemonic: "",
          privateKey: base64Str,
          coinInfo: {selectChain['baseInfo']['mKey']: selectChain},
        );
        errorMessage = "";
        setState(() {});
        await navigator.push(
          MaterialPageRoute(
            builder: (_) => CreatePassword(wInfo, createMetod: "PrivateKey"),
          ),
        );
        if (!mounted) return;
        final afterWalletCount = ref
            .read(wapBridgeProvider)
            .walletInfoLsit
            .length;
        if (afterWalletCount > beforeWalletCount) {
          completedWithExit = true;
          navigator.pop(true);
        }
      } else {
        _showError(s.g_key_210);
      }
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => load = Load.finish);
      }
    }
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
          onPressed: _onSubmit,
        ),
      ],
      children: [
        WalletFormField(
          label: s.g_key_209,
          controller: _keystoreController,
          sensitive: true,
          minLines: 4,
          maxLines: 8,
          error: errorMessage,
          trailing: WalletFieldAction(label: s.g_key_166, onTap: _paste),
        ),
        SizedBox(height: AppSpacing.space12),
        ImportChainRow(
          selectChain: selectChain,
          onChanged: (chain) => setState(() => selectChain = chain),
        ),
        SizedBox(height: AppSpacing.space8),
        WalletNotice(s.g_key_wallet_c45, icon: Icons.visibility_off_outlined),
      ],
    );
  }
}
