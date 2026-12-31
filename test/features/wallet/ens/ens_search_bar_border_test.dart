// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_search_bar.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('ENS search bar has no nested input borders', (tester) async {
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
    expect(decoration.border, same(InputBorder.none));
    expect(decoration.enabledBorder, same(InputBorder.none));
    expect(decoration.focusedBorder, same(InputBorder.none));
    expect(decoration.errorBorder, same(InputBorder.none));
    expect(decoration.focusedErrorBorder, same(InputBorder.none));
    expect(decoration.disabledBorder, same(InputBorder.none));

    final fieldBox =
        tester
                .widget<DecoratedBox>(
                  find
                      .ancestor(
                        of: find.byType(TextField),
                        matching: find.byType(DecoratedBox),
                      )
                      .first,
                )
                .decoration
            as BoxDecoration;
    expect(fieldBox.border, isNull);
  });

  testWidgets('ENS search bar stays borderless when focused', (tester) async {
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

    final fieldBox =
        tester
                .widget<DecoratedBox>(
                  find
                      .ancestor(
                        of: find.byType(TextField),
                        matching: find.byType(DecoratedBox),
                      )
                      .first,
                )
                .decoration
            as BoxDecoration;
    expect(fieldBox.border, isNull);
    expect(tester.takeException(), isNull);
  });
}
