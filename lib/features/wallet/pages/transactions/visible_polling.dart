import 'dart:async';

import 'package:flutter/widgets.dart';

/// One delayed check at a time, run only while its page can be seen.
///
/// A check that falls due while the page is covered or the app is in the
/// background waits, and runs once as soon as the page is visible again.
mixin VisiblePolling<T extends StatefulWidget> on State<T> {
  Timer? _pollTimer;
  VoidCallback? _pendingPoll;
  AppLifecycleListener? _lifecycle;
  bool _routeVisible = true;

  void schedulePoll(Duration delay, VoidCallback check) {
    cancelPoll();
    _lifecycle ??= AppLifecycleListener(onResume: _runPendingPoll);
    _pollTimer = Timer(delay, () {
      _pendingPoll = check;
      _runPendingPoll();
    });
  }

  void cancelPoll() {
    _pollTimer?.cancel();
    _pendingPoll = null;
  }

  void _runPendingPoll() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final check = _pendingPoll;
    if (check == null || !mounted || !_routeVisible) return;
    if (lifecycle != null && lifecycle != AppLifecycleState.resumed) return;
    _pendingPoll = null;
    check();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Tickers are muted for routes below an opaque one and for hidden tabs.
    _routeVisible = TickerMode.valuesOf(context).enabled;
    if (_routeVisible) scheduleMicrotask(_runPendingPoll);
  }

  @override
  void dispose() {
    cancelPoll();
    _lifecycle?.dispose();
    super.dispose();
  }
}
