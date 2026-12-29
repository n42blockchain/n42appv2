// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/utils/feature_address_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_search_bar.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_search_result_view.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// ENS 搜索页面
///
/// 搜索 ENS 名称可用性并显示价格信息
class EnsSearchPage extends StatefulWidget {
  /// 当前钱包地址
  final String walletAddress;

  const EnsSearchPage({super.key, required this.walletAddress});

  @override
  State<EnsSearchPage> createState() => _EnsSearchPageState();
}

class _EnsSearchPageState extends State<EnsSearchPage> {
  final EnsRegistrationService _ensService =
      EnsRegistrationServiceProvider.instance;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  Timer? _debounceTimer;
  String _searchQuery = '';
  EnsAvailabilityResult? _availabilityResult;
  EnsPrice? _priceInfo;
  bool _isSearching = false;
  bool _isLoadingPrice = false;
  int _selectedYears = 1;
  int _priceLoadVersion = 0;

  bool get _hasWalletAddress =>
      FeatureAddressUtils.isValidEvmAddress(widget.walletAddress);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _searchFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounceTimer?.cancel();
    final query = value.toLowerCase().trim().replaceFirst(
      RegExp(r'\.eth$'),
      '',
    );
    final valid = _ensService.isValidEnsName(value);
    _priceLoadVersion++;
    setState(() {
      _availabilityResult = null;
      _priceInfo = null;
      _isLoadingPrice = false;
      _isSearching = valid;
      _searchQuery = valid ? query : value;
    });
    if (valid) {
      _debounceTimer = Timer(
        const Duration(milliseconds: 500),
        () => _performSearch(query),
      );
    }
  }

  Future<void> _performSearch(String query) async {
    final version = ++_priceLoadVersion;
    setState(() {
      _isSearching = true;
      _searchQuery = query;
      _availabilityResult = null;
      _priceInfo = null;
    });
    try {
      final result = await _ensService.checkAvailability(query);

      if (mounted && version == _priceLoadVersion && _searchQuery == query) {
        setState(() {
          _isSearching = false;
          _availabilityResult = result;
        });

        if (result.isAvailable) _loadPrice(query);
      }
    } catch (_) {
      if (mounted && version == _priceLoadVersion && _searchQuery == query) {
        setState(() => _isSearching = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).g_key_error_14),
            backgroundColor: AppColorTokens.of(context).danger,
          ),
        );
      }
    }
  }

  Future<void> _loadPrice(String name) async {
    final loadVersion = ++_priceLoadVersion;
    setState(() {
      _priceInfo = null;
      _isLoadingPrice = true;
    });
    try {
      final result = await _ensService.getPrice(name, _selectedYears);

      if (mounted && _searchQuery == name && loadVersion == _priceLoadVersion) {
        setState(() {
          _isLoadingPrice = false;
          if (!result.error &&
              result.data is EnsPrice &&
              (result.data as EnsPrice).baseUnits != null) {
            _priceInfo = result.data;
          }
        });
      }
    } catch (_) {
      if (mounted && _searchQuery == name && loadVersion == _priceLoadVersion) {
        setState(() => _isLoadingPrice = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).g_key_error_14),
            backgroundColor: AppColorTokens.of(context).danger,
          ),
        );
      }
    }
  }

  void _onYearsChanged(int years) {
    setState(() => _selectedYears = years);
    if (_availabilityResult?.isAvailable == true) {
      unawaited(_loadPrice(_searchQuery));
    }
  }

  void _onSuggestionTap(String name) {
    _searchController.text = name;
    _onSearchChanged(name);
  }

  Future<void> _navigateToPurchase() async {
    final name = _ensService.normalizeName(_searchQuery);
    if (!_hasWalletAddress ||
        _availabilityResult?.isAvailable != true ||
        _availabilityResult?.name != name ||
        _isLoadingPrice ||
        _priceInfo?.years != _selectedYears) {
      return;
    }
    final uri = Uri(
      scheme: 'https',
      host: 'app.ens.domains',
      pathSegments: ['register', name],
    );
    await InAppBrowser.open(context, uri.toString());
    if (mounted && _ensService.normalizeName(_searchQuery) == name) {
      await _performSearch(_searchQuery);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_ens_search_title,
        actions: [
          IconButton(
            tooltip: 'app.ens.domains',
            icon: Icon(
              Icons.open_in_new,
              color: AppColorTokens.of(context).brand,
            ),
            onPressed: () =>
                InAppBrowser.open(context, 'https://app.ens.domains/'),
          ),
        ],
      ),
      // Keep the whole body clear of display cutouts (iPhone Duo right inset).
      body: SafeArea(
        child: Column(
          children: [
            EnsSearchBar(
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: _onSearchChanged,
              searchQuery: _searchQuery,
              ensService: _ensService,
            ),
            Expanded(
              child: EnsSearchResultView(
                searchQuery: _searchQuery,
                isSearching: _isSearching,
                isLoadingPrice: _isLoadingPrice,
                availabilityResult: _availabilityResult,
                priceInfo: _priceInfo,
                selectedYears: _selectedYears,
                onYearsChanged: _onYearsChanged,
                onSuggestionTap: _onSuggestionTap,
                onRetry: () => _performSearch(_searchQuery),
                onRegisterTap: _priceInfo != null && _hasWalletAddress
                    ? _navigateToPurchase
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
