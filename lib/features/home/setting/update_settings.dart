import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const _channel = MethodChannel('ai.n42.www/updates');

class UpdateStatus {
  final String channel;
  final bool enabled;
  final bool allowed;
  final int ready;
  final bool requiredUpdate;
  const UpdateStatus(
    this.channel,
    this.enabled,
    this.allowed,
    this.ready, {
    this.requiredUpdate = false,
  });

  Future<bool> belowMinimum() async {
    if (channel != 'website') return false;
    try {
      return await _channel.invokeMethod<bool>('minimum') == true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<UpdateStatus?> read() async {
    try {
      final state = await _channel.invokeMapMethod<String, dynamic>('status');
      if (state == null) return null;
      return UpdateStatus(
        state['channel'] as String,
        state['enabled'] == true,
        state['allowed'] == true,
        state['ready'] as int? ?? 0,
        requiredUpdate: state['required'] == true,
      );
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  bool get usesStoreVersion => channel == 'play' || channel == 'appStore';

  Future<bool> openStore() async {
    if (channel == 'play') {
      try {
        if (await _channel.invokeMethod<bool>('playUpdate') == true) {
          return true;
        }
      } on PlatformException {
        // Open the listing if the Play update service is unavailable.
      } on MissingPluginException {
        // Older native hosts only support the store link.
      }
    }
    final links = switch (channel) {
      'play' => ['https://play.google.com/store/apps/details?id=ai.n42.www'],
      'appStore' => ['https://apps.apple.com/app/id6738644072'],
      'testFlight' => [
        'itms-beta://',
        'https://apps.apple.com/app/id899247664',
      ],
      _ => <String>[],
    };
    for (final link in links) {
      try {
        if (await launchUrl(
          Uri.parse(link),
          mode: LaunchMode.externalApplication,
        )) {
          return true;
        }
      } on PlatformException {
        continue;
      }
    }
    return false;
  }
}

class UpdateSettings extends StatefulWidget {
  const UpdateSettings({super.key});

  static Future<void> open(BuildContext context) => Navigator.of(context)
      .push<void>(MaterialPageRoute(builder: (_) => const UpdateSettings()));

  @override
  State<UpdateSettings> createState() => _UpdateSettingsState();
}

class _UpdateSettingsState extends State<UpdateSettings>
    with WidgetsBindingObserver {
  UpdateStatus? _status;
  bool _busy = false;
  bool _failed = false;
  bool _current = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final status = await UpdateStatus.read();
    if (!mounted) return;
    setState(() {
      _status = status;
      if (status == null) _failed = true;
    });
  }

  Future<void> _run(String method, [bool? enabled]) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
      _current = false;
    });
    try {
      if (method == 'store') {
        if (!await _status!.openStore()) _failed = true;
      } else {
        final value = await _channel.invokeMethod<Object?>(method, enabled);
        _current = method == 'check' && value == false;
        if (enabled == true && mounted && !_status!.allowed) {
          await _channel.invokeMethod<void>('permission');
        }
      }
    } on PlatformException {
      _failed = true;
    } finally {
      if (mounted) await _refresh();
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final status = _status;
    final store = switch (status?.channel) {
      'play' => 'Google Play',
      'testFlight' => 'TestFlight',
      _ => 'App Store',
    };
    return Scaffold(
      appBar: AppBar(title: Text(zh ? '自动更新' : 'Automatic updates')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (status?.channel == 'website') ...[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: status!.enabled,
                onChanged: _busy ? null : (v) => _run('configure', v),
                title: Text(
                  zh ? '自动更新官网版' : 'Automatically update the website version',
                ),
                subtitle: Text(
                  zh
                      ? '每 12 小时在非计费 Wi-Fi下检查并下载。验证签名后，系统允许时会在后台安装，否则会在钱包中提示确认。'
                      : 'Check every 12 hours on unmetered Wi-Fi. Signed updates install in the background when Android allows it. Otherwise, confirm in the wallet.',
                ),
              ),
              if (!status.allowed && (status.enabled || status.ready > 0)) ...[
                Text(
                  zh ? '在系统设置中允许 N42 Wallet 安装应用。可随时撤销。' : 'Allow installs from N42 Wallet in Android settings. You can revoke this permission anytime.',
                ),
                OutlinedButton(
                  onPressed: _busy ? null : () => _run('permission'),
                  child: Text(zh ? '打开安装权限设置' : 'Open install settings'),
                ),
              ],
              if (status.requiredUpdate)
                Text(zh ? '需要升级钱包' : 'Wallet update required'),
              if (status.ready > 0) ...[
                Text(
                  zh
                      ? '已验证更新包（${status.ready}）'
                      : 'Verified update (${status.ready})',
                ),
                FilledButton(
                  onPressed: _busy || !status.allowed
                      ? null
                      : () => _run('install'),
                  child: Text(zh ? '安装更新' : 'Install update'),
                ),
              ],
              OutlinedButton(
                onPressed: _busy ? null : () => _run('check'),
                child: Text(zh ? '立即检查并下载' : 'Check now'),
              ),
              Text(
                zh ? '手动检查会使用当前网络下载新版。' : 'Manual checks download available updates on the current network.',
              ),
              if (_current) Text(zh ? '当前已是最新版本' : 'Up to date'),
            ] else if (status != null) ...[
              Text(switch (status.channel) {
                'play' =>
                  zh ? '在 Google Play 打开 N42 Wallet，点击右上角菜单，勾选「启用自动更新」。' : 'In Google Play, open N42 Wallet. Tap the top-right menu and enable auto-update.',
                'testFlight' =>
                  zh
                      ? '在 TestFlight 中选择 N42 Wallet，开启「自动更新」。测试版由 Apple 分发，和正式版独立设置。'
                      : 'Select N42 Wallet in TestFlight and turn on Automatic Updates. Apple manages beta updates separately.',
                _ =>
                  zh
                      ? '打开 iPhone「设置」→「App」→「App Store」，开启「App 更新」。较早的系统可直接在「设置」中找到 App Store。'
                      : 'Go to Settings → Apps → App Store and turn on App Updates. On earlier iOS versions, find App Store directly in Settings.',
              }),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _busy ? null : () => _run('store'),
                child: Text(zh ? '打开 $store' : 'Open $store'),
              ),
            ],
            if (_busy || status == null && !_failed)
              const LinearProgressIndicator(),
            if (_failed)
              Text(
                zh
                    ? '操作未完成，请稍后重试。'
                    : 'Could not complete the request. Please try again.',
              ),
          ],
        ),
      ),
    );
  }
}
