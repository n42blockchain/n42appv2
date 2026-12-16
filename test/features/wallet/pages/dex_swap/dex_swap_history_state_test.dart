import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/widgets/app_empty_state.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_history.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../../helpers/widget_test_helpers.dart';

/// Injectable API keeps the history page tests offline and deterministic.
class _FakeDexSwapApi extends DexSwapApi {
  _FakeDexSwapApi(this.response);

  final Future<MessageModel> Function(int page, int size) response;

  @override
  Future<MessageModel> getHistory(String uuid, {int page = 1, int size = 20}) =>
      response(page, size);
}

MessageModel _historyResponse() {
  return MessageModel()
    ..data = [
      {
        'order_id': 'o-1',
        'chain': 'ETH',
        'token_in_symbol': 'WETH',
        'token_out_symbol': 'USDT',
        'amount_in': '1',
        'amount_out': '3412.75',
        'source': 'Uniswap',
        'tx_hash': '0x1234567890abcdef1234567890abcdef12345678',
        'status': 2,
        'created_at': 1_696_000_000, // seconds, not milliseconds
      },
    ];
}

Future<void> _pump(
  WidgetTester tester,
  DexSwapApi api, {
  String uuid = 'test-uuid',
}) async {
  await tester.pumpWidget(
    wrapForTest(DexSwapHistory(api: api, uuidForTesting: uuid)),
  );
  // BaseList triggers firstRefresh after the first frame.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty history shows feedback instead of a blank page', (
    tester,
  ) async {
    await _pump(
      tester,
      _FakeDexSwapApi((_, _) async => MessageModel()..data = []),
    );

    expect(find.byType(AppEmptyState), findsOneWidget);
    final context = tester.element(find.byType(AppEmptyState));
    expect(find.text(S.of(context).g_key_132), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('failed history shows error and retry', (tester) async {
    var call = 0;
    final api = _FakeDexSwapApi((_, _) async {
      call++;
      if (call == 1) return MessageModel.error()..data = 'offline';
      return _historyResponse();
    });
    await _pump(tester, api);

    final context = tester.element(find.byType(AppEmptyState));
    expect(find.text(S.of(context).g_audit_activity_error), findsOneWidget);
    expect(find.text(S.of(context).g_key_retry), findsOneWidget);

    await tester.tap(find.text(S.of(context).g_key_retry));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(call, 2, reason: 'Retry must re-request the first page');
    expect(find.textContaining('WETH → USDT'), findsOneWidget);
    expect(find.textContaining('1970'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('history renders a card with amount, status and time', (
    tester,
  ) async {
    await _pump(tester, _FakeDexSwapApi((_, _) async => _historyResponse()));

    expect(find.byType(AppEmptyState), findsNothing);
    expect(find.textContaining('WETH → USDT'), findsOneWidget);
    expect(find.textContaining('+3412.75 USDT'), findsOneWidget);
    expect(find.textContaining('Tx  0x12345678…345678'), findsOneWidget);
    final context = tester.element(find.textContaining('WETH → USDT'));
    expect(find.text(S.of(context).g_key_dex_status_confirmed), findsOneWidget);
    expect(find.textContaining('1970'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('missing uuid shows empty state without calling the API', (
    tester,
  ) async {
    var callCount = 0;
    final api = _FakeDexSwapApi((_, _) async {
      callCount++;
      return _historyResponse();
    });

    await _pump(tester, api, uuid: '');

    expect(callCount, 0, reason: 'no uuid must not fire a doomed request');
    expect(find.byType(AppEmptyState), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
