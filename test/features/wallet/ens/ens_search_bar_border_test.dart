// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_search_bar.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets(
    'ENS search bar has one standard border and theme-colored icons',
    (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();
      await tester.pumpWidget(
        wrapForTest(
          EnsSearchBar(
            controller: controller,
            focusNode: focusNode,
            onChanged: (_) {},
            searchQuery: '',
            ensService: EnsRegistrationServiceProvider.instance,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final decoration = tester
          .widget<TextField>(find.byType(TextField))
          .decoration!;
      final context = tester.element(find.byType(TextField));
      final c = AppColorTokens.of(context);
      for (final border in [decoration.border, decoration.enabledBorder]) {
        expect((border! as OutlineInputBorder).borderSide.color, c.border);
      }
      for (final border in [
        decoration.errorBorder,
        decoration.focusedErrorBorder,
      ]) {
        expect((border! as OutlineInputBorder).borderSide.color, c.danger);
      }
      expect(
        (decoration.focusedBorder! as OutlineInputBorder).borderSide.color,
        c.brand,
      );

      // No second, outer border around the field.
      for (final element
          in find
              .ancestor(
                of: find.byType(TextField),
                matching: find.byType(DecoratedBox),
              )
              .evaluate()) {
        final deco = (element.widget as DecoratedBox).decoration;
        if (deco is BoxDecoration) expect(deco.border, isNull);
      }

      expect(
        tester.widget<Icon>(find.byIcon(Icons.search_rounded)).color,
        c.brand,
      );
      expect(
        tester.widget<Icon>(find.byIcon(Icons.close_rounded)).color,
        c.brand,
      );
    },
  );

  testWidgets('ENS search bar keeps a stable border when focused', (
    tester,
  ) async {
    final controller = TextEditingController();
    final focusNode = FocusNode();
    await tester.pumpWidget(
      wrapForTest(
        EnsSearchBar(
          controller: controller,
          focusNode: focusNode,
          onChanged: (_) {},
          searchQuery: '',
          ensService: EnsRegistrationServiceProvider.instance,
        ),
      ),
    );
    await tester.pumpAndSettle();

    focusNode.requestFocus();
    await tester.pump();
    await tester.pumpWidget(
      wrapForTest(
        EnsSearchBar(
          controller: controller,
          focusNode: focusNode,
          onChanged: (_) {},
          searchQuery: 'builder',
          ensService: EnsRegistrationServiceProvider.instance,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final decoration = tester
        .widget<TextField>(find.byType(TextField))
        .decoration!;
    final context = tester.element(find.byType(TextField));
    final c = AppColorTokens.of(context);
    expect(
      (decoration.border! as OutlineInputBorder).borderSide.color,
      c.border,
    );
    expect(
      tester.widget<Icon>(find.byIcon(Icons.search_rounded)).color,
      c.brand,
    );
    expect(
      tester.widget<Icon>(find.byIcon(Icons.close_rounded)).color,
      c.brand,
    );
    expect(tester.takeException(), isNull);
  });
}
