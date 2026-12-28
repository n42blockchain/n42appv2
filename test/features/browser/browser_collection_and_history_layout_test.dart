import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/features/browser/pages/browser_collection_info.dart';
import 'package:n42_wallet/features/browser/pages/browser_history_page.dart';

import '../../helpers/widget_test_helpers.dart';

Widget _withRightInset(Widget child) {
  return Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        padding: const EdgeInsets.only(right: 60),
      ),
      child: child,
    ),
  );
}

void main() {
  testWidgets('bookmark form fields are single, centered and inside SafeArea', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(466, 678);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final model = BrowserCollectionModel(
      'https://cryptopotato.com/tether-steps-in-as-singapore-police-recover',
      'Tether Steps In as Singapore Police Rec',
      '',
    );

    await tester.pumpWidget(
      wrapForTest(_withRightInset(BrowserCollectionInfo(model))),
    );
    await tester.pumpAndSettle();

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(3));
    final tokens = AppColorTokens.of(tester.element(fields.first));

    for (final finder in [fields.at(0), fields.at(1)]) {
      final field = tester.widget<TextField>(finder);
      final deco = field.decoration!;
      // Every border state must be overridden: the ambient theme's
      // enabledBorder otherwise paints a second outline inside the card.
      expect(deco.enabledBorder, isA<OutlineInputBorder>());
      expect(deco.focusedBorder, isA<OutlineInputBorder>());
      expect(deco.errorBorder, isA<OutlineInputBorder>());
      expect(deco.filled, isTrue);
      expect(deco.fillColor, tokens.bgSurface);
      expect(
        (deco.enabledBorder! as OutlineInputBorder).borderSide.color,
        tokens.brandSubtle,
      );

      final rect = tester.getRect(finder);
      expect(rect.right, lessThanOrEqualTo(466 - 60 + 0.5));

      // Actual text line box sits on the field's vertical center.
      final editable = tester.renderObject<RenderEditable>(
        find.descendant(
          of: finder,
          matching: find.byWidgetPredicate(
            (w) => w.runtimeType.toString() == '_Editable',
          ),
        ),
      );
      final controller = field.controller!;
      final boxes = editable.getBoxesForSelection(
        TextSelection(baseOffset: 0, extentOffset: controller.text.length),
      );
      expect(boxes, isNotEmpty);
      final topLeft = editable.localToGlobal(Offset.zero);
      final textCenter =
          topLeft.dy + (boxes.first.top + boxes.first.bottom) / 2;
      expect(textCenter, closeTo(rect.center.dy, 1.5));
    }

    // Label and field share the same left edge (no nested left stub).
    final nameLabel = find.text('Name');
    expect(nameLabel, findsOneWidget);
    expect(
      tester.getRect(nameLabel).left,
      closeTo(tester.getRect(fields.first).left, 0.5),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('history page respects SafeArea on iPhone Duo', (tester) async {
    tester.view.physicalSize = const Size(466, 678);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      wrapForTest(_withRightInset(const BrowserHistoryPage())),
    );
    await tester.pumpAndSettle();

    final indicator = find.byType(RefreshIndicator);
    expect(indicator, findsOneWidget);
    expect(
      find.ancestor(of: indicator, matching: find.byType(SafeArea)),
      findsOneWidget,
    );
    expect(tester.getRect(indicator).right, lessThanOrEqualTo(466 - 60 + 0.5));
    expect(tester.takeException(), isNull);
  });
}
