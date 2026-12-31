import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class ChooseImportCoin extends StatefulWidget {
  final Map<String, dynamic>? selectChain;
  const ChooseImportCoin({this.selectChain, super.key});

  @override
  State<ChooseImportCoin> createState() => _ChooseImportCoinState();
}

class _ChooseImportCoinState extends State<ChooseImportCoin> {
  var selectIndex = -1;
  List<String> keyList = [];
  Map<String, dynamic> mMap = {};
  @override
  void initState() {
    super.initState();
    mMap = allChainUrlMap;
    keyList = mMap.keys.toList();
    if (widget.selectChain != null) {
      selectIndex = keyList.indexWhere((e) {
        if (e == widget.selectChain!['baseInfo']['mKey']) {
          return true;
        }
        return false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_17),
      body: SafeArea(
        child: keyList.isEmpty
            ? AppEmptyState(icon: Icons.link_off_rounded, title: s.g_key_132)
            : ListView.builder(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
                itemCount: keyList.length,
                itemBuilder: (context, index) => _buildItem(context, index),
              ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final Map<String, dynamic> chain = mMap[keyList[index]];
    final config = CoinConfigView(chain['baseInfo']);
    final path = config.pathForAddrType(chain['addrType'] ?? '');
    final selected = index == selectIndex;
    return Semantics(
      selected: selected,
      child: WalletRow(
        leading: ImportChainIcon(config),
        title: config.name,
        subtitle: [config.miniName, ?path].join(' · '),
        trailing: selected
            ? Icon(Icons.check_rounded, color: AppColorTokens.of(context).brand)
            : const SizedBox.shrink(),
        onTap: () {
          setState(() => selectIndex = index);
          Navigator.pop(context, chain);
        },
      ),
    );
  }
}

class ImportChainIcon extends StatelessWidget {
  const ImportChainIcon(this.config, {super.key});

  final CoinConfigView config;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 36,
    child: config.miniName == CoinType.N.name
        ? Image.asset('assets/img/ast.png', cacheWidth: 108)
        : ImageNetWork(
            imageUrl: config.icon,
            width: 36,
            height: 36,
            placeholder: 'assets/img/list_default.png',
          ),
  );
}

/// Row on the import forms that shows the target chain and opens the picker.
class ImportChainRow extends StatelessWidget {
  const ImportChainRow({
    super.key,
    required this.selectChain,
    required this.onChanged,
  });

  final Map<String, dynamic> selectChain;
  final ValueChanged<Map<String, dynamic>> onChanged;

  @override
  Widget build(BuildContext context) {
    final config = CoinConfigView(selectChain['baseInfo']);
    return WalletRowGroup(
      label: S.of(context).g_key_17,
      children: [
        WalletRow(
          leading: ImportChainIcon(config),
          title: config.name,
          subtitle: config.miniName,
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: AppColorTokens.of(context).textTertiary,
          ),
          onTap: () async {
            final chain = await Navigator.push<Map<String, dynamic>>(
              context,
              MaterialPageRoute(
                builder: (_) => ChooseImportCoin(selectChain: selectChain),
              ),
            );
            if (!context.mounted || chain == null) return;
            onChanged(chain);
          },
        ),
      ],
    );
  }
}
