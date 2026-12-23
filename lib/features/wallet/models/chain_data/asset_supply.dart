/// Token supply data from chain data provider /token/supply endpoint.
class AssetSupply {
  final String? totalSupply;
  final String? circulatingSupply;

  const AssetSupply({this.totalSupply, this.circulatingSupply});

  factory AssetSupply.fromJson(Map<String, dynamic> json) {
    return AssetSupply(
      totalSupply:
          json['total_supply']?.toString() ?? json['totalSupply']?.toString(),
      circulatingSupply:
          json['circulating_supply']?.toString() ??
          json['circulatingSupply']?.toString(),
    );
  }
}
