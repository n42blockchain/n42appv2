import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class ChooseCoinsPage extends ConsumerStatefulWidget {
  const ChooseCoinsPage({super.key});

  @override
  ConsumerState<ChooseCoinsPage> createState() => _ChooseCoinsPageState();
}

class _ChooseCoinsPageState extends ConsumerState<ChooseCoinsPage> {
  final controller = TextEditingController();
  late final List<CoinModel> allList = ref.read(wapBridgeProvider).coinModels;
  late List<CoinModel> mList = allList;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _filter(String text) {
    final keyword = text.trim().toLowerCase();
    setState(() {
      mList = keyword.isEmpty
          ? allList
          : allList.where((e) {
              final config = e.config;
              final symbol = config.miniName.isNotEmpty
                  ? config.miniName
                  : config.coinType;
              return config.name.toLowerCase().contains(keyword) ||
                  symbol.toLowerCase().contains(keyword);
            }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_address_6),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: AppTextField(
                controller: controller,
                hint: s.g_key_address_7,
                prefix: Icon(
                  Icons.search,
                  size: 20,
                  color: AppColorTokens.of(context).textTertiary,
                ),
                onChanged: _filter,
              ),
            ),
            Expanded(
              child: mList.isEmpty
                  ? AppEmptyState(
                      icon: Icons.search_off_rounded,
                      title: s.g_key_132,
                    )
                  : ListView.builder(
                      itemCount: mList.length,
                      itemBuilder: (_, index) => _buildCoinItem(mList[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoinItem(CoinModel model) {
    final config = model.config;
    return WalletRow(
      leading: config.miniName == CoinType.N.name
          ? Image.asset(
              'assets/img/ast.png',
              width: 36,
              height: 36,
              cacheWidth: 108,
            )
          : ImageNetWork(
              imageUrl: config.icon,
              width: 36,
              height: 36,
              placeholder: 'assets/img/list_default.png',
            ),
      title: config.name,
      value: config.miniName,
      trailing: const SizedBox.shrink(),
      onTap: () => Navigator.of(context).pop(model),
    );
  }
}
