/// Public, host-controlled contract for OEM wallet integrations.
///
/// This package deliberately has no Flutter, RPC, or key-management
/// dependency. The host wallet owns signing, storage, and network access.
library n42_wallet_oem_sdk;

const n42OemSdkVersion = '0.2.0';

enum OemWalletCapability { account, balance, tokenTransfer, receiveQr }

enum OemTransferStatus { submitted, confirmed, failed }

enum OemWalletErrorCode {
  notConfigured,
  capabilityUnavailable,
  invalidRequest,
  unauthorizedChain,
  duplicateRequest,
  providerUnavailable,
  rejected,
}

class OemWalletException implements Exception {
  final OemWalletErrorCode code;
  final String message;
  final bool retryable;

  const OemWalletException({
    required this.code,
    required this.message,
    this.retryable = false,
  });

  @override
  String toString() => 'OemWalletException($code, retryable: $retryable)';
}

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
  final String? accountId;

  const OemWalletAccount({
    required this.chainId,
    required this.address,
    this.accountId,
  });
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
  /// A caller-generated stable key. The host must treat it as idempotent.
  final String requestId;
  final int chainId;
  final String asset;
  final String recipient;
  final String amountBaseUnits;
  final String? memo;

  const OemTransferRequest({
    required this.requestId,
    required this.chainId,
    required this.asset,
    required this.recipient,
    required this.amountBaseUnits,
    this.memo,
  });

  void validate(OemWalletConfig config) {
    if (!RegExp(r'^[A-Za-z0-9._-]{8,128}$').hasMatch(requestId)) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'requestId must be 8-128 safe identifier characters',
      );
    }
    if (!config.allowedChainIds.contains(chainId)) {
      throw const OemWalletException(
        code: OemWalletErrorCode.unauthorizedChain,
        message: 'chain is not allowed for this OEM client',
      );
    }
    if (asset.trim().isEmpty || recipient.trim().isEmpty) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'asset and recipient are required',
      );
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(amountBaseUnits) ||
        BigInt.parse(amountBaseUnits) <= BigInt.zero) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'amountBaseUnits must be a positive integer string',
      );
    }
    if (memo != null && memo!.length > 256) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'memo must be at most 256 characters',
      );
    }
  }
}

class OemTransferResult {
  final String requestId;
  final OemTransferStatus status;
  final String? transactionHash;
  final String? failureCode;

  const OemTransferResult({
    required this.requestId,
    required this.status,
    this.transactionHash,
    this.failureCode,
  });
}

abstract interface class OemWalletClient {
  String get sdkVersion => n42OemSdkVersion;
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
