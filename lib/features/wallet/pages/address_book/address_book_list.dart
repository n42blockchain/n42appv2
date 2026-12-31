import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/features/wallet/api/address_book_api.dart';
import 'package:n42_wallet/features/wallet/models/address_book_model.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/add_address_page.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/edit_address_page.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';

part 'address_book_list_item.dart';

String _parseAddressFromQr(String qrData) {
  final colonIdx = qrData.indexOf(':');
  if (colonIdx < 0) return qrData.trim();

  var rest = qrData.substring(colonIdx + 1);
  // TON: ton:transfer/<address>
  if (rest.startsWith('transfer/')) {
    rest = rest.substring('transfer/'.length);
  }
  // 去掉查询参数
  final questionIdx = rest.indexOf('?');
  if (questionIdx >= 0) rest = rest.substring(0, questionIdx);
  return rest.trim();
}

class AddressBookList extends ConsumerStatefulWidget {
  final String coinName;

  const AddressBookList({this.coinName = '', super.key});

  @override
  ConsumerState<AddressBookList> createState() => _AddressBookListState();
}

class _AddressBookListState extends ConsumerState<AddressBookList>
    with _AddressBookListItemMixin {
  final _api = AddressBookApi();
  List<AddressBookModel> _allItems = [];
  List<AddressBookModel> _filteredItems = [];
  bool _loading = true;
  bool _failed = false;
  StreamSubscription? _eventSub;

  final _searchCtrl = TextEditingController();

  @override
  bool get isPickerMode => widget.coinName.isNotEmpty;

  @override
  List<AddressBookModel> get filteredItems => _filteredItems;

  @override
  Future<void> Function(AddressBookModel info) get navigateToEdit =>
      _navigateToEdit;

  @override
  Future<bool> Function(AddressBookModel info) get confirmDelete =>
      _confirmDelete;

  @override
  Future<void> Function(AddressBookModel info) get deleteItem => _deleteItem;

  @override
  void initState() {
    super.initState();
    _eventSub = eventBus.on().listen((event) {
      if (event is EventPublic && event.type == EventPublicType.refreshData) {
        if (mounted) _loadData();
      }
    });
    _searchCtrl.addListener(() {
      if (mounted) setState(() => _applyFilter(_searchCtrl.text));
    });
    _loadData();
  }

  @override
  void dispose() {
    _eventSub?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final items = await _api.getAddressBookList(widget.coinName);
      if (!mounted) return;
      setState(() {
        _allItems = items;
        _loading = false;
        _failed = false;
        _applyFilter(_searchCtrl.text);
      });
    } catch (e) {
      AppLogger.w('AddressBookList', '_loadData error: $e');
      if (!mounted) return;
      setState(() {
        _loading = false;
        _failed = true;
      });
    }
  }

  void _applyFilter(String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) {
      _filteredItems = List.of(_allItems);
      return;
    }
    _filteredItems = _allItems.where((item) {
      return (item.name?.toLowerCase().contains(q) ?? false) ||
          (item.desc?.toLowerCase().contains(q) ?? false) ||
          (item.address?.toLowerCase().contains(q) ?? false) ||
          (item.coinName?.toLowerCase().contains(q) ?? false);
    }).toList();
  }

  Future<void> _scanToAdd() async {
    if (!_api.isOwnerCurrent) return;
    final qrData = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => ScanPage()),
    );
    if (!mounted || !_api.isOwnerCurrent || qrData == null) return;
    final address = _parseAddressFromQr(qrData);
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddAddressPage(initialAddress: address),
      ),
    );
    if (mounted) _loadData();
  }

  Future<void> _navigateToAdd() async {
    if (!_api.isOwnerCurrent) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddAddressPage()),
    );
    if (mounted) _loadData();
  }

  Future<void> _navigateToEdit(AddressBookModel info) async {
    if (!_api.isOwnerCurrent) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditAddressPage(info: info)),
    );
    if (mounted) _loadData();
  }

  Future<bool> _confirmDelete(AddressBookModel info) async {
    final confirm = await AppDialog.confirm(
      context,
      title: S.of(context).g_key_113,
      message: info.name ?? info.address ?? '',
      confirmText: S.of(context).g_key_113,
      cancelText: S.of(context).g_key_79,
      danger: true,
    );
    return confirm;
  }

  Future<void> _deleteItem(AddressBookModel info) async {
    // A dismissed row must leave the list at once; if the delete fails, the
    // reload below brings it back.
    setState(() {
      _allItems = _allItems.where((item) => item != info).toList();
      _applyFilter(_searchCtrl.text);
    });
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !_api.isOwnerCurrent) return;
    try {
      await _api.deleteAddressBookItem(info);
      HapticFeedback.lightImpact();
    } catch (e) {
      AppLogger.w('AddressBookList', '_deleteItem error: $e');
    }
    if (mounted) _loadData();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(currentUserProvider);
    if (!_api.isOwnerCurrent) {
      return Scaffold(
        appBar: AppBarWidget(text: S.of(context).g_key_108),
        body: AppEmptyState(
          icon: Icons.lock_outline_rounded,
          title: S.of(context).g_key_error_12,
        ),
      );
    }
    final s = S.of(context);
    final brand = AppColorTokens.of(context).brand;
    return Scaffold(
      appBar: AppBarWidget(
        text: s.g_key_108,
        actions: [
          AppTapArea(
            onTap: _scanToAdd,
            tooltip: s.g_key_4,
            child: Icon(Icons.qr_code_scanner_outlined, color: brand),
          ),
          AppTapArea(
            onTap: _navigateToAdd,
            tooltip: s.g_key_112,
            child: Icon(Icons.add_circle_outline, color: brand),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (_allItems.isNotEmpty) _buildSearchBar(),
            Expanded(child: _buildBody(s)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(S s) {
    if (_loading) {
      return SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: const WalletRowsSkeleton(count: 6),
      );
    }
    if (_failed && _allItems.isEmpty) {
      return AppEmptyState(
        icon: Icons.error_outline_rounded,
        title: s.g_key_5,
        action: AppButton(
          label: s.g_key_retry,
          expand: false,
          onPressed: _loadData,
        ),
      );
    }
    if (_allItems.isEmpty) {
      return AppEmptyState(
        icon: Icons.contacts_outlined,
        title: s.g_key_132,
        action: AppButton(
          label: s.g_key_112,
          expand: false,
          onPressed: _navigateToAdd,
        ),
      );
    }
    if (_filteredItems.isEmpty) {
      return AppEmptyState(icon: Icons.search_off_rounded, title: s.g_key_132);
    }
    return ListView.builder(
      padding: EdgeInsets.only(bottom: AppSpacing.space8),
      itemCount: _filteredItems.length,
      itemBuilder: buildItem,
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: AppTextField(
        controller: _searchCtrl,
        hint: S.of(context).search,
        prefix: Icon(
          Icons.search,
          size: 20.0,
          color: AppColorTokens.of(context).textTertiary,
        ),
        suffix: _searchCtrl.text.isNotEmpty
            ? IconButton(
                icon: Icon(
                  Icons.clear,
                  size: 18.0,
                  color: AppColorTokens.of(context).textTertiary,
                ),
                onPressed: _searchCtrl.clear,
                tooltip: S.of(context).g_a11y_clear_search,
              )
            : null,
      ),
    );
  }
}
