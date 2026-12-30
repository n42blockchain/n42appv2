import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/features/wallet/models/dex/dex_token_model.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class DexTokenSelect extends StatefulWidget {
  final String chain;
  final DexSwapApi? api;
  const DexTokenSelect({required this.chain, this.api, super.key});

  @override
  State<DexTokenSelect> createState() => _DexTokenSelectState();
}

class _DexTokenSelectState extends State<DexTokenSelect> {
  late final DexSwapApi _api = widget.api ?? DexSwapApi();
  final TextEditingController _searchCtrl = TextEditingController();

  List<DexTokenModel> _all = [];
  List<DexTokenModel> _filtered = [];
  bool _loading = true;
  String _error = '';
  bool _usingFallback = false;

  bool _remoteSearching = false;
  List<DexTokenModel> _remoteResults = [];
  String _remoteError = '';
  int _remoteSearchRequestId = 0;

  @override
  void initState() {
    super.initState();
    _loadTokens();
    _searchCtrl.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<DexTokenModel> _parseTokens(dynamic data) {
    return ((data as List?) ?? [])
        .map((e) => DexTokenModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _loadTokens() async {
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final res = await _api.getTokens(widget.chain);
      if (!mounted) return;
      final fallback = DexFallbackTokens.forChain(widget.chain);
      if (res.error) {
        final reason = res.data?.toString() ?? S.of(context).g_key_5;
        if (fallback.isNotEmpty) {
          _applyFallback(fallback, reason);
          return;
        }
        setState(() {
          _loading = false;
          _error = reason;
        });
        return;
      }
      final list = _parseTokens(res.data);
      if (list.isEmpty && fallback.isNotEmpty) {
        _applyFallback(fallback, 'token service returned an empty list');
        return;
      }
      setState(() {
        _loading = false;
        _usingFallback = false;
        _all = list;
      });
      _onSearch(); // Text typed while the list was loading still applies.
    } catch (e) {
      if (!mounted) return;
      final fallback = DexFallbackTokens.forChain(widget.chain);
      if (fallback.isNotEmpty) {
        _applyFallback(fallback, e.toString());
        return;
      }
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  /// 兜底列表只是「服务不可用时仍能选币」的降级，必须让用户知道看到的不是
  /// 完整列表，同时把被替换掉的原始错误记进日志。
  void _applyFallback(List<DexTokenModel> fallback, String reason) {
    AppLogger.w(
      'DexTokenSelect',
      'falling back to offline tokens on ${widget.chain}: $reason',
    );
    setState(() {
      _loading = false;
      _usingFallback = true;
      _all = fallback;
    });
    _onSearch();
  }

  static final _evmHexRe = RegExp(r'^[0-9a-fA-F]{40}$');
  static final _solBase58Re = RegExp(r'^[1-9A-HJ-NP-Za-km-z]+$');

  bool _isAddressLike(String q) {
    if (q.startsWith('0x') && q.length == 42) {
      return _evmHexRe.hasMatch(q.substring(2));
    }
    if (!q.startsWith('0x') && q.length >= 32 && q.length <= 50) {
      return _solBase58Re.hasMatch(q);
    }
    return false;
  }

  void _onSearch() {
    final raw = _searchCtrl.text.trim();
    final q = raw.toLowerCase();
    _remoteSearchRequestId++;

    final local = q.isEmpty
        ? _all
        : _all
              .where(
                (t) =>
                    t.symbol.toLowerCase().contains(q) ||
                    t.name.toLowerCase().contains(q) ||
                    t.address.toLowerCase().contains(q),
              )
              .toList();

    setState(() {
      _remoteResults = [];
      _remoteError = '';
      _remoteSearching = false;
      _filtered = local;
    });

    if (local.isEmpty && _isAddressLike(raw)) _searchByAddress(raw);
  }

  Future<void> _searchByAddress(String address) async {
    final requestId = ++_remoteSearchRequestId;
    if (!mounted) return;
    setState(() => _remoteSearching = true);
    try {
      final res = await _api.getTokens(widget.chain, q: address);
      if (!mounted ||
          requestId != _remoteSearchRequestId ||
          _searchCtrl.text.trim() != address) {
        return;
      }
      if (res.error) {
        setState(() {
          _remoteSearching = false;
          _remoteError = S.of(context).g_ui3_search_failed;
        });
        return;
      }
      final results = _parseTokens(res.data);
      setState(() {
        _remoteSearching = false;
        _remoteResults = results;
        if (results.isEmpty) {
          _remoteError = S.of(context).g_key_dex_no_tokens_found;
        }
      });
    } catch (_) {
      if (!mounted ||
          requestId != _remoteSearchRequestId ||
          _searchCtrl.text.trim() != address) {
        return;
      }
      setState(() {
        _remoteSearching = false;
        _remoteError = S.of(context).g_ui3_search_failed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_9),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space4,
            ),
            child: AppTextField(
              controller: _searchCtrl,
              hint: S.of(context).g_key_dex_search_hint,
              prefix: Icon(
                Icons.search,
                color: AppColorTokens.of(context).textSubtitle,
              ),
              suffix: _searchCtrl.text.isNotEmpty
                  ? IconButton(
                      tooltip: MaterialLocalizations.of(context)
                          .clearButtonTooltip,
                      icon: Icon(
                        Icons.clear,
                        color: AppColorTokens.of(context).textSubtitle,
                      ),
                      onPressed: _searchCtrl.clear,
                    )
                  : null,
            ),
          ),
          if (_usingFallback) _buildFallbackBanner(),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildFallbackBanner() {
    final colors = AppColorTokens.of(context);
    final warning = colors.textOnTintOf(colors.warning);
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        children: [
          Icon(Icons.cloud_off_rounded, size: 18, color: warning),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              S.of(context).g_key_dex_tokens_offline,
              style: AppTypography.footnote.copyWith(color: warning),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading || _remoteSearching) {
      return const _TokenListSkeleton();
    }
    if (_error.isNotEmpty) {
      return AppEmptyState(
        icon: Icons.error_outline,
        title: _error,
        action: AppButton(
          label: S.of(context).g_key_aa_retry,
          onPressed: _loadTokens,
          expand: false,
        ),
      );
    }
    if (_filtered.isNotEmpty) return _buildList(_filtered);
    if (_remoteResults.isNotEmpty) return _buildList(_remoteResults);

    final message = _remoteError.isNotEmpty
        ? _remoteError
        : _searchCtrl.text.isEmpty
        ? S.of(context).g_key_dex_no_tokens
        : S.of(context).g_key_dex_no_tokens_found;
    return AppEmptyState(icon: Icons.search_off_outlined, title: message);
  }

  Widget _buildList(List<DexTokenModel> tokens) {
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      itemCount: tokens.length,
      separatorBuilder: (_, _) => Divider(
        height: 0.5,
        indent: 36 + AppSpacing.space6,
        color: AppColorTokens.of(context).border,
      ),
      itemBuilder: (context, index) {
        final token = tokens[index];
        return InkWell(
          onTap: () => Navigator.pop(context, token),
          // Minimum (not fixed) height: two text lines grow at 130%.
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Row(
              children: [
                ClipOval(
                  child: ImageNetWork(
                    imageUrl: token.logoUri,
                    width: 36,
                    height: 36,
                    placeholder: 'assets/img/list_default.png',
                  ),
                ),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        token.symbol,
                        style: AppTypography.body.copyWith(
                          color: mainText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        token.name,
                        style: AppTypography.footnote.copyWith(
                          color: subtitleText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Text(
                  _shortenAddress(token.address),
                  style: AppTypography.footnote.copyWith(color: subtitleText),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _shortenAddress(String address) {
    if (address.length <= 10) return address;
    return '${address.substring(0, 6)}…${address.substring(address.length - 4)}';
  }
}

/// Rows shaped like the token list while it loads.
class _TokenListSkeleton extends StatelessWidget {
  const _TokenListSkeleton();

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        children: [
          for (var i = 0; i < 6; i++)
            SizedBox(
              height: 64,
              child: Row(
                children: [
                  CircleAvatar(radius: 18, backgroundColor: color),
                  SizedBox(width: AppSpacing.space6),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bar(64),
                      SizedBox(height: AppSpacing.space4),
                      bar(120),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
