// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'gas_tracker_page.dart';

// ══════════════════════════════════════════════════════════
// 提醒概览底部弹窗 — 展示所有网络提醒状态
// ══════════════════════════════════════════════════════════

class _AlertsOverviewSheet extends StatelessWidget {
  final List<NetworkConfig> networks;
  final Map<String, GasAlertConfig> alertConfigs;
  final void Function(NetworkConfig) onNetworkTap;

  const _AlertsOverviewSheet({
    required this.networks,
    required this.alertConfigs,
    required this.onNetworkTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgBase;
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScreenUtil().setWidth(24)),
        ),
      ),
      padding: EdgeInsets.only(
        left: ScreenUtil().setWidth(30),
        right: ScreenUtil().setWidth(30),
        top: ScreenUtil().setWidth(24),
        bottom:
            ScreenUtil().setWidth(40) +
            MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SheetDragHandle(subtitleText: subtitleText),
              SizedBox(height: AppSpacing.space4),
              Text(
                S.of(context).g_key_gas_alert,
                style: AppTypography.headline.copyWith(
                  fontWeight: FontWeight.w600,
                  color: mainText,
                ),
              ),
              SizedBox(height: AppSpacing.space4),
              ...networks.map(
                (n) => _buildNetworkTile(context, n, mainText, subtitleText),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkTile(
    BuildContext context,
    NetworkConfig n,
    Color mainText,
    Color subtitleText,
  ) {
    final config = alertConfigs[n.symbol];
    final hasAlert = config != null && config.enabled;
    return Material(
      color: Colors.transparent,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: _NetworkIcon(network: n, size: 40, iconSize: 22),
        title: Text(
          n.name,
          style: AppTypography.body.copyWith(color: mainText),
        ),
        subtitle: hasAlert
            ? Text(
                '${config.alertBelow ? S.of(context).g_key_gas_alert_below : S.of(context).g_key_gas_alert_above} ${config.threshold.toStringAsFixed(0)} Gwei',
                // Chain hues (e.g. BNB yellow) are ~2:1 as text: fix L only.
                style: AppTypography.caption.copyWith(
                  color: AppContrast.ensure(n.color, [
                    AppColorTokens.of(context).bgBase,
                  ], darken: Theme.of(context).brightness != Brightness.dark),
                ),
              )
            : Text(
                '—',
                style: AppTypography.caption.copyWith(color: subtitleText),
              ),
        trailing: Icon(
          hasAlert ? Icons.notifications_active : Icons.notifications_none,
          color: hasAlert ? n.color : subtitleText,
          size: ScreenUtil().setWidth(36),
        ),
        onTap: () => onNetworkTap(n),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════
// 单网络提醒配置底部弹窗
// ══════════════════════════════════════════════════════════

class _AlertConfigSheet extends StatefulWidget {
  final NetworkConfig network;
  final GasAlertConfig? existing;
  final Future<void> Function(GasAlertConfig) onSaved;
  final Future<void> Function() onRemoved;

  const _AlertConfigSheet({
    required this.network,
    required this.existing,
    required this.onSaved,
    required this.onRemoved,
  });

  @override
  State<_AlertConfigSheet> createState() => _AlertConfigSheetState();
}

class _AlertConfigSheetState extends State<_AlertConfigSheet> {
  late bool _alertBelow;
  late bool _enabled;
  late TextEditingController _thresholdCtrl;
  String _error = '';
  bool _saving = false;

  // Width reserved on each side of the centred threshold value. Wide enough
  // to hold "Gwei" on one line without squeezing, and equal on both sides so
  // the number lands on the true centre of the box.
  static const double _thresholdUnitWidth = 48;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _alertBelow = existing?.alertBelow ?? true;
    _enabled = existing?.enabled ?? true;
    _thresholdCtrl = TextEditingController(
      text: existing?.threshold != null
          ? existing!.threshold.toStringAsFixed(0)
          : '',
    );
  }

  @override
  void dispose() {
    _thresholdCtrl.dispose();
    super.dispose();
  }

  void _validate(String v) {
    final d = double.tryParse(v);
    setState(() {
      _error = (v.isEmpty || d == null || d <= 0)
          ? S.of(context).g_key_t_43
          : '';
    });
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    _validate(_thresholdCtrl.text);
    final threshold = double.tryParse(_thresholdCtrl.text);
    if (_error.isNotEmpty || threshold == null || threshold <= 0) return;
    setState(() => _saving = true);
    final config = GasAlertConfig(
      symbol: widget.network.symbol,
      threshold: threshold,
      alertBelow: _alertBelow,
      enabled: _enabled,
      lastNotifiedMs: widget.existing?.lastNotifiedMs,
    );
    try {
      await widget.onSaved(config);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (err) {
      if (mounted) {
        setState(() => _saving = false);
      }
      _showError(err.toString());
    }
  }

  /// Deleting an alert cannot be undone, so ask first.
  Future<void> _confirmRemove() async {
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: s.g_key_113,
      message: s.g_key_gas_alert,
      confirmText: s.g_key_113,
      danger: true,
    );
    if (ok && mounted) await _remove();
  }

  Future<void> _remove() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.onRemoved();
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (err) {
      if (mounted) {
        setState(() => _saving = false);
      }
      _showError(err.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgBase;
    final itemBg = AppColorTokens.of(context).bgSurface;
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;
    final blueColor = AppColorTokens.of(context).brand;

    return PopScope(
      canPop: canDismissGasAlertSheet(_saving),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(ScreenUtil().setWidth(24)),
          ),
        ),
        padding: EdgeInsets.only(
          left: ScreenUtil().setWidth(30),
          right: ScreenUtil().setWidth(30),
          top: ScreenUtil().setWidth(24),
          bottom:
              ScreenUtil().setWidth(40) +
              MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SheetDragHandle(subtitleText: subtitleText),
                SizedBox(height: AppSpacing.space4),
                _buildTitleRow(context, mainText),
                SizedBox(height: AppSpacing.space6),
                _buildEnabledToggle(context, itemBg, mainText, blueColor),
                SizedBox(height: AppSpacing.space4),
                _buildThresholdSection(
                  context,
                  itemBg,
                  subtitleText,
                  mainText,
                  bgColor,
                ),
                SizedBox(height: AppSpacing.space6),
                _buildSaveButton(context, blueColor),
                if (widget.existing != null) ...[
                  SizedBox(height: AppSpacing.space4),
                  _buildRemoveButton(context),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitleRow(BuildContext context, Color mainText) {
    return Row(
      children: [
        _NetworkIcon(network: widget.network, size: 44, iconSize: 24),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: Text(
            '${widget.network.name} — ${S.of(context).g_key_gas_alert}',
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: mainText,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEnabledToggle(
    BuildContext context,
    Color itemBg,
    Color mainText,
    Color blueColor,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(color: itemBg, borderRadius: AppRadius.brMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              S.of(context).g_key_gas_alert,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body.copyWith(color: mainText),
            ),
          ),
          Switch.adaptive(
            value: _enabled,
            onChanged: _saving ? null : (v) => setState(() => _enabled = v),
            activeThumbColor: blueColor,
          ),
        ],
      ),
    );
  }

  Widget _buildThresholdSection(
    BuildContext context,
    Color itemBg,
    Color subtitleText,
    Color mainText,
    Color bgColor,
  ) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(color: itemBg, borderRadius: AppRadius.brMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_gas_alert_threshold,
            style: AppTypography.caption.copyWith(color: subtitleText),
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              Expanded(
                child: _DirectionButton(
                  label: S.of(context).g_key_gas_alert_below,
                  icon: Icons.arrow_downward,
                  selected: _alertBelow,
                  color: AppColorTokens.of(context).success,
                  onTap: () {
                    if (_saving) return;
                    setState(() => _alertBelow = true);
                  },
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: _DirectionButton(
                  label: S.of(context).g_key_gas_alert_above,
                  icon: Icons.arrow_upward,
                  selected: !_alertBelow,
                  color: AppColorTokens.of(context).danger,
                  onTap: () {
                    if (_saving) return;
                    setState(() => _alertBelow = false);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          _buildThresholdInput(context, subtitleText, mainText, bgColor),
          if (_error.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space2),
            Text(
              _error,
              style: AppTypography.caption.copyWith(
                color: AppColorTokens.of(context).danger,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThresholdInput(
    BuildContext context,
    Color subtitleText,
    Color mainText,
    Color bgColor,
  ) {
    final borderColor = _error.isNotEmpty
        ? AppColorTokens.of(context).danger
        : AppColorTokens.of(context).border;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: AppRadius.brSm,
        border: Border.all(color: borderColor),
      ),
      // A plain Row (no overlay) keeps the TextField focusable so the soft
      // keyboard opens and the caret shows when the value is tapped.
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Equal left/right insets place the centred value on the true
          // middle of the box, not the middle of the leftover space.
          SizedBox(width: _thresholdUnitWidth),
          Expanded(
            child: SizedBox(
              height: AppTouch.target,
              child: TextField(
                enabled: !_saving,
                controller: _thresholdCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  // A Gwei threshold never needs more than ~12 chars; capping
                  // it keeps the centred value inside the unit gutter.
                  LengthLimitingTextInputFormatter(12),
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: AppTypography.body.copyWith(color: mainText),
                decoration: InputDecoration(
                  hintText: '0',
                  hintStyle: AppTypography.body.copyWith(color: subtitleText),
                  // Explicitly clear every state: the global theme sets
                  // underline borders that otherwise show through.
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  // Keep the decorator's natural height so the field fills
                  // the 44pt box instead of collapsing to a single text line.
                  filled: false,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: AppSpacing.space6,
                  ),
                ),
                onChanged: _validate,
              ),
            ),
          ),
          SizedBox(
            width: _thresholdUnitWidth,
            child: Text(
              'Gwei',
              maxLines: 1,
              textAlign: TextAlign.right,
              style: AppTypography.caption.copyWith(color: subtitleText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton(BuildContext context, Color blueColor) {
    return SizedBox(
      width: double.infinity,
      height: AppTouch.target,
      child: ElevatedButton(
        onPressed: _saving ? null : _save,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppContrast.fillForWhiteText(blueColor),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
          disabledBackgroundColor: blueColor.withAlpha(120),
        ),
        child: _saving
            ? SizedBox(
                width: ScreenUtil().setWidth(36),
                height: ScreenUtil().setWidth(36),
                child: const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : Text(
                S.of(context).g_key_gas_alert_save,
                style: AppTypography.body.copyWith(fontWeight: FontWeight.w600),
              ),
      ),
    );
  }

  Widget _buildRemoveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppTouch.scaled(76),
      child: TextButton(
        onPressed: _saving ? null : _confirmRemove,
        style: TextButton.styleFrom(
          foregroundColor: AppColorTokens.of(context).danger,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
        ),
        child: Text(
          S.of(context).g_key_113, // "Delete"
          style: AppTypography.body,
        ),
      ),
    );
  }
}

// ── 方向选择按钮 ─────────────────────────────────────────────

class _DirectionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _DirectionButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final idleColor = AppColorTokens.of(context).textSubtitle;
    // Selected label on its own tint: text-safe shade of [color].
    final surface = AppColorTokens.of(context).bgSurface;
    final selectedText = AppContrast.ensure(color, [
      Color.alphaBlend(color.withAlpha(30), surface),
    ], darken: Theme.of(context).brightness != Brightness.dark);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brSm,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          // Grows the 32pt option to a 44pt hit target.
          constraints: BoxConstraints(minHeight: AppTouch.target),
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
          decoration: BoxDecoration(
            color: selected ? color.withAlpha(30) : Colors.transparent,
            border: Border.all(
              color: selected ? color : AppColorTokens.of(context).border,
              width: selected ? 1.5 : 1,
            ),
            borderRadius: AppRadius.brSm,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: ScreenUtil().setWidth(28),
                color: selected ? color : idleColor,
              ),
              SizedBox(width: AppSpacing.space2),
              Flexible(
                child: Text(
                  label,
                  style: AppTypography.caption.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                    color: selected ? selectedText : idleColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── 通用子组件 ──────────────────────────────────────────────

/// 底部弹窗顶部拖拽指示条
class _SheetDragHandle extends StatelessWidget {
  final Color subtitleText;
  const _SheetDragHandle({required this.subtitleText});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: ScreenUtil().setWidth(80),
        height: ScreenUtil().setWidth(6),
        decoration: BoxDecoration(
          color: subtitleText.withAlpha(60),
          borderRadius: AppRadius.brSm,
        ),
      ),
    );
  }
}

/// 网络图标容器（圆角色块 + 居中文字图标）
class _NetworkIcon extends StatelessWidget {
  final NetworkConfig network;
  final double size;
  final double iconSize;
  const _NetworkIcon({
    required this.network,
    required this.size,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenUtil().setWidth(size),
      height: ScreenUtil().setWidth(size),
      decoration: BoxDecoration(
        color: network.color.withAlpha(30),
        borderRadius: BorderRadius.circular(ScreenUtil().setWidth(size * 0.25)),
      ),
      child: Center(
        child: Text(
          network.icon,
          style: TextStyle(fontSize: ScreenUtil().setSp(iconSize)),
        ),
      ),
    );
  }
}
