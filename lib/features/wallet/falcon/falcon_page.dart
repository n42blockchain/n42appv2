import 'dart:convert';

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:wallet/wallet.dart' show EthereumAddress;
import 'package:web3dart/web3dart.dart' show bytesToHex, keccak256;

import 'falcon_crypto.dart';
import 'falcon_exchange.dart';
import 'falcon_network.dart';
import 'falcon_transaction.dart';
import 'falcon_vault.dart';

/// Independent, offline Falcon account. Never routes a PQ signature through EVM.
class FalconPage extends StatefulWidget {
  const FalconPage({
    super.key,
    required this.walletScope,
    required this.isOwnerCurrent,
    this.vaultFactory,
  });
  final String walletScope;
  final FalconVault Function(String scope)? vaultFactory;
  final bool Function() isOwnerCurrent;
  @override
  State<FalconPage> createState() => _FalconPageState();
}

class _FalconPageState extends State<FalconPage> {
  FalconVault? vault;
  Uint8List? publicKey;
  String? status;
  bool backupVerified = false;
  bool libraryUnavailable = false;
  bool busy = false;
  bool showAlternate = false;
  final fields = <String, TextEditingController>{
    for (final entry in {
      'rpc': 'https://rpc.n42.world',
      'rpc2': '',
      'chainId': '94',
      'recipient': '',
      'valueWei': '',
      'nonce': '',
      'gas': '',
      'tipCap': '',
      'feeCap': '',
      'backupPassword': '',
      'backupBlob': '',
      'proofSender': '',
      'challenge': '',
      'signedInput': '',
    }.entries)
      entry.key: TextEditingController(text: entry.value),
  };
  String? output;
  ({String token, String sender, BigInt chain, Stopwatch age})? issued;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      vault =
          widget.vaultFactory?.call(widget.walletScope) ??
          FalconVault(FalconCrypto.mobile(), widget.walletScope);
      await _refreshAccount();
    } catch (_) {
      // Localized at build time: this can run before initState completes.
      if (mounted) setState(() => libraryUnavailable = true);
    }
  }

  Future<void> _refreshAccount() async {
    final key = await vault!.publicKey();
    final verified = key != null && await vault!.backupVerified();
    if (mounted && widget.isOwnerCurrent()) {
      setState(() {
        publicKey = key;
        backupVerified = verified;
      });
    }
  }

  @override
  void dispose() {
    for (final c in fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> run(
    Future<void> Function() work, {
    bool verifying = false,
  }) async {
    if (busy || vault == null || !widget.isOwnerCurrent()) return;
    setState(() {
      busy = true;
      status = null;
      libraryUnavailable = false;
      output = null;
    });
    try {
      // OS device credentials or biometrics, even if the normal wallet disables it.
      final allowed = await LocalAuthentication().authenticate(
        localizedReason: S.of(context).g_ui3_falcon_auth_reason,
        biometricOnly: false,
      );
      if (!allowed || !mounted || !widget.isOwnerCurrent()) return;
      await work();
    } catch (error) {
      if (mounted && widget.isOwnerCurrent()) {
        if (error is FormatException && verifying) {
          setState(() => status = S.of(context).falcon_invalid);
          return;
        }
        if (error is FalconNetworkNotEnabled) {
          setState(
            () => status = S.of(context).g_ui3_falcon_network_not_enabled,
          );
          return;
        }
        if (error is FalconSubmissionPending) {
          setState(
            () => status = S.of(context).g_ui3_falcon_query_previous_first,
          );
          return;
        }
        setState(() => status = S.of(context).g_ui3_falcon_operation_failed);
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  BigInt get chain {
    final text = fields['chainId']!.text;
    if (!RegExp(r'^[1-9][0-9]{0,19}$').hasMatch(text) ||
        BigInt.parse(text).bitLength > 64) {
      throw const FormatException();
    }
    return BigInt.parse(text);
  }

  String get expectedSender => fields['proofSender']!.text.trim().toLowerCase();
  String get challenge => fields['challenge']!.text.trim();
  String get signedInput => fields['signedInput']!.text;

  Future<bool> review(
    String title,
    Map<String, Object> details,
    String action,
  ) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: SelectableText(
            const JsonEncoder.withIndent('  ').convert(details),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(S.of(ctx).g_key_79),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return accepted == true && mounted && widget.isOwnerCurrent();
  }

  void issueChallenge() {
    if (busy || !widget.isOwnerCurrent()) return;
    final token = FalconExchange.challenge();
    try {
      final id = chain;
      final sender = expectedSender;
      FalconExchange.proofDigest(id, sender, token);
      issued = (
        token: token,
        sender: sender,
        chain: id,
        age: Stopwatch()..start(),
      );
      fields['challenge']!.text = token;
      fields['signedInput']!.clear();
      setState(() {
        status = null;
        output = token;
      });
    } on FormatException {
      setState(() {
        status = S.of(context).falcon_invalid;
        output = null;
      });
    }
  }

  Future<void> signChallenge() async {
    final key = publicKey!;
    final sender = FalconExchange.address(key);
    if (expectedSender.isNotEmpty && expectedSender != sender) {
      throw const FormatException();
    }
    final token = challenge;
    final id = chain;
    final digest = FalconExchange.proofDigest(id, sender, token);
    final l = S.of(context);
    if (!await review(l.g_ui3_falcon_confirm_offline_signature, {
      'purpose': l.falcon_proof,
      'chainId': '$id',
      'sender': sender,
      'challenge': token,
    }, l.g_key_msgsign_btn)) {
      return;
    }
    final signature = await vault!.sign(digest);
    if (!mounted || !widget.isOwnerCurrent()) return;
    final proof = FalconExchange.proof(key, signature);
    if (!FalconExchange.verifyProof(proof, vault!.crypto, id, sender, token)) {
      throw const FormatException();
    }
    setState(() => output = proof);
  }

  Future<void> verifyChallenge() => LocalAnalytics.instance.measure(
    ProductMetric.pqVerify,
    () => _measuredVerifyChallenge(),
    failure: ProductResult.rejected,
  );

  Future<void> _measuredVerifyChallenge() async {
    final pending = issued;
    if (pending == null ||
        pending.age.elapsed >= const Duration(minutes: 5) ||
        pending.sender != expectedSender ||
        pending.token != challenge ||
        pending.chain != chain ||
        !FalconExchange.verifyProof(
          signedInput,
          vault!.crypto,
          pending.chain,
          pending.sender,
          pending.token,
        )) {
      throw const FormatException();
    }
    issued = null;
    setState(() => status = S.of(context).falcon_verified);
  }

  Future<void> inspectTransfer({bool broadcast = false}) async {
    final signed = FalconExchange.verifyTransfer(signedInput, vault!.crypto);
    final tx = signed.tx;
    if (chain != tx.chainId || expectedSender != tx.sender) {
      throw const FormatException();
    }
    final endpoint = fields['rpc']!.text;
    final l = S.of(context);
    final details = <String, Object>{
      ...(tx.review()..remove('publicKey')),
      'hash': bytesToHex(
        keccak256(tx.encodeSigned(signed.signature)),
        include0x: true,
      ),
      if (broadcast) 'rpc': endpoint,
    };
    if (!broadcast) {
      setState(() {
        status = l.falcon_verified;
        output = const JsonEncoder.withIndent('  ').convert(details);
      });
      return;
    }
    if (publicKey != null &&
        FalconExchange.address(publicKey!) == tx.sender &&
        !backupVerified) {
      setState(() => status = l.g_ui3_falcon_verify_backup);
      return;
    }
    if (!await review(
      l.g_ui3_falcon_confirm_transaction,
      details,
      l.falcon_broadcast,
    )) {
      return;
    }
    final hash = await FalconNetwork.endpoint(endpoint).submit(
      tx,
      signed.signature,
      vault!.crypto,
      isOwnerCurrent: () => mounted && widget.isOwnerCurrent(),
    );
    if (mounted && widget.isOwnerCurrent()) setState(() => output = hash);
  }

  Future<void> checkNetwork() async {
    final endpoint = fields['rpc']!.text;
    final id = chain;
    await FalconNetwork.endpoint(endpoint).checkSupport(id);
    if (mounted && widget.isOwnerCurrent()) {
      setState(() => output = 'RPC ✓ n42-pq-v1 · 0x05 · $id\n$endpoint');
    }
  }

  Future<void> fillFees({bool refresh = true}) async {
    final sender = FalconExchange.address(publicKey!);
    final recipient = EthereumAddress.fromHex(
      fields['recipient']!.text,
      enforceEip55: true,
    ).with0x;
    final text = fields['valueWei']!.text;
    if (!RegExp(r'^[0-9]{1,78}$').hasMatch(text)) throw const FormatException();
    final value = BigInt.parse(text);
    if (value <= BigInt.zero || value.bitLength > 256) {
      throw const FormatException();
    }
    final network = FalconNetwork.endpoint(fields['rpc']!.text);
    final id = chain;
    bool needs(String name) => refresh || fields[name]!.text.isEmpty;
    final auto = ['nonce', 'tipCap', 'feeCap'].any(needs);
    final quote = auto ? await network.suggest(id, sender) : null;
    if (!auto) await network.checkSupport(id);
    if (!mounted || !widget.isOwnerCurrent()) return;
    if (needs('gas')) {
      final gas = await network.suggestGas(sender, recipient, value);
      if (!mounted || !widget.isOwnerCurrent()) return;
      fields['gas']!.text = gas.toString();
    }
    if (quote != null) {
      if (needs('nonce')) fields['nonce']!.text = quote.nonce.toString();
      if (needs('tipCap')) fields['tipCap']!.text = quote.tip.toString();
      if (needs('feeCap')) fields['feeCap']!.text = quote.cap.toString();
    }
  }

  void clearNetworkFields() {
    for (final key in ['gas', 'nonce', 'tipCap', 'feeCap', 'rpc2']) {
      fields[key]!.clear();
    }
    showAlternate = false;
  }

  Future<void> recoverTransfer(String sender, {String? expectedHash}) async {
    final id = chain;
    final endpoint = fields['rpc']!.text.trim();
    final network = FalconNetwork.endpoint(endpoint);
    final other = fields['rpc2']!.text.trim();
    final l = S.of(context);
    final result = await network.reconcileAccount(
      id,
      sender,
      expectedHash: expectedHash,
      alternate:
          other.isEmpty || Uri.parse(other).host == Uri.parse(endpoint).host
          ? null
          : FalconNetwork.endpoint(other),
      isOwnerCurrent: () => mounted && widget.isOwnerCurrent(),
      approveReplay: (hash, nonce) async {
        final record = await network.pendingAccount(id, sender);
        if (!mounted ||
            !widget.isOwnerCurrent() ||
            record == null ||
            record['hash'] != hash) {
          return false;
        }
        return review(l.falcon_replay, {
          'rpc': endpoint,
          'chainId': '$id',
          'sender': sender,
          'recipient': record['recipient'] as String,
          'valueWei': record['valueWei'] as String,
          'nonce': '$nonce',
          'hash': hash,
        }, l.falcon_broadcast);
      },
    );
    if (!mounted || !widget.isOwnerCurrent()) return;
    setState(() {
      showAlternate =
          result == 'checkAlternate' || (showAlternate && result == 'pending');
      output = switch (result) {
        'nonceUsed' => l.falcon_consumed,
        'checkAlternate' => l.falcon_alternate,
        'rebroadcast' => l.g_tx_status_unconfirmed_hint,
        _ => result,
      };
      if (!showAlternate) fields['rpc2']!.clear();
      if (['confirmed', 'failed', 'nonceUsed'].contains(result)) {
        clearNetworkFields();
      }
    });
  }

  Future<void> queryImported() async {
    final signed = FalconExchange.verifyTransfer(signedInput, vault!.crypto);
    final tx = signed.tx;
    if (tx.chainId != chain || tx.sender != expectedSender) {
      throw const FormatException();
    }
    await recoverTransfer(
      tx.sender,
      expectedHash: bytesToHex(
        keccak256(tx.encodeSigned(signed.signature)),
        include0x: true,
      ),
    );
  }

  Widget exchangeControls(S l) => ExpansionTile(
    title: Text(l.falcon_proof),
    children: [
      for (final field in ['proofSender', 'challenge', 'signedInput'])
        TextField(
          key: ValueKey(field),
          controller: fields[field],
          enabled: !busy,
          autocorrect: false,
          enableSuggestions: false,
          maxLength: field == 'signedInput'
              ? 12000
              : field == 'challenge'
              ? 66
              : 42,
          maxLines: field == 'signedInput' ? 3 : 1,
          decoration: InputDecoration(
            labelText: switch (field) {
              'proofSender' => l.g_key_75,
              'challenge' => 'challenge (0x)',
              _ => '${l.g_key_msgsign_result} (JSON)',
            },
          ),
          onChanged: (_) => setState(() {
            status = null;
            output = null;
          }),
        ),
      Wrap(
        alignment: WrapAlignment.center,
        children: [
          TextButton(
            onPressed: busy ? null : issueChallenge,
            child: Text(l.falcon_challenge),
          ),
          TextButton(
            onPressed: busy || publicKey == null
                ? null
                : () => run(signChallenge, verifying: true),
            child: Text(l.falcon_sign_challenge),
          ),
          TextButton(
            onPressed: busy
                ? null
                : () => run(verifyChallenge, verifying: true),
            child: Text(l.falcon_verify_proof),
          ),
          TextButton(
            onPressed: busy
                ? null
                : () => run(() => inspectTransfer(), verifying: true),
            child: Text(l.falcon_verify_transfer),
          ),
          OutlinedButton(
            onPressed: busy
                ? null
                : () => run(
                    () => inspectTransfer(broadcast: true),
                    verifying: true,
                  ),
            child: Text(l.falcon_broadcast),
          ),
          TextButton(
            onPressed: busy ? null : () => run(queryImported, verifying: true),
            child: Text(l.g_ui3_falcon_query_previous),
          ),
        ],
      ),
    ],
  );

  Future<void> sign({bool send = false, bool recover = false}) async {
    final key = publicKey;
    if (key == null) return;
    BigInt number(String name) {
      final s = fields[name]!.text;
      if (!RegExp(r'^[0-9]{1,78}$').hasMatch(s)) {
        throw FormatException('Invalid integer');
      }
      return BigInt.parse(s);
    }

    if (recover) return recoverTransfer(FalconExchange.address(key));
    if (send) {
      await fillFees(refresh: false);
      if (!mounted || !widget.isOwnerCurrent()) return;
    }
    final tx = FalconTransaction(
      chainId: number('chainId'),
      nonce: number('nonce'),
      recipient: fields['recipient']!.text,
      value: number('valueWei'),
      gas: number('gas'),
      tipCap: number('tipCap'),
      feeCap: number('feeCap'),
      publicKey: key,
    );
    final endpoint = fields['rpc']!.text;
    final network = send ? FalconNetwork.endpoint(endpoint) : null;
    if (send) {
      if (!await vault!.backupVerified()) {
        throw StateError('Verify the encrypted backup first');
      }
      await network!.validate(tx);
    }
    if (!mounted || !widget.isOwnerCurrent()) return;
    final l = S.of(context);
    if (!await review(
      send
          ? l.g_ui3_falcon_confirm_transaction
          : l.g_ui3_falcon_confirm_offline_signature,
      {...tx.review(), if (send) 'rpc': endpoint},
      send ? l.g_ui3_falcon_sign_and_send : l.g_key_msgsign_btn,
    )) {
      return;
    }
    if (send) {
      await network!.validate(tx);
    }
    if (!mounted || !widget.isOwnerCurrent()) return;
    final signature = await vault!.sign(tx.digest);
    if (send) {
      if (!mounted || !widget.isOwnerCurrent()) return;
      final hash = await network!.submit(
        tx,
        signature,
        vault!.crypto,
        isOwnerCurrent: () => mounted && widget.isOwnerCurrent(),
      );
      if (mounted && widget.isOwnerCurrent()) {
        setState(() {
          clearNetworkFields();
          output = hash;
        });
      }
      return;
    }
    if (mounted && widget.isOwnerCurrent()) {
      setState(() => output = FalconExchange.transfer(tx, signature));
    }
  }

  @override
  Widget build(BuildContext context) => !widget.isOwnerCurrent()
      ? Scaffold(
          appBar: AppBar(title: const Text('Falcon-512')),
          body: Center(child: Text(S.of(context).g_ui3_falcon_owner_changed)),
        )
      : Scaffold(
          appBar: AppBar(title: const Text('Falcon-512')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(S.of(context).falcon_limits),
              Text(S.of(context).g_ui3_falcon_notice),
              if (libraryUnavailable)
                Text(S.of(context).g_ui3_falcon_library_unavailable),

              if (publicKey == null)
                FilledButton(
                  onPressed: busy || vault == null
                      ? null
                      : () => run(() async {
                          await vault!.create();
                          await _refreshAccount();
                        }),
                  child: Text(S.of(context).g_ui3_falcon_create_account),
                ),
              if (publicKey != null) ...[
                Text('Falcon-512 · ${S.of(context).g_key_address}'),
                SelectableText(FalconExchange.address(publicKey!)),
                Row(
                  children: [
                    Icon(
                      backupVerified
                          ? Icons.verified_user_outlined
                          : Icons.warning_amber_rounded,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        backupVerified
                            ? S.of(context).g_ui3_falcon_backup_verified
                            : S.of(context).g_ui3_falcon_verify_backup,
                      ),
                    ),
                  ],
                ),
                SelectableText(
                  S
                      .of(context)
                      .g_ui3_falcon_public_key(
                        bytesToHex(publicKey!, include0x: true),
                      ),
                ),
              ],
              for (final name in [
                'rpc',
                if (showAlternate) 'rpc2',
                'chainId',
                'recipient',
                'valueWei',
                'nonce',
                'gas',
                'tipCap',
                'feeCap',
              ])
                TextField(
                  controller: fields[name],
                  onChanged: (_) => setState(() {
                    if (name == 'rpc' || name == 'chainId') {
                      clearNetworkFields();
                    } else if (name == 'recipient' || name == 'valueWei') {
                      fields['gas']!.clear();
                    }
                    status = null;
                    output = null;
                  }),
                  decoration: InputDecoration(labelText: name),
                  enabled: !busy,
                ),
              TextButton.icon(
                onPressed: busy || publicKey == null
                    ? null
                    : () => run(fillFees),
                icon: const Icon(Icons.refresh),
                label: Text(
                  'Nonce + gas + ${S.of(context).g_key_gas_priority_fee} + ${S.of(context).g_key_gas_max_fee}',
                ),
              ),
              FilledButton(
                onPressed: busy || publicKey == null
                    ? null
                    : () => run(() => sign()),
                child: Text(S.of(context).g_ui3_falcon_review_sign_offline),
              ),
              FilledButton(
                onPressed: busy || publicKey == null || !backupVerified
                    ? null
                    : () => run(() => sign(send: true)),
                child: Text(S.of(context).g_ui3_falcon_review_send),
              ),
              TextButton(
                onPressed: busy || publicKey == null
                    ? null
                    : () => run(() => sign(recover: true)),
                child: Text(S.of(context).g_ui3_falcon_query_previous),
              ),
              TextField(
                controller: fields['backupPassword'],
                obscureText: true,
                decoration: InputDecoration(
                  labelText: S.of(context).g_ui3_falcon_backup_password,
                ),
                enabled: !busy,
              ),
              TextButton(
                onPressed: busy || publicKey == null
                    ? null
                    : () => run(() async {
                        final blob = await vault!.backup(
                          fields['backupPassword']!.text,
                        );
                        if (mounted && widget.isOwnerCurrent()) {
                          setState(() => output = blob);
                        }
                      }),
                child: Text(S.of(context).g_ui3_falcon_export_backup),
              ),
              TextField(
                controller: fields['backupBlob'],
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: S.of(context).g_ui3_falcon_backup_to_restore,
                ),
                enabled: !busy,
              ),
              TextButton(
                onPressed: busy || publicKey != null
                    ? null
                    : () => run(() async {
                        await vault!.restore(
                          fields['backupBlob']!.text,
                          fields['backupPassword']!.text,
                        );
                        await _refreshAccount();
                      }),
                child: Text(S.of(context).g_ui3_falcon_restore_account),
              ),
              TextButton(
                onPressed: busy || publicKey == null
                    ? null
                    : () => run(() async {
                        await vault!.verifyBackup(
                          fields['backupBlob']!.text,
                          fields['backupPassword']!.text,
                        );
                        await _refreshAccount();
                      }),
                child: Text(S.of(context).g_ui3_falcon_verify_backup),
              ),
              TextButton(
                onPressed: busy || vault == null
                    ? null
                    : () => run(checkNetwork),
                child: Text(S.of(context).falcon_check_network),
              ),
              if (vault != null) exchangeControls(S.of(context)),
              if (status != null) Text(status!),
              if (output != null) ...[
                SelectableText(output!),
                TextButton(
                  onPressed: () {
                    if (busy || !widget.isOwnerCurrent()) return;
                    final result = output;
                    if (result != null) {
                      Clipboard.setData(ClipboardData(text: result));
                    }
                  },
                  child: Text(S.of(context).g_ui3_falcon_copy_result),
                ),
              ],
            ],
          ),
        );
}
