import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/wallet/data/wallet_activity_repository.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_transactions_item.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';

class WalletActivityPage extends ConsumerWidget {
  const WalletActivityPage({super.key, this.repository});
  final WalletActivityRepository? repository;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(currentUserProvider)?.uuid ?? '';
    return _ActivityView(
      key: ValueKey(userId),
      userId: userId,
      repository: repository,
    );
  }
}

class _ActivityView extends StatefulWidget {
  const _ActivityView({super.key, required this.userId, this.repository});
  final String userId;
  final WalletActivityRepository? repository;

  @override
  State<_ActivityView> createState() => _ActivityViewState();
}

class _ActivityViewState extends State<_ActivityView> {
  late final _repository = widget.repository ?? WalletActivityRepository();
  final _items = <WalletActivity>[];
  bool _loading = false;
  bool _failed = false;
  bool _hasMore = true;
  int? _status;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
  }

  Future<void> _load({bool reset = false}) async {
    if (!reset && (_loading || !_hasMore)) return;
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _failed = false;
      if (reset) {
        _items.clear();
        _hasMore = true;
      }
    });
    try {
      final items = await _repository.load(
        userId: widget.userId,
        offset: _items.length,
        status: _status,
      );
      if (!mounted || generation != _generation) return;
      setState(() {
        _items.addAll(items);
        _hasMore = items.length == 50;
      });
    } catch (_) {
      if (mounted && generation == _generation) setState(() => _failed = true);
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  String _networkLabel(S s, WalletActivity item) =>
      '${item.coin.config.coinType} · '
      '${item.coin.isTest ? s.g_audit_testnet : s.g_audit_mainnet}';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_coin_key_1),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                AppSpacing.space4,
                AppSpacing.space8,
                AppSpacing.space6,
              ),
              child: Text(
                s.g_audit_activity_local,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: Row(
                children: [
                  for (final item in <(int?, String)>[
                    (null, s.g_audit_all),
                    (0, s.g_key_t_2),
                    (1, s.g_key_t_1),
                    (2, s.g_key_t_3),
                  ])
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                        end: AppSpacing.space4,
                      ),
                      child: AppFilterChip(
                        label: item.$2,
                        selected: _status == item.$1,
                        onSelected: (_) {
                          if (_status == item.$1) return;
                          _status = item.$1;
                          _load(reset: true);
                        },
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _load(reset: true),
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(AppSpacing.space8),
                  itemCount: _items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == _items.length) {
                      if (_loading) {
                        return TransactionRowsSkeleton(
                          rows: _items.isEmpty ? 6 : 1,
                        );
                      }
                      if (_failed) {
                        return AppEmptyState(
                          icon: Icons.cloud_off_outlined,
                          title: s.g_audit_activity_error,
                          action: AppButton(
                            label: s.g_key_retry,
                            variant: AppButtonVariant.secondary,
                            expand: false,
                            onPressed: _load,
                          ),
                        );
                      }
                      if (_items.isEmpty) {
                        return AppEmptyState(
                          icon: Icons.receipt_long_outlined,
                          title: _status == null
                              ? s.g_key_132
                              : s.g_key_tx_no_results,
                        );
                      }
                      if (!_hasMore) return const SizedBox.shrink();
                      return AppButton(
                        label: s.g_audit_load_more,
                        variant: AppButtonVariant.text,
                        onPressed: _load,
                      );
                    }
                    final item = _items[index];
                    final network = _networkLabel(s, item);
                    // Consecutive rows of one network share its label.
                    final newGroup =
                        index == 0 ||
                        network != _networkLabel(s, _items[index - 1]);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (newGroup)
                          Padding(
                            padding: EdgeInsets.only(
                              top: index == 0 ? 0 : AppSpacing.space6,
                              bottom: AppSpacing.space4,
                            ),
                            child: Text(
                              network,
                              style: AppTypography.footnote.copyWith(
                                color: AppColorTokens.of(context).textSecondary,
                              ),
                            ),
                          ),
                        WalletChainInfoTransactionsItem(
                          type: item.isBtc ? 0 : 1,
                          transactionModel: item.record,
                          coinModel: item.coin,
                          readOnly: true,
                          onBack: () => _load(reset: true),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
