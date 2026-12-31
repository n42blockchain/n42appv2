import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/constants/language_constants.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

class SettingSysLanguage extends ConsumerWidget {
  final String appSysLang;
  const SettingSysLanguage(this.appSysLang, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentCode = normalizeLanguageCode(appSysLang);
    final c = AppColorTokens.of(context);

    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_149),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.all(AppSpacing.space8),
              sliver: DecoratedSliver(
                decoration: BoxDecoration(
                  color: c.bgSurface,
                  borderRadius: AppRadius.brXl,
                ),
                sliver: SliverList.separated(
                  itemCount: kSupportedLanguages.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 0.5,
                    thickness: 0.5,
                    indent: AppSpacing.space8 + 24 + AppSpacing.space6,
                    endIndent: 0,
                    color: c.border,
                  ),
                  itemBuilder: (context, index) {
                    final lang = kSupportedLanguages[index];
                    return _LanguageItem(
                      lang: lang,
                      isSelected: isLanguageSelected(currentCode, lang.code),
                      onTap: () => Navigator.pop(context, lang.code),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageItem extends StatelessWidget {
  final LanguageItem lang;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageItem({
    required this.lang,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Semantics(
      selected: isSelected,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.brXl,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space6,
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: AppRadius.brSm,
                  child: Image.asset(
                    lang.icon,
                    width: 24,
                    height: 16,
                    cacheWidth: 96,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Icon(Icons.language, size: 24, color: c.textSecondary),
                  ),
                ),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lang.name,
                        style: AppTypography.body.copyWith(
                          color: c.textPrimary,
                          fontWeight: isSelected ? FontWeight.w600 : null,
                        ),
                      ),
                      Text(
                        lang.englishName,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Icon(Icons.check_rounded, color: c.brand, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
