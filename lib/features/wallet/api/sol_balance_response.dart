BigInt? parseSolanaBaseUnits(Object? raw) {
  if (raw is! int && raw is! String) return null;
  final text = raw.toString();
  if (!RegExp(r'^[0-9]+$').hasMatch(text)) return null;
  return BigInt.tryParse(text);
}
