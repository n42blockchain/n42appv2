import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:n42_chat/n42_chat.dart' show ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'diagnostic_report.dart';

/// Development-only view. No network transport.
class LocalDiagnostics extends StatefulWidget {
  const LocalDiagnostics({super.key});

  @override
  State<LocalDiagnostics> createState() => _LocalDiagnosticsState();
}

class _LocalDiagnosticsState extends State<LocalDiagnostics> {
  final metrics = LocalAnalytics.instance;

  Future<void> _export(bool chat, bool zh) async {
    final subject = chat
        ? (zh ? '聊天质量' : 'Chat quality')
        : (zh ? '钱包与页面' : 'Wallet and pages');
    final approved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(zh ? '结束并导出 · $subject' : 'End and export · $subject'),
        content: Text(
          zh
              ? '只导出所选类别的统计、UTC 日期和随机报告编号。质量指标每格至少 5 次。确认后该类别停止并清空，即使取消保存也无法恢复。文件未加密，请保存到本机并在导入后删除。'
              : 'Only the selected counters, UTC date and a random report ID are included. Quality buckets require 5 samples. Confirming ends and clears this collection even if saving is cancelled. Save locally and delete the unencrypted file after import.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(zh ? '取消' : 'Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(zh ? '结束并导出' : 'End and export'),
          ),
        ],
      ),
    );
    if (!mounted || approved != true) return;
    final report = DiagnosticReport.take(chat: chat);
    final messenger = ScaffoldMessenger.of(context);
    if (report == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(zh ? '没有符合条件的统计' : 'No eligible samples')),
      );
      return;
    }
    setState(() {});
    try {
      await FilePicker.saveFile(
        fileName: 'n42-${report['scope']}-${report['id']}.json',
        mimeType: 'application/json',
        bytes: const Utf8Encoder().convert(jsonEncode(report)),
      );
    } catch (_) {
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(zh ? '统计文件保存失败' : 'Report could not be saved'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final rows = {
      for (final e in metrics.views.entries)
        'surface_view · ${e.key.name}': e.value,
      for (final e in metrics.snapshot.entries)
        '${DiagnosticReport.name(e.key.$1)} · ${e.key.$2.name} · ${e.key.$3.name}':
            e.value,
      for (final e in ChatQuality.snapshot.entries)
        'chat_${DiagnosticReport.name(e.key.$1)} · ${e.key.$2.name} · ${e.key.$3.name}':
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
          for (final chat in [false, true])
            if (chat ? ChatQuality.enabled : metrics.enabled)
              ListTile(
                leading: const Icon(Icons.download_outlined),
                title: Text(
                  chat
                      ? (zh ? '导出聊天质量汇总' : 'Export chat quality totals')
                      : (zh ? '导出钱包统计' : 'Export wallet totals'),
                ),
                onTap: () => _export(chat, zh),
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
