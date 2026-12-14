import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/token_discovery/discovered_token.dart';
import 'package:n42_wallet/features/wallet/token_discovery/token_discovery_service.dart';

void main() {
  group('token decimal metadata', () {
    test('accepts zero decimals and valid explorer integer values', () {
      expect(parseDiscoveredTokenDecimals(0), 0);
      expect(parseDiscoveredTokenDecimals('6'), 6);
      expect(parseDiscoveredTokenDecimals(255), 255);
    });

    test('rejects missing, malformed, fractional, and out-of-range values', () {
      expect(parseDiscoveredTokenDecimals(null), isNull);
      expect(parseDiscoveredTokenDecimals(''), isNull);
      expect(parseDiscoveredTokenDecimals('unknown'), isNull);
      expect(parseDiscoveredTokenDecimals(6.5), isNull);
      expect(parseDiscoveredTokenDecimals(-1), isNull);
      expect(parseDiscoveredTokenDecimals(256), isNull);
    });

    test('does not format a balance with invalid decimals as whole tokens', () {
      final token = DiscoveredToken(
        coinType: 'ETH',
        blockchainType: 'Ethereum',
        contractAddress: '0x1234',
        symbol: 'BAD',
        name: 'Bad metadata',
        decimals: 256,
        rawBalance: BigInt.parse('1000000000000000000000000000000'),
      );

      expect(token.humanBalance, '—');
    });
  });

  group('TokenDiscoveryService.localSolanaMetadata', () {
    const usdcMint = 'EPjFWdd5AufqSSqeM2qN1xzybapC8G4wEGGkZwyTDt1v';
    const usdtMint = 'Es9vMFrzaCERmJfrF4H2FYD4KCoNkY11McCe8BenwNYB';

    test('resolves known Solana mints from the offline token list', () {
      final usdc = TokenDiscoveryService.localSolanaMetadata(usdcMint);
      expect(usdc, isNotNull);
      expect(usdc!.symbol, 'USDC');
      expect(usdc.name, 'USD Coin');

      final usdt = TokenDiscoveryService.localSolanaMetadata(usdtMint);
      expect(usdt, isNotNull);
      expect(usdt!.symbol, 'USDT');
      expect(usdt.name, 'Tether USD');
    });

    test('trims whitespace without case folding a Solana mint', () {
      expect(
        TokenDiscoveryService.localSolanaMetadata('  $usdcMint  ')?.symbol,
        'USDC',
      );
      expect(
        TokenDiscoveryService.localSolanaMetadata(usdcMint.toLowerCase()),
        isNull,
      );
    });

    test('returns null for unknown or empty mints', () {
      expect(
        TokenDiscoveryService.localSolanaMetadata(
          'So11111111111111111111111111111111111111111NotReal',
        ),
        isNull,
      );
      expect(TokenDiscoveryService.localSolanaMetadata(''), isNull);
      expect(TokenDiscoveryService.localSolanaMetadata('   '), isNull);
    });

    test(
      'DiscoveredToken shows metadata name when present, address when not',
      () {
        final meta = TokenDiscoveryService.localSolanaMetadata(usdcMint)!;
        final withMeta = DiscoveredToken(
          coinType: 'SOL',
          blockchainType: 'Solana',
          contractAddress: usdcMint,
          symbol: meta.symbol,
          name: meta.name,
          decimals: 6,
          rawBalance: BigInt.from(1000000),
        );
        expect(withMeta.displaySymbol, 'USDC');
        expect(withMeta.displayName, 'USD Coin');

        final unknown = DiscoveredToken(
          coinType: 'SOL',
          blockchainType: 'Solana',
          contractAddress: 'UnknownMintAddress123456789',
          symbol: '',
          name: '',
          decimals: 6,
          rawBalance: BigInt.from(1000000),
        );
        expect(unknown.displayName, 'UnknownMintAddress123456789');
      },
    );
  });

  group('TokenDiscoveryService.matchesTrackedContract', () {
    test('matches EVM contracts case-insensitively', () {
      final matched = TokenDiscoveryService.matchesTrackedContract(
        coinType: 'ETH',
        contract: '0xAbCdEf',
        trackedContracts: {'0xabcdef'},
      );

      expect(matched, isTrue);
    });

    test('matches Solana contracts using exact stored case', () {
      final matched = TokenDiscoveryService.matchesTrackedContract(
        coinType: 'SOL',
        contract: 'So1MintAbC',
        trackedContracts: {'So1MintAbC'},
      );

      expect(matched, isTrue);
    });

    test('keeps compatibility with legacy lower-cased Solana entries', () {
      final matched = TokenDiscoveryService.matchesTrackedContract(
        coinType: 'SOL',
        contract: 'So1MintAbC',
        trackedContracts: {'so1mintabc'},
      );

      expect(matched, isTrue);
    });
  });
}
