Map<String, dynamic>? findSwapAstMarketCoin(
  Iterable<dynamic> rawItems,
  String coin,
) {
  final normalizedCoin = coin.trim().toLowerCase();
  if (normalizedCoin.isEmpty) return null;

  for (final item in rawItems) {
    if (item is! Map) continue;
    final map = Map<String, dynamic>.from(item);
    final itemCoin = map['coin']?.toString().trim().toLowerCase() ?? '';
    if (itemCoin == normalizedCoin) {
      return map;
    }
  }
  return null;
}

double calculateSwapAstConvertedAmount({
  required String value,
  required double fromPrice,
  required double toPrice,
}) {
  final amount = double.tryParse(value);
  if (amount == null || !amount.isFinite || amount <= 0) return 0;
  if (fromPrice <= 0 || toPrice <= 0) return 0;
  return amount * (fromPrice / toPrice);
}

/// Format a converted amount for the editable pay/get fields.
///
/// The old 8-decimal crop turned floating-point noise like
/// `10089.99999999` into a screen-wide number. Precision is capped by
/// magnitude and trailing zeros are removed, so the same value reads as
/// `10090`. No thousands separator is used because these strings are fed
/// back through `double.tryParse` when the user edits either field.
String formatSwapAmount(double value) {
  if (!value.isFinite || value <= 0) return '0';
  final int decimals = value >= 1000
      ? 2
      : value >= 1
      ? 6
      : 8;
  final String fixed = value.toStringAsFixed(decimals);
  if (!fixed.contains('.')) return fixed;
  final String trimmed = fixed
      .replaceAll(RegExp(r'0+$'), '')
      .replaceAll(RegExp(r'\.$'), '');
  return trimmed.isEmpty || trimmed == '-' ? '0' : trimmed;
}
