import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/security/signature_decoder.dart';
import 'package:n42_wallet/core/security/siwe_message.dart';
import 'package:n42_wallet/core/security/tx_risk_models.dart';

const _addr = '0x8157AC6F0C0eb1F465D14f62917e151637Ee47cC';

String _msg({
  String domain = 'app.example.org',
  String address = _addr,
  int chainId = 10,
  String? expiration,
}) => [
  '$domain wants you to sign in with your Ethereum account:',
  address,
  '',
  'Sign in to Example.',
  '',
  'URI: https://$domain',
  'Version: 1',
  'Chain ID: $chainId',
  'Nonce: 32891756',
  'Issued At: 2026-11-30T10:00:00Z',
  if (expiration != null) 'Expiration Time: $expiration',
].join('\n');

void main() {
  final now = DateTime.utc(2026, 11, 30, 12);

  group('SiweMessage.tryParse', () {
    test('parses the EIP-4361 fields', () {
      final m = SiweMessage.tryParse(_msg(expiration: '2026-12-01T00:00:00Z'))!;
      expect(m.domain, 'app.example.org');
      expect(m.address, _addr);
      expect(m.statement, 'Sign in to Example.');
      expect(m.chainId, 10);
      expect(m.nonce, '32891756');
      expect(m.expirationTime, DateTime.utc(2026, 12, 1));
    });

    test('accepts a scheme prefix and keeps the port', () {
      final m = SiweMessage.tryParse(
        _msg().replaceFirst('app.example.org', 'https://localhost:3000'),
      )!;
      expect(m.scheme, 'https');
      expect(m.domain, 'localhost:3000');
      expect(m.matchesOrigin('http://localhost:3000'), isFalse);
      expect(m.matchesOrigin('https://localhost:3000'), isTrue);
    });

    test('rejects text that only resembles a login', () {
      expect(SiweMessage.tryParse('Sign in to Example\nNonce: 1'), isNull);
      expect(SiweMessage.tryParse(_msg(address: '0x1234')), isNull);
    });

    test('origin must match exactly, not as a suffix or look-alike', () {
      final m = SiweMessage.tryParse(_msg())!;
      expect(m.matchesOrigin('https://app.example.org'), isTrue);
      expect(m.matchesOrigin('https://evil-app.example.org'), isFalse);
      expect(m.matchesOrigin('https://app.example.org:8443'), isFalse);
      expect(m.matchesOrigin('https://app.example.org:443'), isTrue);
      expect(m.matchesOrigin('https://app.example.org.evil.io'), isFalse);
    });
  });

  group('decodePersonalSign with SIWE', () {
    SignatureDecodedResult decode(
      String msg, {
      String? origin,
      String? signer,
    }) => SignatureDecoder.decodePersonalSign(
      msg,
      requestOrigin: origin,
      signerAddress: signer,
      chainId: 10,
      now: now,
    );

    test('matching login is safe and shows the website', () {
      final r = decode(
        _msg(),
        origin: 'https://app.example.org',
        signer: _addr,
      );
      expect(r.title, 'Sign-In with Ethereum');
      expect(r.riskLevel, TxRiskLevel.safe);
      expect(r.warnings, isEmpty);
      expect(r.fields.first.value, 'app.example.org');
    });

    test('incomplete login text flags the submitted message for review', () {
      final result = decode(_msg().split('Nonce:').first);
      expect(result.riskLevel, isNot(TxRiskLevel.safe));
    });

    test('login for another site is dangerous', () {
      final r = decode(_msg(), origin: 'https://evil.io', signer: _addr);
      expect(r.riskLevel, TxRiskLevel.danger);
      expect(r.warnings.single, contains('evil.io'));
    });

    test('login naming another account is dangerous', () {
      final r = decode(
        _msg(address: '0x0000000000000000000000000000000000000001'),
        origin: 'https://app.example.org',
        signer: _addr,
      );
      expect(r.riskLevel, TxRiskLevel.danger);
    });

    test('expired login and chain mismatch are cautions', () {
      final r = SignatureDecoder.decodePersonalSign(
        _msg(expiration: '2026-11-30T11:00:00Z', chainId: 1),
        requestOrigin: 'https://app.example.org',
        signerAddress: _addr,
        chainId: 10,
        now: now,
      );
      expect(r.riskLevel, TxRiskLevel.caution);
      expect(r.warnings, hasLength(2));
    });

    test('placeholder origin is not reported as a mismatch', () {
      final r = decode(_msg(), origin: 'DApp', signer: _addr);
      expect(r.riskLevel, TxRiskLevel.safe);
    });

    test('hex-encoded SIWE is decoded too', () {
      final hex =
          '0x${_msg().codeUnits.map((c) => c.toRadixString(16).padLeft(2, '0')).join()}';
      final r = decode(hex, origin: 'https://evil.io', signer: _addr);
      expect(r.riskLevel, TxRiskLevel.danger);
    });
  });
}
