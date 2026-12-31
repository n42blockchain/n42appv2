import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/design_system/design_system.dart';
import '../data/local_payment_pending_store.dart';

import '../data/local_payment_client.dart';
import 'local_payment_lab_page.dart';
import 'local_packet_lab_page.dart';

/// Explicit developer opt-in. Never exposed by a release build.
class LocalPaymentLabHost extends StatefulWidget {
  const LocalPaymentLabHost({super.key, this.redPackets = false});

  final bool redPackets;

  static const isEnabled =
      !kReleaseMode &&
      bool.fromEnvironment('N42_LOCAL_PAYMENT_LAB', defaultValue: false);

  @override
  State<LocalPaymentLabHost> createState() => _LocalPaymentLabHostState();
}

class _LocalPaymentLabHostState extends State<LocalPaymentLabHost> {
  http.Client? _transport;
  LocalPaymentClient? _client;
  Future<LocalPaymentPendingStore>? _pendingStore;

  @override
  void initState() {
    super.initState();
    if (LocalPaymentLabHost.isEnabled) {
      _transport = http.Client();
      try {
        final endpoint = Uri.parse(
          const String.fromEnvironment(
            'N42_LOCAL_PAYMENT_ENDPOINT',
            defaultValue: 'http://127.0.0.1:8765',
          ),
        );
        _client = LocalPaymentClient(
          endpoint: endpoint,
          transport: _transport!,
          enabled: true,
        );
        _pendingStore = SharedPreferences.getInstance().then(
          (preferences) => LocalPaymentPendingStore(
            preferences: preferences,
            mode: 'localSimulation',
          ),
        );
        // The page reports activation failure; attach an error handler now so
        // an early platform failure is not an unhandled async exception.
        _pendingStore!.ignore();
      } on ArgumentError {
        _transport!.close();
        _transport = null;
      } on FormatException {
        _transport!.close();
        _transport = null;
      }
    }
  }

  @override
  void dispose() {
    _client?.close();
    _transport?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final client = _client;
    if (client == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const SafeArea(
          child: Center(
            child: AppEmptyState(
              icon: Icons.science_outlined,
              title:
                  'Local payment lab is disabled or has an invalid endpoint.',
            ),
          ),
        ),
      );
    }
    return widget.redPackets
        ? LocalPacketLabPage(client: client, pendingStore: _pendingStore!)
        : LocalPaymentLabPage(client: client, pendingStore: _pendingStore!);
  }
}
