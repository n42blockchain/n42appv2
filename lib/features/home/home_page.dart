import 'setting/update_settings.dart';

import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/utils/responsive_utils.dart';
import 'package:n42_wallet/features/home/widgets/adaptive_home_layout.dart';
import 'package:n42_wallet/shared/domain/entities/device_login_info.dart';
import 'package:n42_wallet/features/mining_v1/pages/mining_home_page.dart';
import 'package:n42_wallet/features/widgets/dialog_widget/device_login_dialog.dart';
import 'package:n42_wallet/features/home/home_draw_page.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_background.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_today_v2.dart';
import 'package:n42_wallet/features/mining_v3/pages/mining_v3_page.dart';
import 'package:n42_wallet/core/enums/mining_engine_kind.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_page.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_chat/n42_chat.dart';
import 'package:n42_wallet/features/widgets/terms_of_service_widget.dart';
import 'package:n42_wallet/features/home/api/version_api.dart';
import 'package:n42_wallet/features/home/widgets/check_version_alert.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';

part 'home_page_navigation.dart';

/// Home Page - Migrated to Riverpod
///
/// Uses ConsumerStatefulWidget with WidgetsBindingObserver for:
/// - Home tab index via homeTabIndexProvider
/// - App lifecycle management
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with WidgetsBindingObserver {
  final GlobalKey _tabTwo = GlobalKey();
  final GlobalKey _tabThree = GlobalKey();
  final GlobalKey _tabFour = GlobalKey();
  final GlobalKey _tabFive = GlobalKey();
  final GlobalKey _tabSix = GlobalKey();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool? showTermsOfService;
  StreamSubscription? _deviceLoginSubscription;
  bool _isDeviceLoginDialogShowing = false;

  /// Tabs opened so far. Earn and Market load their own data when they mount,
  /// so they wait for the first visit instead of fetching during startup.
  /// Mining mounts right away: it learns the wallet from startup events.
  final Set<int> _visitedTabs = {};

  Widget _onFirstVisit(int index, Widget page) =>
      _visitedTabs.contains(index) ? page : const SizedBox.shrink();

  /// Build pages list (不包含 Chat，Chat 作为独立页面跳转)
  List<Widget> _buildPages() {
    final hasEarn = defaultTargetPlatform == TargetPlatform.android;
    final engine = ref.watch(miningEngineKindProvider);
    return [
      const KeyedSubtree(
        key: ValueKey<String>('home_content_wallet'),
        child: WalletPage(),
      ),
      KeyedSubtree(
        key: const ValueKey<String>('home_content_mining'),
        child: switch (engine) {
          MiningEngineKind.v1 => const MiningHomePage(),
          MiningEngineKind.v2 => const MiningTodayV2(),
          MiningEngineKind.v3 => const MiningV3Page(),
        },
      ),
      if (hasEarn)
        KeyedSubtree(
          key: const ValueKey<String>('home_content_earn'),
          child: _onFirstVisit(2, const EarnPage()),
        ),
      // 行情页四合一（热门/搜索/自选/新闻），双平台一致。
      // 背景：正式发布的 iOS 版本即含 MarketPage（已过 App Store 审核），
      // 2026-05-14（74550da8）曾把它全平台误换成纯 NewsPage——提交名
      // 'restore news localization' 却换掉了整页；2026-07-03 恢复。
      // News 功能由页内 News tab 覆盖，勿再替换。
      KeyedSubtree(
        key: const ValueKey<String>('home_content_market'),
        child: _onFirstVisit(hasEarn ? 3 : 2, const MarketPage()),
      ),
    ];
  }

  /// 跳转到聊天页面（使用 N42Chat 插件）
  void _navigateToChat() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => N42Chat.chatWidget()));
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ref.listenManual(homeTabIndexProvider, (_, index) {
      final market = defaultTargetPlatform == TargetPlatform.android ? 3 : 2;
      LocalAnalytics.instance.view(
        index == 0
            ? Surface.wallet
            : index == market
            ? Surface.market
            : null,
      );
    });
    _listenDeviceLogin();
    initData();
  }

  void _listenDeviceLogin() {
    _deviceLoginSubscription = eventBus.on<EventPublic>().listen((event) {
      if (event.type == EventPublicType.deviceLoginDetected &&
          event.param is DeviceLoginInfo &&
          !_isDeviceLoginDialogShowing &&
          mounted) {
        _showDeviceLoginDialog(event.param as DeviceLoginInfo);
      }
    });
  }

  Future<void> _showDeviceLoginDialog(DeviceLoginInfo info) async {
    _isDeviceLoginDialogShowing = true;
    try {
      await deviceLoginDialog(context, info);
    } finally {
      _isDeviceLoginDialogShowing = false;
    }
  }

  Future<void> initData() async {
    showTermsOfService = await SPUtil().getShowTermsOfService();
    if (!mounted) return;
    setState(() {});
    if (AppGlobals.userInfo == null) return;

    AppGlobals.login(AppGlobals.userInfo!);

    // 启动后延迟 2 秒检查版本更新，避免阻塞主界面渲染
    Future.delayed(const Duration(seconds: 2), _checkVersionOnStartup);
  }

  int _promptedBuild = 0;
  bool _checkedMinimum = false;

  Future<void> _promptWebsiteUpdate() async {
    if (!AppConfig.isOpenAppUpdate || !mounted || !Platform.isAndroid) return;
    final status = await UpdateStatus.read();
    if (!mounted || status == null || status.channel != 'website') return;
    var mandatory = status.requiredUpdate;
    if (!_checkedMinimum && !mandatory) {
      _checkedMinimum = true;
      mandatory = await status.belowMinimum();
    }
    if (!mounted ||
        (!mandatory && (!status.enabled || status.ready <= _promptedBuild)) ||
        WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    _promptedBuild = status.ready;
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final open = await showDialog<bool>(
      context: context,
      barrierDismissible: !mandatory,
      builder: (context) => PopScope(
        canPop: !mandatory,
        child: AlertDialog(
          title: Text(
            mandatory
                ? (zh ? '需要升级钱包' : 'Wallet update required')
                : (zh ? '钱包更新已就绪' : 'Wallet update ready'),
          ),
          content: Text(
            mandatory
                ? (zh
                      ? '当前版本低于最低支持版本。请前往自动更新页面升级。'
                      : 'This build is no longer supported. Open Automatic updates to upgrade.')
                : zh
                ? '版本 ${status.ready} 已通过校验。请在自动更新页面确认安装。'
                : 'Build ${status.ready} has been verified. Review it in Automatic updates.',
          ),
          actions: [
            if (!mandatory)
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(zh ? '稍后' : 'Later'),
              ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(zh ? '查看更新' : 'Review update'),
            ),
          ],
        ),
      ),
    );
    if (open == true && mounted) await UpdateSettings.open(context);
  }

  /// 冷启动版本检查。
  /// - 强制更新（isForce=true）：弹出不可关闭的对话框，用户必须更新才能继续使用。
  /// - 可选更新：静默（不弹窗），让用户在 About 页面主动查看。
  Future<void> _checkVersionOnStartup() async {
    if (!AppConfig.isOpenAppUpdate || !mounted) return;
    try {
      final status = await UpdateStatus.read();
      if (status?.channel == 'website') {
        await _promptWebsiteUpdate();
        return;
      }
      if (status?.usesStoreVersion != true) return;
      final packageInfo = await PackageInfo.fromPlatform();
      final versionInfo = await VersionApi().getVersionInfo();
      if (versionInfo == null || !mounted) return;

      final serverCode = versionInfo.versionCode;
      final localCode = int.tryParse(packageInfo.buildNumber) ?? 0;
      if (serverCode == null || serverCode <= localCode) return;

      // 仅在强制更新时主动弹窗；可选更新让用户自行去 About 页查看
      if (versionInfo.isForce != true) return;

      if (!mounted) return;
      showDialog(
        context: context,
        barrierDismissible: false, // 强制更新不允许点外部关闭
        builder: (_) => CheckVersionAlert(
          newVersion: versionInfo.versionName ?? '',
          updateTitle: versionInfo.updateTitle ?? '',
          introduction: versionInfo.updateContent ?? '',
          isForce: 1,
        ),
      );
    } catch (_) {
      // 版本检查失败绝不 crash App
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _deviceLoginSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final homeCurrentIndex = ref.watch(homeTabIndexProvider);
    final tabCount = defaultTargetPlatform == TargetPlatform.android ? 4 : 3;
    final safeIndex = homeCurrentIndex.clamp(0, tabCount - 1);
    _visitedTabs.add(safeIndex);
    final pages = _buildPages();

    return KeyedSubtree(
      key: const ValueKey<String>('home_page'),
      child: Scaffold(
        key: _scaffoldKey,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Stack(
            children: [
              AdaptiveHomeLayout(
                content: IndexedStack(index: safeIndex, children: pages),
                sideNavigation: buildNavigationRail(safeIndex),
                bottomNavigation: buildBottomNavBar(context),
              ),
              if (showTermsOfService == false)
                Positioned.fill(
                  child: TermsOfServiceWidget(
                    '${AppConfig.apiUrl['n42Browser']}/static/terms_of_use.html',
                    agreeCallBack: () {
                      SPUtil().setShowTermsOfService(true);
                      showTermsOfService = true;
                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
        // 默认20 不容易触发 这里调整到60
        drawerEdgeDragWidth: 60.0,
        drawer: const Drawer(
          backgroundColor: Colors.transparent,
          child: HomeDrawPage(),
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      MiningBackground().backgroundEnd();
      unawaited(_promptWebsiteUpdate());
    }
  }
}
