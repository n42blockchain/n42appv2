import 'package:n42_wallet/shared/domain/entities/message_model.dart';

BigInt? parseSolanaBaseUnits(Object? raw) {
  if (raw is! int && raw is! String) return null;
  final text = raw.toString();
  if (!RegExp(r'^[0-9]+$').hasMatch(text)) return null;
  return BigInt.tryParse(text);
}

MessageModel parseIndexedSolanaBalance(
  dynamic response, {
  required bool token,
  required String Function(int) errorMessage,
}) {
  if (response case {'code': int code} when code != 200) {
    return MessageModel.error()..data = errorMessage(code);
  }
  if (response case {'code': 200, 'data': final data}) {
    Object? rawAmount = data;
    if (token) {
      if (data case {
        'error': {'code': 0},
        'result': {'value': {'amount': final amount}},
      }) {
        rawAmount = amount;
      } else {
        return MessageModel.error()
          ..data = switch (data) {
            {'error': {'message': String message}} => message,
            _ => 'Invalid indexed Solana token balance',
          };
      }
    }
    final balance = parseSolanaBaseUnits(rawAmount);
    if (balance != null) return MessageModel()..data = balance;
  }
  return MessageModel.error()..data = 'Invalid indexed Solana balance';
}
