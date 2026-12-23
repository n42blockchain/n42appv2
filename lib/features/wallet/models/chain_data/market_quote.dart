import 'package:n42_wallet/features/wallet/models/chain_data/parse_helpers.dart';

/// Market information for a coin from chain data provider /market/info endpoint.
class MarketQuote {
  final double? price;
  final double? change24h;
  final double? marketCap;
  final double? volume24h;

  const MarketQuote({
    this.price,
    this.change24h,
    this.marketCap,
    this.volume24h,
  });

  factory MarketQuote.fromJson(Map<String, dynamic> json) {
    return MarketQuote(
      price: toDoubleSafe(json['price'] ?? json['priceUsd']),
      change24h: toDoubleSafe(json['change24h'] ?? json['priceChange24h']),
      marketCap: toDoubleSafe(json['marketCap'] ?? json['market_cap']),
      volume24h: toDoubleSafe(json['volume24h'] ?? json['vol24h']),
    );
  }
}
