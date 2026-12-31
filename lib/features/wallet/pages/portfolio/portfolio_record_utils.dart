import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

CoinRecord? portfolioRecordFromCoinModel(CoinModel item) {
  final hasBalance = item.balance > BigInt.zero || item.balanceDoubleAll() > 0;
  if (!hasBalance) return null;

  final symbol = (item.coin['miniName'] ?? item.coin['coinType'] ?? '')
      .toString();
  if (symbol.isEmpty) return null;

  return CoinRecord(
    symbol: symbol,
    name: (item.coin['name'] ?? symbol).toString(),
    icon: (item.coin['icon'] ?? '').toString(),
    value: item.value > 0 ? item.value : 0.0,
    percentage: item.percentage,
  );
}

List<CoinRecord> sortPortfolioRecordsByValue(Iterable<CoinRecord> records) {
  final list = records.toList();
  list.sort((a, b) => b.value.compareTo(a.value));
  return list;
}

PortfolioSnapshot portfolioSnapshotOf(WalletActionProvider wallet) {
  // DeFi positions are looked up for the first EVM address.
  String? evmAddress;
  for (final CoinModel cm in wallet.coinModels) {
    final addr = cm.address?.toString() ?? '';
    if (addr.startsWith('0x') && addr.length == 42) {
      evmAddress = addr;
      break;
    }
  }
  return PortfolioSnapshot(
    records: sortPortfolioRecordsByValue(
      wallet.coinList
          .whereType<CoinModel>()
          .map(portfolioRecordFromCoinModel)
          .whereType<CoinRecord>(),
    ),
    evmAddress: evmAddress,
  );
}
