import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/widgets/empty.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/services.dart';

class ChooseCoinsPage extends ConsumerStatefulWidget {
  const ChooseCoinsPage({super.key});

  @override
  ConsumerState<ChooseCoinsPage> createState() => _ChooseCoinsPageState();
}

class _ChooseCoinsPageState extends ConsumerState<ChooseCoinsPage> {
  var selectIndex = -1;
  var isSearch = false;
  final controller = TextEditingController();
  List<CoinModel> mList = [];
  List<CoinModel> allList = [];

  @override
  void initState() {
    super.initState();
    allList = ref.read(wapBridgeProvider).coinModels;
    mList = allList;

    controller.addListener(() {
      if (controller.text.trim().isEmpty) {
        setState(() => mList = allList);
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: isSearch
            ? _buildSearchField()
            : Text(
                S.of(context).g_key_address_6,
                style: AppTypography.headline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
        centerTitle: true,
        backgroundColor: AppColorTokens.of(context).bgBase,
        actions: [
          AppTapArea(
            onTap: () {
              if (isSearch) {
                _searchData(controller.text.trim());
              } else {
                setState(() => isSearch = true);
              }
            },
            tooltip: S.of(context).search,
            child: Icon(Icons.search, size: AppSpacing.space12),
          ),
        ],
      ),
      body: SafeArea(
        child: mList.isEmpty
            ? AppEmptyState(
                icon: Icons.search_off_rounded,
                title: S.of(context).g_key_132,
              )
            : ListView.builder(
                itemCount: mList.length,
                itemBuilder: (_, index) => _buildCoinItem(index),
              ),
      ),
    );
  }

  Widget _buildSearchField() {
    return CupertinoTextField(
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: BorderRadius.circular(AppSpacing.space8),
      ),
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space4,
        horizontal: AppSpacing.space6,
      ),
      style: AppTypography.headline.copyWith(
        fontWeight: FontWeight.w400,
        color: AppColorTokens.of(context).textPrimary,
      ),
      placeholder: S.of(context).g_key_address_7,
      placeholderStyle: AppTypography.headline.copyWith(
        fontWeight: FontWeight.w400,
        color: AppColorTokens.of(context).textTertiary,
      ),
      controller: controller,
      inputFormatters: [LengthLimitingTextInputFormatter(32)],
    );
  }

  Widget _buildCoinItem(int index) {
    final model = mList[index];
    final config = model.config;
    final miniName = config.miniName;

    final isSelected = index == selectIndex;

    // InkWell (not GestureDetector) so the row shows press feedback.
    return InkWell(
      onTap: () {
        setState(() => selectIndex = index);
        Navigator.of(context).pop(model);
      },
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            SizedBox(height: AppSpacing.space6),
            Row(
              children: [
                SizedBox(width: 18.0),
                SizedBox(
                  width: 28.0,
                  height: 28.0,
                  child: miniName == CoinType.N.name
                      ? Image.asset('assets/img/ast.png')
                      : ImageNetWork(
                          imageUrl: config.icon,
                          placeholder: "assets/img/list_default.png",
                        ),
                ),
                SizedBox(width: AppSpacing.space8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      config.name,
                      style: AppTypography.headline.copyWith(
                        fontWeight: FontWeight.w400,
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      miniName,
                      style: AppTypography.headline.copyWith(
                        color: AppColorTokens.of(context).textSubtitle,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                if (isSelected)
                  Icon(
                    Icons.check,
                    size: AppSpacing.space12,
                    color: AppColorTokens.of(context).brand,
                  )
                else
                  SizedBox(width: AppSpacing.space12),
                SizedBox(width: 20.0),
              ],
            ),
            SizedBox(height: AppSpacing.space6),
            Divider(height: 0.5, color: AppColorTokens.of(context).brandSubtle),
          ],
        ),
      ),
    );
  }

  void _searchData(String text) {
    if (text.isEmpty) return;
    final keyword = text.toLowerCase();
    final results = allList.where((e) {
      final config = e.config;
      final name = config.name.toLowerCase();
      final symbol =
          (config.miniName.isNotEmpty ? config.miniName : config.coinType)
              .toLowerCase();
      return name.contains(keyword) || symbol.contains(keyword);
    }).toList();
    if (results.isNotEmpty) {
      setState(() {
        mList = results;
        isSearch = false;
      });
    }
  }
}
