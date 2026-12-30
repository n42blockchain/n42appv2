# 输入框封装统一方案（已执行）

依据：`audit_results/input_fields_inventory.md`、`docs/DESIGN_SYSTEM.md` §2.3、`docs/UI_POLISH_PROGRESS.md`（2026-06-19 Phase 2「输入框收敛延后」决策）。

## 1. 目标

- **唯一通用入口**：`lib/core/design_system/widgets/app_text_field.dart` 中的 `AppTextField`，扩展后承接 A/B/C 三类通用封装（22 + 46 + 8 = 76 处调用）。
- **业务组件留在原地**：带业务逻辑的封装（ENS 校验、书签表单、直播弹幕节流）不强行搬目录，但内部只允许调用 `AppTextField`，不再手写 `InputDecoration`（直播间深色叠层为 §1.1 例外）。
- **先统一实现，再统一调用**：旧封装先保留同名薄转发，避免一次性改 80+ 处调用点带来回归风险；全部迁移完成后删除旧文件。

## 2. 文件归置 / 合并 / 删除清单

| 现有组件（位置） | 处置 | 目标位置 | 影响面 |
|---|---|---|---|
| `AppTextField`（`core/design_system/widgets/app_text_field.dart`） | 扩展为唯一核心实现 | 原位，`design_system.dart` 已导出 | 22 处调用无需改签名 |
| `textFieldStyle2` / `textFieldStyle3`（`features/widgets/text_field_widget.dart`） | **合并**进 `AppTextField`；先留 `@Deprecated` 薄转发，最终删文件 | `core/design_system/widgets/app_text_field.dart` | 46 处调用 + `test/core/design_system/apple_ui_test.dart:226,232` |
| `CommInput`（`features/widgets/comm_input.dart`） | **合并**为 `AppTextField` 的 `password` 预设；先薄转发，最终删文件 | 同上 | 8 处调用 + `tips_dialog_4.dart:58` |
| `ViewPwdIcon`（`features/widgets/view_pwd_icon.dart`） | **迁入**设计系统（仅被 `CommInput` 使用），保留显隐语义标签与 44pt 触控区 | `core/design_system/widgets/app_password_toggle.dart` | 并入统一组件内部 |
| `EnsAddressField`（`features/wallet/widgets/ens_address_field.dart`） | **删除**：0 处实例化，仅 3 处残留 import | — | 删除 `test/features/wallet/widgets/ens_address_field_behavior_test.dart`；清理 `wallet_chain_send.dart:28`、`wallet_chain_send_form.dart:7`、`wallet_chain_send_ens.dart:8` 的 import |
| `BrowserCollectionFormField`（`features/browser/widgets/browser_collection_form_field.dart`） | 保留业务壳（label / errorMessage / 焦点跳转），内部改调 `AppTextField` | 原地 | 2 处调用 |
| `EnsSearchBar`（`features/wallet/widgets/ens/ens_search_bar.dart`） | 保留 ENS 校验与 `.eth` 后缀壳，内部改调 `AppTextField(prefix/suffix)` | 原地 | 1 处调用 |
| `DanmuInputBar`（`features/live/presentation/widgets/danmu_input_bar.dart`） | 保留（发送节流 + 深色叠层例外），样式改走 token 并注释例外 | 原地 | 1 处调用 |
| `changeEmailInputDeco`、`_borderlessInputDecoration` | 由统一组件 `variant` 取代后**删除** | — | 改邮箱 2 处、质押 2 处 |

最终目录（不新建 `input/` 子目录，避免改动所有 import 路径）：

```
lib/core/design_system/widgets/
  app_text_field.dart        # 唯一通用输入入口（含变体、动作槽、提示）
  app_password_toggle.dart   # 由 view_pwd_icon.dart 迁入，密码显隐按钮
```

## 3. 统一组件 API 与优化点

**变体枚举 `AppTextFieldVariant`**
- `standard`：现状 `OutlineInputBorder(brMd)` + `bgSurface` + 聚焦 `brand` + 错误 `danger`，minHeight 44（默认）
- `filled`：无描边填色，用于表单内嵌字段
- `borderless`：清空全部 5 种 border 状态，用于金额 / 兑换 / 搜索（外层容器提供底色）
- `password`：`headline` 大字号 + 显隐按钮，承接 `CommInput`

**参数补齐**（依据实际调用频次统计，缺失项均来自 B/C 调用点）
- 基础：`controller`、`focusNode`、`hint`、`label`、`errorText`、`message`、`errorMessage`（带图标错误行）、`enabled`、`readOnly`、`autofocus`
- 输入：`keyboardType`、`textInputAction`、`inputFormatters`、`maxLength`、`maxLines`、`obscureText`、`onChanged`、`onSubmitted`、`onEditingComplete`
- 外观：`variant`、`style`、`hintStyle`、`fontSize`、`contentPadding`、`borderRadius`、`bgColor`、`boxShadow`、`minHeight`
- 槽位：`prefix`、`suffix`、`actions`（取代 `rightWidget1..3` + `rightOnTap1..3`，可点项自动套 44pt 命中区与透明 `Material` 承接 ripple）

**顺带修复的优化**
1. 聚焦态自管理：现有 `_resolveColors` 依赖 `focusNode.hasFocus` 且需父级 rebuild 才更新；统一组件内部 `FocusNode.addListener` / `Focus` 自行驱动聚焦描边。
2. 集中处理全局 `InputDecorationTheme` 边框泄漏：把"逐状态清空 border"的逻辑收进 `borderless` / `filled` 变体，业务侧不再重复写 4～5 行 `InputBorder.none`。
3. 继承 `textFieldStyle2/3` 已落地的 HIG 修复：`_FieldAction` 44pt 最小命中区 + 透明 Material、`isCollapsed` + 单行 `textAlignVertical.center`、错误文案 `_dangerText` 对比度保障、显隐按钮语义标签（`g_a11y_show/hide_password`）。

## 4. 分阶段执行与验收

| 阶段 | 内容 | 验收 |
|---|---|---|
| **P0 删死代码** | 删除 `EnsAddressField` + 其单测 + 3 处无用 import | `flutter analyze --no-fatal-infos`、`flutter test test/features/wallet/widgets/` |
| **P1 统一实现** | 扩展 `AppTextField`；迁入 `ViewPwdIcon`；`textFieldStyle2/3`、`CommInput` 改为薄转发 | 76 处旧调用行为不变；`flutter test test/core/design_system/`（含 `apple_ui_test.dart`） |
| **P2 低风险迁移** | E1 描边式 18 处、`BrowserCollectionFormField` / `EnsSearchBar` 内部、`changeEmailInputDeco` / `_borderlessInputDecoration` 2 处 | 亮/暗 × 100%/130% 截图核对（改邮箱、ENS、书签） |
| **P3 高风险迁移** | B/C 的 54 处（20+ 链发送表单、create_password、keystore、备份等）按模块替换，替换完删除薄转发和两个旧文件 | 逐模块 analyze + 单测 + 发送页/密码页截图核对；覆盖 `tips_dialog_4` |
| **P4 收口主题** | 统一 `InputDecorationTheme`（`theme_adapter.dart:301-338`），清理 E2/E3 裸控件 | 全量 `flutter analyze` + `flutter test`，双主题基线对比 |

## 5. 需确认的决策点

1. **迁移方式**：推荐「P1 薄转发兼容 → 分批替换 → 删除旧文件」；若希望一次性全量替换，可合并 P1/P3，但改动面约 80 处调用点。
2. **本次范围**：建议本轮只做 P0～P2（封装归置 + 合并 + E1 描边式替换），E2/E3 的 38 处无边框/金额输入框留到 P4，避免视觉一次性大改。是否要一口气做到 P4？
3. **全局主题**：是否同步修改 `InputDecorationTheme`？会影响所有未显式设边框的输入框，建议单独一批并先留双主题截图基线。
4. **删除 `EnsAddressField` 及其单测**：已确认 0 处实例化，是否直接删除？

---

## 执行结果（2026-12-29）

已按 P0～P4 全部完成（代码改动未提交）：

- **删除**：`EnsAddressField`（含其单测与 3 处残留 import），并将同文件中仍在使用的 `EnsResolveStatus` 枚举迁至 `lib/features/wallet/widgets/ens/ens_resolve_status.dart`；删除 `text_field_widget.dart`、`comm_input.dart`、`view_pwd_icon.dart`。
- **统一**：`AppTextField` 扩展 4 种 variant（standard / filled / borderless / password）+ `AppFieldAction` 动作槽 + 聚焦态自管理 + 补齐参数；`ViewPwdIcon` 迁入 `app_password_toggle.dart`；`AppColorTokens` 新增 `bgField` / `fieldBorder` / `hint` getter。
- **迁移**：46 处 `textFieldStyle2/3` + 8 处 `CommInput` + `apple_ui_test.dart` 2 处全部改为 `AppTextField`；`BrowserCollectionFormField`、`EnsSearchBar` 内部委托 `AppTextField`；`DanmuInputBar` 标注 §1.1 深色叠层例外。
- **验证**：`flutter analyze --no-fatal-infos` → 0 error / 0 warning（840 条既有 info）；`flutter test` → 8710 passed / 129 skipped / 0 failed；`dart format` 已过。

### P4 收口主题与页面级裸控件（2026-12-29）

- **`AppTextField` 扩展**：新增 `flat` 变体（清空 5 种 border 但保留 `InputDecoration` 的填充 / padding / 圆角 / 前后图标排版，替代逐状态清空的样板代码）；补齐 `autocorrect`、`enableSuggestions`、`autofillHints`、`minLines`、`expands`、`validator`（按需切 `TextFormField`）、`onTap`、`focusedBorderColor` / `errorBorderColor`、`isDense` / `counterText` / `labelStyle` / `suffixText` 等参数；底层统一为 `_buildField`。
- **迁移 58 处页面级裸控件**（45 个文件）：E1 描边 19、E2 自绘无边框 22、E3 继承全局主题 16、E4 `CupertinoTextField` 1 → 全部改为 `AppTextField.standard` 或 `.flat`；`lib/` 下裸 `TextField` / `TextFormField` / `CupertinoTextField` 归零（仅剩 `app_text_field.dart` 自身与 `DanmuInputBar` §1.1 深色叠层例外）。
- **删除 4 个局部 decoration helper**：`changeEmailInputDeco`、`_amountDecoration`、`_noBorderDecoration`、`_borderlessInputDecoration`；`lib/` 下 `InputBorder.none` 样板仅在统一组件内部出现。
- **全局主题收口**：`theme_adapter.dart` 删除 `buildLight` / `buildDark` 遗留的 `UnderlineInputBorder` 定义，统一在 `_finish` 注入 6 种状态的 `OutlineInputBorder`（补齐 `border` / `disabledBorder`），消除下划线边框泄漏。
- **测试适配**：`change_email_page_interaction_test.dart` 的 helper 直测改为组件级 decoration 断言；`local_payment_lab_page_test.dart` / `local_packet_lab_page_test.dart` 新增 `field()` helper 取 `AppTextField` 内部 `TextField`，避免 key 强转失败。
- **验证**：`dart format` 已过；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（841 条既有 info）；`flutter test` → 8710 passed / 129 skipped / 0 failed。
