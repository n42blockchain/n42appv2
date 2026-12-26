import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';

void main() {
  Future<int?> decodeWidth(WidgetTester tester, {double? size}) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: ImageNetWork(
          imageUrl: 'https://example.invalid/a.png',
          width: size,
          height: size,
        ),
      ),
    );
    return tester
        .widget<CachedNetworkImage>(find.byType(CachedNetworkImage))
        .memCacheWidth;
  }

  testWidgets('a 40pt icon decodes at no more than twice its pixels', (
    tester,
  ) async {
    expect(await decodeWidth(tester, size: 40), 240);
  });

  testWidgets('an unsized image never decodes wider than the screen', (
    tester,
  ) async {
    expect(await decodeWidth(tester), 1170);
  });
}
