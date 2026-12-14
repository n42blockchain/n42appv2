import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/mining_v1/utils/mining_cache_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('migrates a testnet selection to paused mainnet', () async {
    final sp = SPUtil();
    await sp.setIsMainChainMining(false);
    await sp.setMiningOpen(true);
    await sp.setCurrNodeAddress({
      'ipAddress': 'https://testrpc2.n42.world',
      'socket': 'wss://testws.n42.world',
    });
    final previous = AppConfig.isMainChainMining;
    addTearDown(() => AppConfig.isMainChainMining = previous);
    AppConfig.isMainChainMining = false;

    await MiningCacheUtils.prepareMainnet();

    expect(await sp.getIsMainChainMining(), isTrue);
    expect(await sp.getOpenMining(), isFalse);
    expect(await sp.getCurrNodeAddress(), MiningCacheUtils.mainnetNodes.first);
    expect(AppConfig.isMainChainMining, isTrue);

    // Re-entering V1 respects an explicit decision to mine on mainnet.
    await sp.setMiningOpen(true);
    await MiningCacheUtils.prepareMainnet();
    expect(await sp.getOpenMining(), isTrue);
  });

  for (final (label, rpc, socket) in [
    ('former testnet', 'https://testrpc2.n42.world', 'wss://testws.n42.world'),
    ('mismatched socket', 'https://rpc.n42.world', 'wss://testws.n42.world'),
  ]) {
    test('V1 ignores a cached $label node pair', () async {
      final sp = SPUtil();
      await sp.setCurrNodeAddress({'ipAddress': rpc, 'socket': socket});

      expect(
        await MiningCacheUtils.getCurrentMiningNodeIp(),
        'https://rpc.n42.world',
      );
      expect(
        await MiningCacheUtils.getCurrentSocketUrl(),
        'wss://ws.n42.world',
      );
    });
  }
}
