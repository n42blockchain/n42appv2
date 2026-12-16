import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/widgets/app_empty_state.dart';
import 'package:n42_wallet/features/wallet/api/swap_ast_api.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_transactions.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../helpers/widget_test_helpers.dart';

/// Fake order API. The real one needs network + a logged-in uuid; injecting
/// it keeps these tests deterministic while exercising the page state logic.
class _FakeSwapAstApi extends SwapAstApi {
  _FakeSwapAstApi(this.response);

  final Future<MessageModel> Function(int page, int pageSize) response;

  @override
  Future<MessageModel> getNftOrAstOrderList(
    int type,
    String uuid, {
    int page = 1,
    int pageSize = 10,
  }) => response(page, pageSize);
}

MessageModel _ordersResponse() {
  return MessageModel()
    ..data = [
      {
        'id': 1,
        'order_state': 5,
        'order_num': 1000.0,
        'pay_coin': 'USDT',
        'created': 1_696_000_000, // seconds, not milliseconds
      },
    ];
}

Future<void> _pump(
  WidgetTester tester,
  SwapAstApi api, {
  String uuid = 'test-uuid',
}) async {
  await tester.pumpWidget(
    wrapForTest(
      SwapAstTransactions(swapAstApiForTesting: api, uuidForTesting: uuid),
    ),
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
      _FakeSwapAstApi((_, _) async => MessageModel()..data = []),
    );

    expect(find.byType(AppEmptyState), findsOneWidget);
    expect(
      find.text(S.of(tester.element(find.byType(AppEmptyState))).g_key_132),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('failed history shows error and retry', (tester) async {
    await _pump(
      tester,
      _FakeSwapAstApi((_, _) async => MessageModel.error()..data = 'offline'),
    );

    final context = tester.element(find.byType(AppEmptyState));
    expect(find.text(S.of(context).g_audit_activity_error), findsOneWidget);
    expect(find.text(S.of(context).g_key_retry), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('history renders a card with formatted amount and finish badge', (
    tester,
  ) async {
    await _pump(tester, _FakeSwapAstApi((_, _) async => _ordersResponse()));

    expect(find.byType(AppEmptyState), findsNothing);
    // 1000.0 is rendered as "1000" with trailing zero removed.
    expect(find.textContaining('+1000 N'), findsOneWidget);
    expect(find.textContaining('USDT/N'), findsOneWidget);
    // UNIX-seconds timestamp must not render as a 1970 date.
    expect(find.textContaining('1970'), findsNothing);
    final context = tester.element(find.textContaining('+1000 N'));
    expect(find.text(S.of(context).g_swap_key_18), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('missing uuid shows empty state without calling the API', (
    tester,
  ) async {
    var callCount = 0;
    final api = _FakeSwapAstApi((_, _) async {
      callCount++;
      return _ordersResponse();
    });

    await _pump(tester, api, uuid: '');

    expect(callCount, 0, reason: 'no uuid must not fire a doomed request');
    expect(find.byType(AppEmptyState), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
