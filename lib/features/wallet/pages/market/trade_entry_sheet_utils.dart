import 'package:flutter/services.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_price_format_utils.dart';

bool canDismissTradeEntrySheet(bool isSaving) => !isSaving;

String initialTradeEntryPrice(double currentPrice) {
  if (currentPrice <= 0) return '';
  return formatMarketPriceInput(currentPrice);
}

/// Keeps a decimal number with bounded integer/fraction digits.
///
/// Filters character-by-character instead of rejecting the whole edit. This
/// matters because an IME composing update, a backspace-then-retype sequence,
/// or a stale cursor can otherwise be swallowed or leave the field stuck.
/// Intermediate states such as `1.` and `.5` stay editable, full-width digits
/// are normalized to ASCII, and the cursor is always clamped into range.
class BoundedDecimalInputFormatter extends TextInputFormatter {
  const BoundedDecimalInputFormatter({
    this.maxIntegerDigits = 12,
    this.maxFractionDigits = 8,
  });

  final int maxIntegerDigits;
  final int maxFractionDigits;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) return newValue;

    final buffer = StringBuffer();
    var dots = 0;
    var integerDigits = 0;
    var fractionDigits = 0;
    var cursor = 0;
    final oldCursor = newValue.selection.baseOffset;
    var cursorMapped = false;

    for (var i = 0; i < text.length; i++) {
      var codeUnit = text.codeUnitAt(i);

      // Normalize full-width digits （０-９）to ASCII 0-9.
      if (codeUnit >= 0xFF10 && codeUnit <= 0xFF19) {
        codeUnit = codeUnit - 0xFF10 + 48;
      }

      // Normalize CJK/full-width decimal separators to ASCII '.'. Chinese
      // keyboards emit these (not '.') for the dot key; without this the
      // decimal point silently disappears and the field looks unusable.
      if (codeUnit == 0xFF0E || codeUnit == 0x3002 || codeUnit == 0xFF1A) {
        codeUnit = 46;
      }

      // First decimal point is kept; any further one is dropped.
      if (codeUnit == 46 && dots == 0) {
        buffer.writeCharCode(46);
        dots++;
        if (i < oldCursor && !cursorMapped) {
          cursor = buffer.length;
          cursorMapped = true;
        }
        continue;
      }

      final isDigit = codeUnit >= 48 && codeUnit <= 57;
      if (!isDigit) continue;

      if (dots > 0) {
        if (fractionDigits >= maxFractionDigits) continue;
        fractionDigits++;
      } else {
        if (integerDigits >= maxIntegerDigits) continue;
        integerDigits++;
      }
      buffer.writeCharCode(codeUnit);
      if (i < oldCursor && !cursorMapped) {
        cursor = buffer.length;
        cursorMapped = true;
      }
    }

    final result = buffer.toString();

    // Nothing was filtered and the incoming selection is valid: keep the
    // original value so an IME composing range is preserved untouched.
    if (result == text && newValue.selection.isValid) return newValue;

    if (oldCursor >= text.length) cursor = result.length;
    final safeCursor = cursor.clamp(0, result.length);
    return TextEditingValue(
      text: result,
      selection: TextSelection.collapsed(offset: safeCursor),
      composing: TextRange.empty,
    );
  }
}
