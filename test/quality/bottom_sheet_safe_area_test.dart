import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// 底部弹层安全区守护。
///
/// iPhone 灵动岛/横屏状态栏位于屏幕右侧时，`showModalBottomSheet` 默认
/// `useSafeArea: false`，只把 builder 内容包进 SafeArea，弹层背景 Material
/// 仍全宽绘制，会盖住右侧状态栏。统一要求所有调用显式 `useSafeArea: true`。
void main() {
  final dartFiles = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where(
        (f) =>
            f.path.endsWith('.dart') &&
            !f.path.endsWith('.g.dart') &&
            !f.path.endsWith('.freezed.dart') &&
            !f.path.contains('generated'),
      )
      .toList();

  final callPattern = RegExp(r'showModalBottomSheet(?:<[^>]*>)?\s*\(');

  test('所有底部弹层调用都设置 useSafeArea: true', () {
    final violations = <String>[];

    for (final file in dartFiles) {
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (!callPattern.hasMatch(line) || line.trimLeft().startsWith('//')) {
          continue;
        }

        // 从调用行向下找参数块结束前是否声明 useSafeArea。
        var hasSafeArea = false;
        for (var j = i + 1; j < lines.length && j <= i + 20; j++) {
          final next = lines[j];
          if (next.contains('useSafeArea')) {
            hasSafeArea = true;
            break;
          }
          if (RegExp(r'\bbuilder\s*:').hasMatch(next)) break;
        }
        if (!hasSafeArea) {
          violations.add('${file.path}:${i + 1}');
        }
      }
    }

    expect(
      violations,
      isEmpty,
      reason:
          '以下底部弹层缺少 useSafeArea: true（会遮挡右侧状态栏）：\n'
          '${violations.join('\n')}',
    );
  });
}
