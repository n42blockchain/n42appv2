import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/features/home/widgets/setting_group.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

const _themeModes = [ThemeMode.system, ThemeMode.light, ThemeMode.dark];

IconData _modeIcon(ThemeMode mode) => switch (mode) {
  ThemeMode.dark => Icons.dark_mode_outlined,
  ThemeMode.light => Icons.light_mode_outlined,
  ThemeMode.system => Icons.brightness_auto_outlined,
};

String _modeLabel(BuildContext context, ThemeMode mode) => switch (mode) {
  ThemeMode.dark => S.of(context).g_key_129,
  ThemeMode.light => S.of(context).g_key_128,
  ThemeMode.system => S.of(context).g_key_127,
};

// ── Preset accent colors ──────────────────────────────────────────────────

const _presetAccents = [
  Color(0xFF5B6CFF), // default indigo
  Color(0xFF009688), // teal
  Color(0xFF7B1FA2), // purple
  Color(0xFFF57C00), // orange
  Color(0xFF388E3C), // green
  Color(0xFFC62828), // red
  Color(0xFFE91E63), // pink
  Color(0xFF303F9F), // indigo
  ThemeAdapter.defaultAccent, // Apple system blue
];

class SettingTheme extends ConsumerWidget {
  const SettingTheme({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentMode = ref.watch(themeModeProvider);
    final currentAccent = ref.watch(accentColorProvider);
    final isDefault =
        currentAccent.toARGB32() == ThemeAdapter.defaultAccent.toARGB32();

    final currentStyle = AppStylePresets.match(currentAccent, currentMode);

    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_126),
      body: SafeArea(
        child: ListView(
          children: [
            // ── Style preset section ──────────────────────────────────────
            _SectionHeader(
              title: S.of(context).g_theme_style,
              subtitle: currentStyle == null
                  ? S.of(context).g_theme_style_custom
                  : currentStyle.name,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: LayoutBuilder(
                builder: (context, box) {
                  final gap = AppSpacing.space6;
                  final oneColumn =
                      MediaQuery.textScalerOf(context).scale(17) >= 25.5;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final preset in AppStylePresets.all)
                        _StylePresetCard(
                          preset: preset,
                          width: oneColumn
                              ? box.maxWidth
                              : (box.maxWidth - gap) / 2,
                          selected: currentStyle?.id == preset.id,
                          onTap: () {
                            ref
                                .read(accentColorProvider.notifier)
                                .setAccent(preset.accent);
                            ref
                                .read(themeModeProvider.notifier)
                                .setTheme(preset.mode);
                          },
                        ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: AppSpacing.space4),

            // ── Theme mode section ────────────────────────────────────────
            _SectionHeader(title: S.of(context).g_theme_mode),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: SettingGroup(
                children: [
                  for (final mode in _themeModes)
                    Semantics(
                      selected: currentMode == mode,
                      child: SettingRow(
                        icon: _modeIcon(mode),
                        title: _modeLabel(context, mode),
                        onTap: () =>
                            ref.read(themeModeProvider.notifier).setTheme(mode),
                        trailing: SizedBox(
                          width: 22,
                          child: currentMode == mode
                              ? Icon(
                                  Icons.check_rounded,
                                  size: 22,
                                  color: AppColorTokens.of(context).brand,
                                )
                              : null,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.space4),

            // ── Accent color section ──────────────────────────────────────
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                AppSpacing.space8,
                AppSpacing.space8,
                AppSpacing.space2,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      S.of(context).g_theme_accent_color,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.headline.copyWith(
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                  ),
                  if (!isDefault)
                    AppButton(
                      label: S.of(context).g_theme_accent_reset,
                      variant: AppButtonVariant.text,
                      expand: false,
                      onPressed: () =>
                          ref.read(accentColorProvider.notifier).reset(),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space8,
                vertical: AppSpacing.space2,
              ),
              child: Wrap(
                spacing: AppSpacing.space4,
                runSpacing: AppSpacing.space4,
                children: _presetAccents.indexed.map((entry) {
                  final (index, color) = entry;
                  final selected = color.toARGB32() == currentAccent.toARGB32();
                  void select() =>
                      ref.read(accentColorProvider.notifier).setAccent(color);
                  // Color-only swatch: give screen readers a name and state.
                  return Semantics(
                    button: true,
                    selected: selected,
                    label: '${S.of(context).g_theme_accent_color} ${index + 1}',
                    excludeSemantics: true,
                    onTap: select,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: select,
                        customBorder: const CircleBorder(),
                        child: AnimatedContainer(
                          duration: AppMotion.fast,
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                          child: selected
                              ? const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 22,
                                )
                              : null,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: AppSpacing.space6),
          ],
        ),
      ),
    );
  }
}

// ── Section header ────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              title,
              style: AppTypography.headline.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ),
          if (subtitle != null)
            Flexible(
              child: Text(
                subtitle!,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: AppTypography.bodySm.copyWith(
                  color: AppColorTokens.of(context).brandOnTint,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Style preset card ─────────────────────────────────────────────────────

class _StylePresetCard extends StatelessWidget {
  final StylePreset preset;
  final double width;
  final bool selected;
  final VoidCallback onTap;

  const _StylePresetCard({
    required this.preset,
    required this.width,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Semantics(
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: ValueKey('style_preset_${preset.id}'),
          onTap: onTap,
          borderRadius: AppRadius.brXl,
          child: AnimatedContainer(
            duration: AppMotion.fast,
            width: width,
            padding: EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              color: selected ? c.brandSubtle : c.bgSurface,
              borderRadius: AppRadius.brXl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 44.0,
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
                  decoration: BoxDecoration(
                    color: preset.accent,
                    borderRadius: AppRadius.brMd,
                  ),
                  child: Row(
                    children: [
                      Icon(_modeIcon(preset.mode), color: Colors.white),
                      const Spacer(),
                      if (selected)
                        const Icon(Icons.check_circle, color: Colors.white),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.space6),
                Text(
                  preset.name,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  preset.description,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
