import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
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
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class AddAddressPage extends ConsumerStatefulWidget {
  final String? initialAddress;
  const AddAddressPage({this.initialAddress, super.key});

  @override
  ConsumerState<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends ConsumerState<AddAddressPage> {
  final _addressBook = AddressBookApi();
  final addressController = TextEditingController();
  final nameController = TextEditingController();
  final descController = TextEditingController();

  final addressFocusNode = FocusNode();
  final nameFocusNode = FocusNode();
  final descFocusNode = FocusNode();

  var coinName = 'BTC';
  var coinFullName = "Bitcoin";
  var coinType = 'BTC';
  var coinIcon = '';
  var blockchainType = BlockchainType.Bitcoin.name;

  String errorMessage = "";

  /// True while the save request is in flight (blocks duplicate entries).
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialAddress;
    if (initial != null && initial.isNotEmpty) {
      addressController.text = initial;
    }
    Future.microtask(() async {
      if (!mounted) return;
      final list = ref.read(wapBridgeProvider).coinModels;
      if (list.isEmpty || !mounted) return;
      final selection = addressBookSelectionFromCoinMap(
        Map<String, dynamic>.from(list[0].coin),
      );
      setState(() {
        coinName = selection.coinName;
        coinFullName = selection.coinFullName;
        coinType = selection.coinType;
        coinIcon = selection.coinIcon;
        blockchainType = selection.blockchainType;
      });
    });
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
    String? result;

    if (addr.isEmpty) {
      errorMessage = S.current.g_key_41;
    } else {
      addr = normalizeAddressBookInput(addr);

      if (await Trustdart().validateAddress(coinType, addr)) {
        errorMessage = "";
        result = addr;
      } else if (coinType == CoinType.ETH.name) {
        final rmm = await ChainDataApi().getEnsResolve(addr);
        if (!rmm.error) {
          errorMessage = "";
          result = rmm.data;
        } else {
          errorMessage = S.current.g_key_t_50;
        }
      } else {
        errorMessage = S.current.g_key_t_50;
      }
    }

    if (!mounted) return null;
    setState(() {});
    return result;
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
      appBar: AppBarWidget(text: s.g_key_112),
      actions: [AppButton(label: s.g_key_115, onPressed: handlerData)],
      children: [
        WalletRowGroup(
          label: s.g_key_17,
          children: [
            WalletRow(
              leading: SizedBox.square(
                dimension: 36,
                child: coinType == CoinType.N.name
                    ? Image.asset('assets/img/ast.png', cacheWidth: 108)
                    : ImageNetWork(
                        imageUrl: coinIcon,
                        width: 36,
                        height: 36,
                        placeholder: "assets/img/list_default.png",
                      ),
              ),
              title: '$coinFullName ($coinName)',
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
      coinFullName = selection.coinFullName;
      coinIcon = selection.coinIcon;
      blockchainType = selection.blockchainType;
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

  void handlerData() async {
    if (_saving) return;
    _saving = true;
    try {
      await _save();
    } finally {
      _saving = false;
    }
  }

  Future<void> _save() async {
    final name = nameController.text.trim();
    final desc = descController.text.trim();
    final address = await addressCheck(addressController.text.trim());
    if (!mounted || address == null) return;

    if (coinType.isEmpty) {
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

    AddressBookModel info = AddressBookModel();
    info.coinName = coinName;
    info.coinIcon = coinIcon;
    info.address = address;
    info.name = name;
    info.desc = desc;

    try {
      final code = await _addressBook.saveAddressBookItem(info);
      if (!mounted) return;
      if (code != 0) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      AppLogger.w('AddAddressPage', 'save failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(S.of(context).g_ui_save_failed)));
      }
    }
  }
}
