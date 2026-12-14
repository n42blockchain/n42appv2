import 'dart:io';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/mining_v1/api/mining_config.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class MiningCacheUtils {
  static Future<String?> getMiningCachePath() async {
    Directory? tempDir;
    if (Platform.isIOS) {
      tempDir = await getApplicationSupportDirectory();
    } else {
      if (await Permission.storage.status.isGranted) {
        tempDir = await getExternalStorageDirectory();
      } else {
        tempDir = await getApplicationDocumentsDirectory();
      }
    }
    return tempDir?.path;
  }

  static List<Map<String, String>> get mainnetNodes =>
      miningNodeMap['main'] as List<Map<String, String>>;

  static Map<String, String>? _configuredMainnetNode(
    Map<String, dynamic>? stored,
  ) {
    for (final node in mainnetNodes) {
      if (node['ipAddress'] == stored?['ipAddress'] &&
          node['socket'] == stored?['socket']) {
        return node;
      }
    }
    return null;
  }

  /// Pause before migrating a retired or mismatched node to mainnet. The
  /// user can turn mining back on from the V1 settings.
  static Future<void> prepareMainnet() async {
    final sp = SPUtil();
    final selectedMainnet = await sp.getIsMainChainMining();
    final storedNode = await sp.getCurrNodeAddress();
    if (selectedMainnet == false ||
        (storedNode != null && _configuredMainnetNode(storedNode) == null)) {
      await sp.setMiningOpen(false);
      await sp.setCurrNodeAddress(mainnetNodes.first);
      await sp.setIsMainChainMining(true);
    }
    AppConfig.isMainChainMining = true;
  }

  static Future<Map<String, String>> getCurrentMainnetNode() async {
    final stored = await SPUtil().getCurrNodeAddress();
    return _configuredMainnetNode(stored) ?? mainnetNodes.first;
  }

  static Future<String> _getNodeValue(String key) async =>
      (await getCurrentMainnetNode())[key]!;

  /// 获取当前节点IP
  static Future<String> getCurrentMiningNodeIp() async {
    final ip = await _getNodeValue('ipAddress');
    AppLogger.d('MiningCache', 'current mining node address ip: $ip');
    return ip;
  }

  /// 获取当前socket地址
  static Future<String> getCurrentSocketUrl() => _getNodeValue('socket');
}
