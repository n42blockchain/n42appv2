import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';

/// A full address in groups of four so both ends can be compared by eye.
/// Nothing is cut: the groups wrap, and screen readers get the raw address.
class SegmentedAddress extends StatelessWidget {
  const SegmentedAddress(this.address, {super.key, this.textAlign});

  final String address;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final prefix = address.startsWith('0x') ? 2 : 0;
    final groups = [
      for (var i = prefix; i < address.length; i += 4)
        address.substring(i, i + 4 > address.length ? address.length : i + 4),
    ];
    if (prefix > 0 && groups.isNotEmpty) groups[0] = '0x${groups[0]}';
    final strong = TextStyle(color: c.textPrimary, fontWeight: FontWeight.w600);
    return Text.rich(
      TextSpan(
        children: [
          for (final (i, group) in groups.indexed)
            TextSpan(
              text: i == groups.length - 1 ? group : '$group ',
              style: i == 0 || i == groups.length - 1 ? strong : null,
            ),
        ],
      ),
      semanticsLabel: address,
      textAlign: textAlign,
      style: AppTypography.subheadline.copyWith(
        color: c.textSecondary,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}
