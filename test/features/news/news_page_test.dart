import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/news/api/news_api.dart';
import 'package:n42_wallet/features/news/news_page.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  setUp(NewsApi.resetForTest);
  tearDown(NewsApi.resetForTest);

  // flutter_test answers every request with HTTP 400, so no feed is reachable.
  testWidgets('unreachable feeds are an error with a retry, not a blank page', (
    tester,
  ) async {
    await tester.pumpWidget(wrapForTest(const NewsPage()));
    await tester.pumpAndSettle();

    expect(find.text(S.current.g_key_5), findsOneWidget);
    expect(find.text(S.current.g_iap_check_network), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsOneWidget);
    expect(find.text(S.current.g_news_empty), findsNothing);
  });

  testWidgets('unreachable feeds are reported by the API', (tester) async {
    final result = await tester.runAsync(
      () => NewsApi().newsList(skip: 0, limit: 20),
    );
    expect(result!['code'], isNot(200));
  });
}
