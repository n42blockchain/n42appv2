import 'package:flutter/material.dart';
import 'package:n42_wallet/features/mining_v3/mining_v3_engine.dart';

/// Rebuilds [builder] on engine updates, only while it is on screen.
///
/// The engine polls the native miner once a second as long as it has a
/// listener, so nothing here listens on a hidden tab, under another route or
/// with the app in the background. The miner itself runs on natively.
class MiningV3Live extends StatefulWidget {
  const MiningV3Live({
    super.key,
    required this.engine,
    required this.builder,
    this.select,
  });

  final MiningV3Engine engine;
  final WidgetBuilder builder;

  /// Skips the rebuild while this value stays equal.
  final Object? Function(MiningV3Engine engine)? select;

  @override
  State<MiningV3Live> createState() => _MiningV3LiveState();
}

class _MiningV3LiveState extends State<MiningV3Live>
    with WidgetsBindingObserver {
  MiningV3Engine? _listening;
  Object? _selected;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _attach();
  }

  @override
  void didUpdateWidget(MiningV3Live oldWidget) {
    super.didUpdateWidget(oldWidget);
    _attach();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => setState(_attach);

  void _attach() {
    final background = switch (WidgetsBinding.instance.lifecycleState) {
      null || AppLifecycleState.resumed || AppLifecycleState.inactive => false,
      _ => true,
    };
    final onScreen =
        !background &&
        Visibility.of(context) &&
        TickerMode.valuesOf(context).enabled;
    final target = onScreen ? widget.engine : null;
    if (identical(target, _listening)) return;
    _listening?.removeListener(_changed);
    _listening = target;
    if (target == null) return;
    _selected = widget.select?.call(target);
    target.addListener(_changed);
    // Catch up at once instead of waiting for the next tick.
    target.refresh();
  }

  void _changed() {
    final select = widget.select;
    if (select != null) {
      final next = select(widget.engine);
      if (next == _selected) return;
      _selected = next;
    }
    setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _listening?.removeListener(_changed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
