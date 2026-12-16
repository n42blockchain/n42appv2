class DexHistoryModel {
  final String orderId;
  final String chain;
  final String tokenInSymbol;
  final String tokenOutSymbol;
  final String amountIn;
  final String amountOut;
  final String source;
  final String txHash;
  final int status; // 0=quoted 1=committed 2=confirmed 3=failed
  final int createdAt;

  const DexHistoryModel({
    required this.orderId,
    required this.chain,
    required this.tokenInSymbol,
    required this.tokenOutSymbol,
    required this.amountIn,
    required this.amountOut,
    required this.source,
    required this.txHash,
    required this.status,
    required this.createdAt,
  });

  factory DexHistoryModel.fromJson(Map<String, dynamic> json) =>
      DexHistoryModel(
        orderId: _text(json['order_id']),
        chain: _text(json['chain']),
        tokenInSymbol: _text(json['token_in_symbol']),
        tokenOutSymbol: _text(json['token_out_symbol']),
        amountIn: _text(json['amount_in']),
        amountOut: _text(json['amount_out']),
        source: _text(json['source']),
        txHash: _text(json['tx_hash']),
        status: _int(json['status']),
        createdAt: _int(json['created_at']),
      );

  static String _text(Object? value) => value?.toString() ?? '';

  /// The backend may send ints, num or numeric strings; never let one odd
  /// field crash the whole history list.
  static int _int(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  String get statusText {
    switch (status) {
      case 1:
        return 'Pending';
      case 2:
        return 'Confirmed';
      case 3:
        return 'Failed';
      default:
        return 'Quoted';
    }
  }
}
