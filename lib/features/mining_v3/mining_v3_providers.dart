import 'package:flutter_mining/mobileverify.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/enums/mining_engine_kind.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/storage/secure_preferences.dart';
import 'package:n42_wallet/features/mining_v3/mining_v3_engine.dart';

/// The V3 host outlives its page. Changing versions also cancels a pending
/// start or iOS resume, so no hidden verification starts after leaving V3.
///
/// Not a ChangeNotifierProvider: that one listens for good, and the engine
/// polls the native miner every second as long as anybody listens.
final miningV3EngineProvider = Provider<MiningV3Engine>((ref) {
  final engine = MiningV3Engine(
    api: MethodChannelMobileVerify(),
    store: FlutterSecureStore(),
  );
  ref.onDispose(engine.dispose);
  ref.listen<MiningEngineKind>(miningEngineKindProvider, (_, next) {
    if (next != MiningEngineKind.v3 &&
        (engine.running || engine.pausedForBackground || engine.busy)) {
      engine.stop();
    }
  });
  return engine;
});
