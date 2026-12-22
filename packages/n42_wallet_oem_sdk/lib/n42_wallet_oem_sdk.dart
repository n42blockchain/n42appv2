/// Public, host-controlled contract for OEM wallet integrations.
///
/// This package deliberately has no Flutter, RPC, or key-management
/// dependency. The host wallet owns signing, storage, and network access.
library n42_wallet_oem_sdk;

enum OemWalletCapability { account, balance, tokenTransfer, receiveQr }

enum OemTransferStatus { submitted, confirmed, failed }

class OemWalletConfig {
  final String clientId;
  final Set<int> allowedChainIds;

  OemWalletConfig({required this.clientId, required Set<int> allowedChainIds})
    : allowedChainIds = Set.unmodifiable(allowedChainIds) {
    if (clientId.trim().isEmpty) {
      throw ArgumentError.value(clientId, 'clientId', 'must not be empty');
    }
    if (this.allowedChainIds.isEmpty ||
        this.allowedChainIds.any((chainId) => chainId <= 0)) {
      throw ArgumentError.value(
        allowedChainIds,
        'allowedChainIds',
        'must contain positive chain IDs',
      );
    }
  }
}

class OemWalletAccount {
  final int chainId;
  final String address;

  const OemWalletAccount({required this.chainId, required this.address});
}

class OemAssetBalance {
  final int chainId;
  final String asset;
  final String amountBaseUnits;
  final int decimals;

  const OemAssetBalance({
    required this.chainId,
    required this.asset,
    required this.amountBaseUnits,
    required this.decimals,
  });
}

class OemTransferRequest {
  final int chainId;
  final String asset;
  final String recipient;
  final String amountBaseUnits;
  final String? memo;

  const OemTransferRequest({
    required this.chainId,
    required this.asset,
    required this.recipient,
    required this.amountBaseUnits,
    this.memo,
  });

  void validate(OemWalletConfig config) {
    if (!config.allowedChainIds.contains(chainId)) {
      throw StateError('Chain $chainId is not allowed for this OEM client');
    }
    if (asset.trim().isEmpty || recipient.trim().isEmpty) {
      throw ArgumentError('Asset and recipient are required');
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(amountBaseUnits) ||
        BigInt.parse(amountBaseUnits) <= BigInt.zero) {
      throw ArgumentError.value(
        amountBaseUnits,
        'amountBaseUnits',
        'must be a positive integer string',
      );
    }
    if (memo != null && memo!.length > 256) {
      throw ArgumentError.value(memo, 'memo', 'must be at most 256 characters');
    }
  }
}

class OemTransferResult {
  final OemTransferStatus status;
  final String? transactionHash;
  final String? failureCode;

  const OemTransferResult({
    required this.status,
    this.transactionHash,
    this.failureCode,
  });
}

abstract interface class OemWalletClient {
  OemWalletConfig get config;
  Set<OemWalletCapability> get capabilities;

  Future<OemWalletAccount> getAccount({required int chainId});

  Future<OemAssetBalance> getBalance({
    required int chainId,
    required String asset,
  });

  Future<OemTransferResult> transfer(OemTransferRequest request);

  String buildReceiveUri({required int chainId, String? asset});
}
