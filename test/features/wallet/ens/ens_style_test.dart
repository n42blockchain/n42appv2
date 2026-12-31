import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_domain_card.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_chain_config.dart';
import 'package:n42_wallet/features/wallet/services/ens_models.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_price_card.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_registration_steps.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_search_result_view.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  EnsSearchResultView view({
    String query = 'builder',
    EnsAvailabilityResult? result,
    EnsPrice? price,
  }) => EnsSearchResultView(
    searchQuery: query,
    isSearching: false,
    isLoadingPrice: false,
    availabilityResult: result,
    priceInfo: price,
    selectedYears: 1,
    onYearsChanged: (_) {},
    onSuggestionTap: (_) {},
    onRetry: () {},
    onRegisterTap: null,
  );

  testWidgets(
    'search suggestions use AppFilterChip instead of outlined chips',
    (tester) async {
      await tester.pumpWidget(wrapForTest(view(query: 'ab')));

      expect(find.byType(AppFilterChip), findsNWidgets(6));
      expect(find.byType(AppEmptyState), findsOneWidget);
      expect(find.byType(ChoiceChip), findsNothing);
    },
  );

  testWidgets('available result uses AppCard plus AppBadge and year chips', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        view(
          result: EnsAvailabilityResult.available('builder'),
          price: EnsPrice(
            basePrice: 0.01,
            annualPrice: 0.005,
            totalPrice: 0.015,
            years: 1,
            nameLength: 7,
            updatedAt: DateTime(2026, 1, 1),
          ),
        ),
      ),
    );

    expect(find.byType(AppCard), findsWidgets);
    expect(find.byType(AppBadge), findsWidgets);
    expect(find.byType(AppFilterChip), findsNWidgets(4));
    expect(find.byType(FilledButton), findsOneWidget);
  });

  testWidgets('ENS cards and step indicator use AppCard', (tester) async {
    final price = EnsPrice(
      basePrice: 0.01,
      annualPrice: 0.005,
      totalPrice: 0.015,
      years: 1,
      nameLength: 7,
      updatedAt: DateTime(2026, 1, 1),
    );
    final owned = OwnedEns(
      name: 'alice.eth',
      ownerAddress: '0x0000000000000000000000000000000000000001',
      expiresAt: DateTime(2030),
    );

    for (final widget in <Widget>[
      EnsPriceCard(price: price),
      EnsDomainCard(ownedEns: owned, domainChain: EnsChainConfig.defaultChain),
      const EnsRegistrationSteps(currentStep: 0),
    ]) {
      await tester.pumpWidget(wrapForTest(widget));
      expect(find.byType(AppCard), findsOneWidget);
    }
  });

  testWidgets('a failure after the commit marks the third step', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(const EnsRegistrationSteps(currentStep: -1, failedStep: 3)),
    );
    // Commit and wait are done; only registration went wrong.
    expect(find.byIcon(Icons.check), findsNWidgets(2));
    expect(find.byIcon(Icons.close), findsOneWidget);
  });
}
