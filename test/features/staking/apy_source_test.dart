import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/staking/api/atom_staking_api.dart';
import 'package:n42_wallet/features/staking/api/eth_staking_api.dart';
import 'package:n42_wallet/features/staking/api/sol_staking_api.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/provider/staking_provider.dart';

class _Offline extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      throw const SocketException('offline');
}

void main() {
  final previous = HttpOverrides.current;
  setUp(() => HttpOverrides.global = _Offline());
  tearDown(() => HttpOverrides.global = previous);

  test('a rate that could not be fetched is reported as an error', () async {
    expect((await EthStakingApi().getLidoApy()).error, isTrue);
    expect((await SolStakingApi().getEstimatedApy()).error, isTrue);
    expect((await AtomStakingApi().getInflationAndApy()).error, isTrue);
  });

  test('the stake page provider marks its rate as not live', () async {
    final provider = StakingProvider()
      ..selectProtocol(StakingProtocols.atomNative);
    await provider.loadValidators();
    expect(provider.apyIsLive, isFalse);
  });

  test('earn never advertises a fallback rate', () async {
    final earn = EarnNotifier();
    addTearDown(earn.dispose);
    await earn.refreshApys();
    expect(earn.state.apyUnavailable, {
      StakingChainType.ethereum,
      StakingChainType.solana,
      StakingChainType.cosmos,
    });
    expect(earn.state.bestLiveApy, isNull);
  });

  test('bestLiveApy skips chains without a live rate', () {
    const state = EarnState(
      ethApy: 3.1,
      solApy: 6.2,
      atomApy: 15,
      apyUnavailable: {StakingChainType.cosmos},
    );
    expect(state.bestLiveApy, 6.2);
  });

  StakingPosition position(StakingProtocol protocol) => StakingPosition(
    id: 'p',
    protocol: protocol,
    stakedAmount: BigInt.from(2000000000),
    rewardsEarned: BigInt.zero,
    pendingRewards: BigInt.zero,
    stakedAt: DateTime(2026),
    status: StakingPositionStatus.active,
  );

  test('a position without a price makes the USD total unknown', () {
    final state = EarnState(
      activePositions: [position(StakingProtocols.solNative)],
    );
    expect(state.stakedUsd, isNull);
    expect(state.copyWith(solPriceUsd: 100).stakedUsd, 200);
  });

  test('no positions is a known zero, a failed lookup is not', () {
    expect(const EarnState().stakedUsd, 0);
    expect(const EarnState(positionsIncomplete: true).stakedUsd, isNull);
  });

  test('a failed position lookup is flagged', () async {
    final earn = EarnNotifier();
    addTearDown(earn.dispose);
    await earn.loadPositions(solAddress: 'sol-address');
    expect(earn.state.positionsIncomplete, isTrue);
    expect(earn.state.positionsLoading, isFalse);
  });
}
