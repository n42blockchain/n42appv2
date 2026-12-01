// Copyright 2021-2026 N42 Inc. All rights reserved.

/// Status of an on-chain transaction simulation.
enum TxSimStatus { simulating, success, reverted, unavailable }

/// Net effect of a simulated transaction on one of the sender's assets.
class AssetChange {
  const AssetChange({
    required this.asset,
    required this.symbol,
    required this.decimals,
    required this.amount,
    this.tokenId,
  });

  /// `native` for the chain's coin, otherwise the token contract (lowercase).
  final String asset;
  final String symbol;
  final int decimals;

  /// Signed: negative leaves the wallet, positive arrives. For an NFT it is
  /// -1 or +1 and [tokenId] identifies the token.
  final BigInt amount;
  final BigInt? tokenId;

  bool get isNft => tokenId != null;
}

/// Immutable result of a transaction simulation via [TxSimulationService].
class TxSimulationResult {
  final TxSimStatus status;

  /// Human-readable revert reason. Non-null only when [status] is [TxSimStatus.reverted].
  final String? revertReason;

  /// Estimated gas units consumed by the transaction.
  /// Non-null only when [status] is [TxSimStatus.success] and the RPC
  /// successfully returned an `eth_estimateGas` result.
  final BigInt? gasEstimate;

  /// What the sender sends and receives, from `eth_simulateV1` transfer
  /// tracing. Empty when the RPC cannot trace or nothing moves.
  final List<AssetChange> assetChanges;

  const TxSimulationResult._({
    required this.status,
    this.revertReason,
    this.gasEstimate,
    this.assetChanges = const [],
  });

  factory TxSimulationResult.simulating() =>
      const TxSimulationResult._(status: TxSimStatus.simulating);

  factory TxSimulationResult.success({
    BigInt? gasEstimate,
    List<AssetChange> assetChanges = const [],
  }) => TxSimulationResult._(
    status: TxSimStatus.success,
    gasEstimate: gasEstimate,
    assetChanges: assetChanges,
  );

  factory TxSimulationResult.reverted(String? reason) =>
      TxSimulationResult._(status: TxSimStatus.reverted, revertReason: reason);

  factory TxSimulationResult.unavailable() =>
      const TxSimulationResult._(status: TxSimStatus.unavailable);
}
