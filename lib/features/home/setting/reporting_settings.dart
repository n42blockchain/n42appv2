import 'package:flutter/material.dart';

import 'automatic_reports.dart';

class ReportingSettings extends StatelessWidget {
  const ReportingSettings({super.key, required this.reports});
  final AutomaticReports reports;

  @override
  Widget build(BuildContext context) {
    final zh = Localizations.localeOf(context).languageCode == 'zh';
    final host = reports.destination?.host;
    return ListenableBuilder(
      listenable: reports,
      builder: (context, _) => Scaffold(
        appBar: AppBar(title: Text(zh ? '使用统计' : 'Usage analytics')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              zh
                  ? '帮助 N42 改进钱包与聊天体验'
                  : 'Help N42 improve wallet and chat quality',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              zh
                  ? '自愿开启后，本次会话会自动向 N42（$host）发送操作类别、结果、耗时区间、次数、UTC 日期和随机报告编号。聊天质量每格至少 5 次才发送。不会发送地址、金额、账户标识或消息内容。接收服务能看到连接 IP。'
                  : 'Opting in automatically sends action types, results, duration ranges, counts, UTC date and random report IDs to N42 ($host) this session. Chat requires 5 samples per bucket. No wallet addresses, amounts, account IDs or message content are included. The service can see your connection IP.',
            ),
            const SizedBox(height: 12),
            Text(
              zh
                  ? '汇总保留 90 天，去重编号最多保留 7 天。可随时关闭并清除待发数据。已接收的汇总无法单独撤回。锁定、切换钱包、退出或 UTC 跨日后需重新开启。'
                  : 'Totals are kept for 90 days and report IDs for up to 7 days. Turn off anytime to discard pending data. Received totals cannot be withdrawn individually. Opt in again after locking, switching wallets, signing out or a new UTC day.',
            ),
            const Divider(height: 32),
            for (final chat in [false, true])
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  chat
                      ? (zh ? '自动发送聊天质量统计' : 'Send chat quality summaries')
                      : (zh ? '自动发送钱包与页面统计' : 'Send wallet and page summaries'),
                ),
                value: reports.enabled(chat),
                onChanged: host == null
                    ? null
                    : (v) => reports.setEnabled(chat, v),
              ),
          ],
        ),
      ),
    );
  }
}
