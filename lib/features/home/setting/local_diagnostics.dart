import 'package:flutter/material.dart';
import 'package:n42_chat/n42_chat.dart' show ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';

/// Development-only view. Data never leaves the process.
class LocalDiagnostics extends StatefulWidget {
  const LocalDiagnostics({super.key});

  @override
  State<LocalDiagnostics> createState() => _LocalDiagnosticsState();
}

class _LocalDiagnosticsState extends State<LocalDiagnostics> {
  final metrics = LocalAnalytics.instance;

  String _name(Enum value) => value.name.replaceAllMapped(
    RegExp('[A-Z]'),
    (m) => '_${m[0]!.toLowerCase()}',
  );

  @override
  Widget build(BuildContext context) {
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final rows = {
      for (final e in metrics.views.entries)
        'surface_view · ${e.key.name}': e.value,
      for (final e in metrics.snapshot.entries)
        '${_name(e.key.$1)} · ${e.key.$2.name} · ${e.key.$3.name}': e.value,
      for (final e in ChatQuality.snapshot.entries)
        'chat_${_name(e.key.$1)} · ${e.key.$2.name} · ${e.key.$3.name}':
            e.value,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(zh ? '本机统计' : 'Local metrics'),
        actions: [
          IconButton(
            tooltip: zh ? '刷新' : 'Refresh',
            onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: zh ? '关闭并清空' : 'Disable and clear',
            onPressed: () => setState(metrics.reset),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              zh
                  ? '仅在本次会话内统计操作结果和耗时区间，每格最多 100 次。不记录地址、金额或消息内容。不会上传。关闭开关即清除该项。'
                  : 'Session only. Counts outcomes and latency ranges, capped at 100 per bucket. No addresses, amounts, message content or uploads. Turning a switch off clears its data.',
            ),
          ),
          SwitchListTile(
            title: Text(zh ? '钱包与页面' : 'Wallet and pages'),
            value: metrics.enabled,
            onChanged: (v) => setState(() => metrics.enabled = v),
          ),
          SwitchListTile(
            title: Text(zh ? '聊天质量' : 'Chat quality'),
            value: ChatQuality.enabled,
            onChanged: (v) => setState(() => ChatQuality.enabled = v),
          ),
          for (final row in rows.entries)
            ListTile(
              title: Text(row.key),
              trailing: Text(row.value.toString()),
            ),
        ],
      ),
    );
  }
}
