// Debug entry point for backend/payment-sandbox/run_local.py only.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:n42_wallet/features/payments/data/local_payment_client.dart';
import 'package:path_provider/path_provider.dart';

class _Faults extends http.BaseClient {
  final _client = http.Client();
  Future<void> Function()? beforeReply;
  bool offline = false;
  bool loseReply = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (offline) throw const SocketException('synthetic offline');
    final response = await _client.send(request);
    final action = beforeReply;
    beforeReply = null;
    if (action != null) await action();
    if (loseReply && request.method == 'POST') {
      await response.stream.drain<void>();
      throw TimeoutException('synthetic receipt loss');
    }
    return response;
  }

  @override
  void close() => _client.close();
}

void _check(bool ok, String step) {
  if (!ok) throw StateError(step);
}

Future<void> main() async {
  if (!kDebugMode) throw StateError('Debug only');
  WidgetsFlutterBinding.ensureInitialized();
  final result = File(
    '${(await getApplicationDocumentsDirectory()).path}/payment-qa.json',
  );
  final transport = _Faults();
  final client = LocalPaymentClient(
    endpoint: Uri.parse('http://127.0.0.1:18976'),
    transport: transport,
    enabled: true,
  )..activateTestAccount('synthetic-test-accounta');
  const asset = 'test-usdc';
  final seed = BigInt.from(100000000);
  final ids = <String>{};
  var total = BigInt.zero;
  final run = DateTime.now().microsecondsSinceEpoch;
  void show(String status) => runApp(
    MaterialApp(
      home: Scaffold(body: Center(child: Text('Local simulation · $status'))),
    ),
  );
  show('running');
  await result.writeAsString(jsonEncode({'run': run, 'running': true}));
  try {
    _check(await client.balance(asset) == seed, 'fresh ledger');
    for (var i = 1; i <= 100; i++) {
      final key = 'qa-$run-$i';
      final amount = BigInt.from(i);
      Future<Map<String, dynamic>> send() => client.transfer(
        recipient: 'b',
        asset: asset,
        amount: amount,
        key: key,
      );
      Future<void> expectAbsent() async {
        try {
          await client.recoverRequest(key);
          throw StateError('unexpected binding');
        } on LocalPaymentException catch (error) {
          if (error.code != 'not_found') rethrow;
        }
      }

      if (i % 4 < 2) {
        transport.offline = i % 4 == 0;
        transport.loseReply = !transport.offline;
        try {
          await send();
          throw StateError('false success');
        } on LocalPaymentException catch (e) {
          _check(e.code == 'transport_error', 'transport failure');
        } finally {
          transport.offline = transport.loseReply = false;
        }
        if (i % 4 == 0) {
          // The injected offline fault stopped this write before transport.
          // A 404 alone would not justify resubmission.
          await expectAbsent();
          await send();
        }
      } else if (i % 4 == 2) {
        final replies = await Future.wait([send(), send()]);
        _check(replies.first['id'] == replies.last['id'], 'duplicate');
      } else {
        // Hold the earlier read until the newer write has completed.
        transport.beforeReply = () async {
          await send();
        };
        await expectAbsent();
      }
      final receipt = (await client.recoverRequest(key)).receipt!;
      final id = receipt['id'] as String;
      _check(ids.add(id), 'operation collision');
      final entry = await client.operation(id);
      for (final record in [entry, receipt]) {
        _check(
          record['recipient'] == 'b' &&
              record['asset'] == asset &&
              record['amount'] == amount.toString(),
          'ledger mismatch',
        );
      }
      total += amount;
      _check(await client.balance(asset) == seed - total, 'debit');
    }
    client.activateTestAccount('synthetic-test-accountb');
    _check(await client.balance(asset) == seed + total, 'credit');
    await result.writeAsString(
      jsonEncode({
        'run': run,
        'passed': true,
        'unique': ids.length,
        'units': total.toString(),
      }),
      flush: true,
    );
    show('100 / 100 passed');
  } catch (error, stack) {
    debugPrint('PAYMENT_QA ${error.runtimeType} $stack');
    await result.writeAsString(
      jsonEncode({
        'run': run,
        'passed': false,
        'unique': ids.length,
        'error': error.runtimeType.toString(),
      }),
      flush: true,
    );
    show('failed');
  } finally {
    client.close();
    transport.close();
  }
}
