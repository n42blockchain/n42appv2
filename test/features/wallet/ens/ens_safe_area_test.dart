import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_management_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_purchase_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_renew_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_search_page.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_subdomain_sheet.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';

import '../../../helpers/widget_test_helpers.dart';

class _FailFastHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('Unexpected HTTP in ENS safe-area test');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _FailFastHttpClient();
}

void main() {
  const wallet = '0x0000000000000000000000000000000000000001';
  final owned = OwnedEns(
    name: 'safe-area.eth',
    ownerAddress: wallet,
    expiresAt: DateTime(2036),
  );
  final price = EnsPrice(
    basePrice: 0.01,
    annualPrice: 0.005,
    totalPrice: 0.015,
    years: 1,
    nameLength: 10,
    updatedAt: DateTime(2026),
  );

  setUp(() => HttpOverrides.global = _FailFastHttpOverrides());
  tearDown(() => HttpOverrides.global = null);

  Future<void> expectSafeBody(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(wrapForTest(page));
    await tester.pump(const Duration(milliseconds: 100));
    // widget_test_helpers wraps every child in its own Scaffold; the page's
    // Scaffold is the nested (last) one.
    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>(), reason: '${page.runtimeType} body');
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('ENS Search body is safe-area aware', (tester) async {
    await expectSafeBody(tester, EnsSearchPage(walletAddress: wallet));
  });

  testWidgets('ENS Management body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      EnsManagementPage(ownedEns: owned, walletAddress: wallet),
    );
  });

  testWidgets('ENS Renew body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      EnsRenewPage(ownedEns: owned, walletAddress: wallet),
    );
  });

  testWidgets('ENS Purchase body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      EnsPurchasePage(
        name: 'safe-area',
        walletAddress: wallet,
        years: 1,
        price: price,
      ),
    );
  });

  testWidgets('ENS subdomain sheet is safe-area aware', (tester) async {
    await tester.pumpWidget(
      wrapForTest(
        EnsCreateSubdomainSheet(
          parentName: 'safe-area.eth',
          walletAddress: wallet,
          domainChain: EnsChainConfig.defaultChain,
          ensService: EnsRegistrationServiceProvider.instance,
          onCreated: () {},
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(SafeArea), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
