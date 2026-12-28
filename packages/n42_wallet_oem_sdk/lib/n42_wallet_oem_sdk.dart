/// Public, host-controlled contract for OEM wallet integrations.
///
/// This package deliberately has no Flutter, RPC, or key-management
/// dependency. The host wallet owns signing, storage, and network access.
library n42_wallet_oem_sdk;

const n42OemSdkVersion = '0.3.0';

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

  /// Strict native boundary. Never accept authority or approval fields here.
  factory OemTransferRequest.fromJson(
    Map<String, dynamic> json,
    OemWalletConfig config,
  ) {
    const fields = {
      'requestId',
      'chainId',
      'asset',
      'recipient',
      'amountBaseUnits',
      'memo',
    };
    if (json.keys.any((key) => !fields.contains(key)) ||
        json['requestId'] is! String ||
        json['chainId'] is! int ||
        json['asset'] is! String ||
        json['recipient'] is! String ||
        json['amountBaseUnits'] is! String ||
        json['memo'] is! String?) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'Invalid transfer fields',
      );
    }
    final request = OemTransferRequest(
      requestId: json['requestId'] as String,
      chainId: json['chainId'] as int,
      asset: json['asset'] as String,
      recipient: json['recipient'] as String,
      amountBaseUnits: json['amountBaseUnits'] as String,
      memo: json['memo'] as String?,
    );
    request.validateEvm(config);
    return request;
  }

  Map<String, Object> toJson() => {
    'requestId': requestId,
    'chainId': chainId,
    'asset': asset,
    'recipient': recipient,
    'amountBaseUnits': amountBaseUnits,
    if (memo != null) 'memo': memo!,
  };

  /// The host must additionally resolve the approved token and network.
  void validateEvm(OemWalletConfig config) {
    validate(config);
    bool address(String value) =>
        RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(value) &&
        value != '0x0000000000000000000000000000000000000000';
    if (!address(recipient) || (asset != 'native' && !address(asset))) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'Expected EVM recipient and native or token address',
      );
    }
  }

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
    if (!RegExp(r'^[1-9][0-9]{0,77}$').hasMatch(amountBaseUnits) ||
        BigInt.parse(amountBaseUnits).bitLength > 256) {
      throw const OemWalletException(
        code: OemWalletErrorCode.invalidRequest,
        message: 'amountBaseUnits must be a canonical positive uint256 string',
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
