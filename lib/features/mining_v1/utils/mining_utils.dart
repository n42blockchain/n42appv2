import 'dart:convert';

import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_provider.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_v1_providers.dart';
import 'package:n42_wallet/features/mining_v1/utils/mining_cache_utils.dart';
import 'package:n42_wallet/features/mining_v1/utils/mining_plugin_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:web3dart/web3dart.dart';

class MiningUtils {
  ///EVM SDK init
  static Future<bool> initEvmSdk({required bool Function() isCurrent}) async {
    try {
      final wap = globalWapAdapter;
      final MiningProvider mp = globalMiningV1;
      final index = mp.walletIndex;
      final wallets = wap.walletInfoLsit;
      if (index < 0 || index >= wallets.length) return false;
      final walletInfo = wallets[index];
      final astMap = walletInfo.coinInfo?[CoinType.N.name];
      if (walletInfo.watchOnly || astMap == null) return false;
      final cachePath = await MiningCacheUtils.getMiningCachePath();
      if (cachePath == null || !isCurrent()) return false;

      final int pathIndex = astMap['pathIndex'] ?? 0;
      final path = getPathWithIndex(
        astMap["baseInfo"]["path"]["legacy"],
        pathIndex,
      );
      final Trustdart trustdart = Trustdart();
      String? privateKey = walletInfo.privateKey;
      final Map<dynamic, dynamic> addressMap = await trustdart.generateAddress(
        CoinType.N.name,
        path,
        'legacy',
        mnemonic: walletInfo.mnemonic ?? "",
        pk: walletInfo.privateKey ?? "",
      );
      if (walletInfo.privateKey == null) {
        privateKey = await trustdart.getPrivateKey(
          walletInfo.mnemonic ?? "",
          CoinType.N.name,
          path,
        );
      }
      final pk = base64Decode(privateKey ?? "");
      final astAddress = addressMap['legacy'];
      final String webSocketUrl = await MiningCacheUtils.getCurrentSocketUrl();
      if (!isCurrent()) return false;
      final data = await MiningPluginUtils.initSetting(
        astAddress,
        cachePath,
        bytesToHex(pk),
        webSocketUrl,
      );
      if (data != null && data["code"] == 0) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  static Future<void> startMining({bool Function()? isCurrent}) async {
    try {
      final openState = await SPUtil().getOpenMining();
      if (!openState || isCurrent?.call() == false) {
        return;
      }
      await MiningPluginUtils.start();
    } catch (err) {
      AppLogger.w('MiningUtils', 'startMining failed: $err');
    }
  }

  /// stop mining work
  static Future<void> stopMining() async {
    try {
      final statusData = await MiningPluginUtils.status();
      if (statusData?["data"] == "started") {
        await MiningPluginUtils.stop();
      }
    } catch (err) {
      AppLogger.w('MiningUtils', 'stopMining failed: $err');
    }
  }

  static Future<bool?> setMainChainMining(bool value) async {
    return SPUtil().setBoolValue(SPkey.mainChainMining.name, value);
  }

  static Future<bool> isMainChainMining() async {
    return AppConfig.isMainChainMining;
  }
}
