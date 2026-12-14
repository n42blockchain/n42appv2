import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/market/trade_entry_sheet_utils.dart';

void main() {
  group('trade entry sheet utils', () {
    test('initialTradeEntryPrice preserves tiny prices instead of rounding to zero', () {
      expect(initialTradeEntryPrice(0.00000001234), '0.00000001');
    });

    test(
      'initialTradeEntryPrice returns empty string for non-positive values',
      () {
        expect(initialTradeEntryPrice(0), isEmpty);
        expect(initialTradeEntryPrice(-1), isEmpty);
      },
    );

    test('canDismissTradeEntrySheet blocks dismiss while saving', () {
      expect(canDismissTradeEntrySheet(true), isFalse);
      expect(canDismissTradeEntrySheet(false), isTrue);
    });

    group('BoundedDecimalInputFormatter', () {
      const formatter = BoundedDecimalInputFormatter();

      TextEditingValue format(
        String text, {
        int? cursor,
        TextRange composing = TextRange.empty,
      }) {
        final offset = cursor ?? text.length;
        return formatter.formatEditUpdate(
          TextEditingValue.empty,
          TextEditingValue(
            text: text,
            selection: TextSelection.collapsed(offset: offset),
            composing: composing,
          ),
        );
      }

      test('accepts decimals and intermediate editing states', () {
        expect(format('12.34').text, '12.34');
        expect(format('1.').text, '1.');
        expect(format('.5').text, '.5');
      });

      test('drops extra dots and overlong integer or fraction parts', () {
        expect(format('1.2.3').text, '1.23');
        expect(format('1234567890123').text, '123456789012');
        expect(format('1.123456789').text, '1.12345678');
      });

      test('normalizes full-width digits to ASCII', () {
        expect(format('１２').text, '12');
      });

      test('normalizes CJK decimal separators typed by Chinese keyboards', () {
        expect(format('１．５').text, '1.5'); // full-width dot
        expect(format('1。5').text, '1.5'); // ideographic full stop
        expect(format('1：5').text, '1.5'); // full-width colon
      });

      test('drops non-numeric characters instead of rejecting the edit', () {
        expect(format('12a3').text, '123');
        expect(format('-1').text, '1');
      });

      test('clamps an out-of-range cursor into the filtered text', () {
        final result = format('12a', cursor: 3);
        expect(result.text, '12');
        expect(result.selection.baseOffset, lessThanOrEqualTo(2));
        expect(result.selection.isValid, isTrue);
      });

      test('preserves an IME composing range when nothing is filtered', () {
        final composing = TextRange(start: 0, end: 1);
        final result = format('1', composing: composing);
        expect(result.composing, composing);
        expect(result.text, '1');
      });
    });
  });
}
