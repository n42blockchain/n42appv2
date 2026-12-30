import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/address_book_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/models/address_book_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_input_utils.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/choose_coins_page.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class EditAddressPage extends ConsumerStatefulWidget {
  final AddressBookModel info;
  const EditAddressPage({required this.info, super.key});

  @override
  ConsumerState<EditAddressPage> createState() => _EditAddressPageState();
}

class _EditAddressPageState extends ConsumerState<EditAddressPage> {
  final _addressBook = AddressBookApi();
  final addressController = TextEditingController();
  final nameController = TextEditingController();
  final descController = TextEditingController();

  final addressFocusNode = FocusNode();
  final nameFocusNode = FocusNode();
  final descFocusNode = FocusNode();

  late AddressBookModel info;
  String coinName = 'BTC';
  String coinType = 'BTC';
  String coinIcon = '';

  /// True while the save request is in flight (blocks double taps).
  bool _saving = false;

  /// True while the delete request is in flight (blocks double taps).
  bool _busy = false;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    info = widget.info;
    coinName = info.coinName ?? "BTC";
    coinType = info.coinName ?? "BTC";
    coinIcon = info.coinIcon ?? "";
    addressController.text = info.address ?? "";
    nameController.text = info.name ?? "";
    descController.text = info.desc ?? '';
  }

  @override
  void dispose() {
    addressController.dispose();
    nameController.dispose();
    descController.dispose();
    addressFocusNode.dispose();
    nameFocusNode.dispose();
    descFocusNode.dispose();
    super.dispose();
  }

  Future<String?> addressCheck(String addr) async {
    if (addr.isEmpty) {
      setState(() => errorMessage = S.current.g_key_41);
      return null;
    }

    addr = normalizeAddressBookInput(addr);

    final valid = await Trustdart().validateAddress(coinType, addr);
    if (!mounted) return null;
    if (valid) {
      setState(() => errorMessage = "");
      return addr;
    }

    if (coinName == CoinType.ETH.name) {
      final rmm = await ChainDataApi().getEnsResolve(addr);
      if (!mounted) return null;
      if (!rmm.error) {
        setState(() => errorMessage = "");
        return rmm.data;
      }
    }

    setState(() => errorMessage = S.current.g_key_t_50);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(currentUserProvider);
    if (!_addressBook.isOwnerCurrent) {
      return Scaffold(
        appBar: AppBarWidget(text: S.of(context).g_key_108),
        body: AppEmptyState(
          icon: Icons.lock_outline_rounded,
          title: S.of(context).g_key_error_12,
        ),
      );
    }
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_address_4),
      actions: [
        AppButton(label: s.g_key_115, onPressed: _submit),
        AppButton(
          label: s.g_key_113,
          variant: AppButtonVariant.text,
          loading: _busy,
          onPressed: _confirmDelete,
          child: _busy
              ? null
              : Text(
                  s.g_key_113,
                  style: TextStyle(
                    color: AppColorTokens.of(context)
                        .textOnTintOf(AppColorTokens.of(context).danger),
                  ),
                ),
        ),
      ],
      children: [
        WalletRowGroup(
          label: s.g_key_17,
          children: [
            WalletRow(
              leading: SizedBox.square(
                dimension: 36,
                child: coinName == CoinType.N.name
                    ? Image.asset('assets/img/ast.png', cacheWidth: 108)
                    : ImageNetWork(
                        imageUrl: coinIcon,
                        width: 36,
                        height: 36,
                        placeholder: "assets/img/list_default.png",
                      ),
              ),
              title: coinName,
              onTap: _chooseCoin,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space12),
        WalletFormField(
          label: s.g_key_address,
          required: true,
          controller: addressController,
          focusNode: addressFocusNode,
          hint: s.please_input_address,
          error: errorMessage,
          minLines: 1,
          maxLines: 4,
          textInputAction: TextInputAction.next,
          onEditingComplete: nameFocusNode.requestFocus,
          trailing: Row(
            children: [
              WalletFieldAction(
                label: s.g_key_4,
                icon: Icons.qr_code_scanner_rounded,
                onTap: _scan,
              ),
              WalletFieldAction(label: s.g_key_166, onTap: _paste),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.g_key_nft_2,
          required: true,
          controller: nameController,
          focusNode: nameFocusNode,
          textInputAction: TextInputAction.next,
          onEditingComplete: descFocusNode.requestFocus,
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.descO,
          controller: descController,
          focusNode: descFocusNode,
          textInputAction: TextInputAction.done,
          onEditingComplete: descFocusNode.unfocus,
        ),
      ],
    );
  }

  Future<void> _chooseCoin() async {
    final data = await Navigator.push<CoinModel>(
      context,
      MaterialPageRoute(builder: (_) => const ChooseCoinsPage()),
    );
    if (!mounted || data == null) return;
    final selection = addressBookSelectionFromCoinMap(
      Map<String, dynamic>.from(data.coin),
    );
    setState(() {
      coinType = selection.coinType;
      coinName = selection.coinName;
      coinIcon = selection.coinIcon;
    });
  }

  Future<void> _scan() async {
    final data = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => ScanPage()),
    );
    if (!mounted || data == null) return;
    addressController.text = normalizeAddressBookInput(data);
  }

  Future<void> _paste() async {
    final text = await readClipboardText();
    if (!mounted || text == null) return;
    addressController.text = normalizeAddressBookInput(text);
  }

  Future<void> _submit() async {
    if (_saving) return;
    _saving = true;
    try {
      await handlerData();
    } finally {
      _saving = false;
    }
  }

  Future<void> handlerData() async {
    final name = nameController.text.trim();
    final desc = descController.text.trim();
    final address = await addressCheck(addressController.text.trim());
    if (!mounted || address == null) return;

    if (coinName.isEmpty) {
      ToastUtils.show(S.of(context).g_key_address_3);
      return;
    }
    if (address.isEmpty) {
      ToastUtils.show(S.of(context).g_key_address_2);
      return;
    }
    if (name.isEmpty) {
      ToastUtils.show(S.of(context).g_key_address_1);
      return;
    }

    info
      ..coinName = coinName
      ..coinIcon = coinIcon
      ..address = address
      ..name = name
      ..desc = desc;

    try {
      final code = await _addressBook.updateAddressBookItem(info);
      if (!mounted) return;
      if (code != 0) {
        eventBus.fire(EventPublic(EventPublicType.refreshData));
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      AppLogger.w('EditAddressPage', 'update failed: $e');
      _showSaveFailed();
    }
  }

  void _showSaveFailed() {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(S.of(context).g_ui_save_failed)));
  }

  Future<void> _confirmDelete() async {
    if (_busy) return;
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: s.g_key_113,
      message: info.name ?? info.address,
      confirmText: s.g_key_113,
      danger: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      final data = await _addressBook.deleteAddressBookItem(info);
      if (!mounted) return;
      if (data != 0) {
        ToastUtils.show(s.g_key_address_5);
        eventBus.fire(EventPublic(EventPublicType.refreshData));
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      AppLogger.w('EditAddressPage', 'delete failed: $e');
      _showSaveFailed();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
