import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:n42_chat/l10n/app_localizations.dart' as chat_l10n;
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

import '../router/live_router.dart';

/// 直播客户端根 Widget。复用主 App 的 [ThemeAdapter] 与本地化代理；
/// 直播间默认深色风格（贴近抖音）。
class LiveApp extends StatefulWidget {
  final String initialLocation;

  /// 宿主当前 ThemeData。从主 App「发现 → 直播」进入时传入，使直播广场
  /// 跟随宿主明暗模式与自定义强调色；独立运行 LiveApp 时为空，保持默认深色。
  final ThemeData? hostTheme;

  const LiveApp({super.key, this.initialLocation = '/live', this.hostTheme});

  @override
  State<LiveApp> createState() => _LiveAppState();
}

class _LiveAppState extends State<LiveApp> {
  late final GoRouter _router = createLiveRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hostTheme = widget.hostTheme;
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'N42 Live',
      // 宿主主题已确定明暗与强调色：themeMode 选 light 以直接使用 [theme]。
      // 无宿主主题（独立入口）时仍走默认深色直播间风格。
      themeMode: hostTheme == null ? ThemeMode.dark : ThemeMode.light,
      theme: hostTheme ?? ThemeAdapter.buildLight(ThemeAdapter.defaultAccent),
      darkTheme: ThemeAdapter.buildDark(ThemeAdapter.defaultAccent),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        S.delegate,
        chat_l10n.S.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      routerConfig: _router,
    );
  }
}
