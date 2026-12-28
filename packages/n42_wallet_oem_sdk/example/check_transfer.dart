import 'dart:convert';
import 'dart:io';

import 'package:n42_wallet_oem_sdk/n42_wallet_oem_sdk.dart';

void main(List<String> paths) {
  if (paths.length != 2) throw ArgumentError('Provide Swift and Kotlin JSON');
  final config = OemWalletConfig(
    clientId: 'n42.example',
    allowedChainIds: {94},
  );
  final requests = paths
      .map(
        (path) => OemTransferRequest.fromJson(
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>,
          config,
        ),
      )
      .toList();
  if (jsonEncode(requests.first) != jsonEncode(requests.last) ||
      requests.first.amountBaseUnits != '9007199254740993') {
    throw StateError('Transfer mismatch');
  }
}
