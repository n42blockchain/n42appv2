import 'package:n42_wallet/features/wallet/models/chain_data/parse_helpers.dart';

/// Token metadata from chain data provider /token/info endpoint.
class AssetMetadata {
  final String name;
  final String symbol;
  final int decimals;
  final String? totalSupply;
  final String? logoUrl;
  final String? contractAddress;

  const AssetMetadata({
    required this.name,
    required this.symbol,
    required this.decimals,
    this.totalSupply,
    this.logoUrl,
    this.contractAddress,
  });

  factory AssetMetadata.fromJson(Map<String, dynamic> json) {
    return AssetMetadata(
      name: (json['name'] ?? json['tokenName'] ?? '').toString(),
      symbol: (json['symbol'] ?? json['tokenSymbol'] ?? '').toString(),
      decimals: toIntSafe(json['decimals'] ?? json['tokenDecimal']) ?? 18,
      totalSupply: (json['totalSupply'] ?? json['total_supply'])?.toString(),
      logoUrl: (json['logoUrl'] ?? json['logo'])?.toString(),
      contractAddress: (json['contractAddress'] ?? json['contract'])
          ?.toString(),
    );
  }
}
