# 钱包转账页视觉与输入框优化方案（待确认）

> 目标：在不改动转账业务逻辑的前提下，把 `lib/features/wallet/pages/send/` 的输入框与页面容器收敛到 `docs/DESIGN_SYSTEM.md` §2.3 及全 app 已完成的统一风格（规范描边 + 语义色令牌 + `AppCard`）。

## 1. 现状盘点

### 1.1 页面结构
- 统一入口 `lib/features/wallet/pages/send/unified_send_page.dart`：`UnifiedSendPage` 按 `SendProfile`（`evm` / `utxo` / `xrp` / `memo`）路由到 13 个链发送页；`wallet_page.dart` 另有一处直达 `WalletChainSend`。
- `lib/features/wallet/pages/send/` 共 52 个 Dart 文件；EVM 主表单集中在 `wallet_chain_send_form.dart`（`SendToWidget` / `SendNoteWidget` / `SendAmountWidget`），各链在 `wallet_chain_send_*_widgets.dart` 中各维护一套近似实现。

### 1.2 输入框差异（精确扫描）
`send/` 下共 **35 处 `AppTextField`**：`filled` 28 处、`flat` 7 处、**`standard` 0 处**。

| 差异项 | 现状 |
|---|---|
| 容器套娃 | `filled` 自身绘制 `bgSurface` + 阴影容器，外层又套 `containerStyle1`（同样是 `bgSurface` + 阴影），形成双层同色卡片；聚焦/报错时输入框本体没有描边反馈 |
| 高度 | `height` 28 处：`85.0`×11（地址框）、`60.0`×12（金额框）、`54.0`×5（备注/Tag） |
| 字号 | `fontSize` 15 处：`displayXl`×10、`displayLg`×1、`headline`×2、`amountFontSize`×2，各链金额字号不一致 |
| 样式覆盖 | `bgColor` 29、`hintStyle` 18、`borderRadius` 12、`boxShadow` 11、`messageMargin` 11、`contentPadding` 5、`style` 22 |
| 内嵌动作 | `actions` 22 处：MAX 按钮至少 3 套实现（`_MaxButton` 30pt Ink 胶囊 / BTC 自绘容器 / 其它链变体），地址簿按钮 `Icons.add` 30×30，配色用旧键 `mainBlueColor` / `mainWhiteColor` |
| 旧主题键 | **22 个文件**残留 `AppThemeKeys` / `theme_adapter` / `containerStyle1`：`textFieldHintColor`、`mainWhiteColor`、`mainBlueColor`、`itemBgColor`、`errorTextColor` 等，不能完整跟随主题与自定义强调色 |
| 错误呈现 | 走 `errorMessage` + `messageMargin` 的自绘提示行，缺少规范 `danger` 描边 |
| 其它 | 8 处裸 `TextButton` / `TextButton.icon`；卡片 `containerStyle1`（`brMd` 12 + 微阴影）与规范 `AppCard`（`brXl` + `elevCard`）并存 |

### 1.3 与全 app 风格的落差
钱包主页搜索框、ENS、AA、NFT、行情、DEX 等已收敛到 `AppTextField(variant: standard)`：`bgSurface` 填充 + `c.border` 描边、聚焦 `brand`、错误 `danger` + 下方红字，`AppColorTokens` 语义色、44pt 命中区。转账页仍是上一代「浅色无边框卡片 + 自绘阴影 + 旧主题键」外观，是主流程里风格最旧的页面之一。

---

## 2. 优化原则
1. **只做表现层重构**：不改校验规则、防抖、焦点顺序、键盘处理、ENS 解析、支付请求金额锁定（`isAmountLocked`）。
2. **唯一输入入口**：`AppTextField(variant: standard)`（密码/隐藏口令按 `password` / `obscure` 规范保留）。
3. **唯一卡片入口**：`AppCard`（`brXl` + 亮色无描边阴影 / 深色 1px 描边），替代 `containerStyle1`。
4. **唯一色源**：`AppColorTokens`，清退 `AppThemeKeys`。
5. **收敛样式覆盖**：删除各链逐页复刻的 `height` / `bgColor` / `boxShadow` / `borderRadius` / `hintStyle`，让组件默认值生效（避免「换了控件但外观没变」）。

---

## 3. 分阶段方案

### P0 · 补齐 `AppTextField` 组件能力（前置阻塞）
当前 `_buildStandard` 仅渲染 `suffixIcon`，`actions` / `leftWidget` 只在 `_buildDecorated`（filled/flat/password/borderless）生效，导致转账页的 MAX、地址簿按钮无法迁到规范描边框。

1. `_buildStandard` 增加 `actions` 与 `leftWidget` / `prefix` 渲染，与 `suffix` 合并进 `suffixIcon` 区域，沿用 44pt 命中区。
2. 增加内嵌操作语义参数（如 `maxLabel` + `onMaxTap` + `locked`），统一 MAX 胶囊视觉：`brandFill` 底 + `onBrandFill` 文案 + `AppRadius.brPill`，与 DEX / Bridge 一致，删除各链 13 套重复实现。
3. `standard` 下统一 `errorText` / `errorMessage` → `danger` 描边 + 下方 `caption` 红字，去掉页面级 `messageMargin` 覆盖。
4. 金额大字场景：完善 `contentPadding` / `minHeight` / `textAlignVertical` 覆盖能力，无需 `height: 60` + `isCollapsed` 旧组合。

### P1 · 三类转账输入框统一（核心，覆盖全部 13 条链）

| 字段 | 现状 | 目标（`AppTextField.standard`） |
|---|---|---|
| **收款地址** | `filled`、`height:85`、`maxLines:3`、自绘 hint、地址簿 `Icons.add` 30pt | `maxLines:3`、`minHeight:96`、`hintStyle: AppTypography.body.copyWith(color: c.textTertiary)`；地址簿按钮走 `actions`（`brand` 图标，44pt 命中区）；ENS 解析状态条保留 |
| **转账金额** | `filled`、`height:60`、`displayXl`/`amountFontSize`、透明 `boxShadow`、自定义圆角、双层容器、各链 MAX | 统一 `fontSize: AppTypography.displayLg.fontSize`（窄屏/大字体更稳）、`maxLines:1`、`keyboardType: numberWithOptions(decimal: true)`、`textAlignVertical.center`；MAX 走 P0 统一参数；余额行 / 发款地址信息并入同一 `AppCard` |
| **备注 / Memo / Destination Tag** | `filled` 或 `flat`、`height:54/60`、`maxLines:2`、自定义计数 | `maxLines:2`、`minHeight:56`、字数计数用 `AppTypography.captionSm` + `textTertiary`、错误红描边 + 红字 |

具体动作：
- 全部 35 处 `AppTextField` 收敛为 `standard`（`wallet_security_verification_sections.dart` 的密码框保持 `obscure` + 显隐切换，可选收敛为规范描边）。
- 删除 28 处 `height`、11 处 `boxShadow`、12 处 `borderRadius`、29 处 `bgColor`、18 处 `hintStyle`、11 处 `messageMargin` 中的容器复刻覆盖；仅保留金额/地址必要的内容间距与字号。
- 涉及文件：`wallet_chain_send_form.dart`、`wallet_base_send.dart` 及 13 个 `wallet_chain_send_*_widgets.dart`、`wallet_security_verification_sections.dart`。

### P2 · 页面整体风格补齐
1. `containerStyle1` → `AppCard`；带 `onTap` 的容器改 `AppCard(onTap:)` 保留按压态，移除内层重复填色容器。
2. 22 个文件中的 `AppThemeKeys` 映射为 `AppColorTokens`：
   - `textFieldHintColor` → `textTertiary`
   - `mainWhiteColor` → `onBrandFill`
   - `mainBlueColor` → `brand`
   - `itemBgColor` → `bgSurface`
   - `mainTextColor` → `textPrimary`
   - `itemSubtitleTextColor` / `rightTextColor` → `textSecondary` / `textSubtitle`
   - `errorTextColor` → `danger`
3. 8 处裸 `TextButton` / `TextButton.icon` → `AppButton(variant: AppButtonVariant.text)`；确认弹窗内操作按 `AppDialog` 规范排布；底部固定主操作保持 `AppButtonVariant.primary` 品牌填充。
4. 区块标题统一 `AppTypography.body` + `textPrimary`，间距用 `AppSpacing.space4 / space8`；图标按钮统一 44pt 命中区（`AppTapArea` / `AppFieldAction`）。

### P3 · 测试与验收
1. 更新明确断言「无边框」的测试：`test/features/wallet/pages/send/algo_input_style_test.dart`、`fil_send_interaction_test.dart` → 改为 `standard` 规范断言（`border/enabledBorder = c.border`、`focusedBorder = c.brand`、`errorBorder = c.danger`，无嵌套外边框）。
2. 复核 `test/features/wallet/pages/send/` 下 27 个页面测试及 `test/features/wallet/evm_send_max_test.dart` 对 `TextField`、hint、ValueKey、尺寸的断言。
3. 新增转账页规范测试：地址 / 金额 / 备注三字段的描边、聚焦、错误态、MAX 动作、44pt 命中区；可选补亮/暗主题截图回归。
4. 验证：`dart format`；`flutter analyze --no-fatal-infos` → 0 error / 0 warning；`flutter test` 全量通过。

---

## 4. 预期效果与验收标准
- 转账页地址、金额、备注输入框与钱包主页搜索框、ENS、DEX 等页面共用同一套描边、圆角、聚焦/错误反馈与语义色。
- `send/` 下普通 `AppTextField` 100% 为 `standard`；`AppThemeKeys`、`containerStyle1` 在该目录归零。
- 亮/暗主题及用户自定义强调色下，输入文本、hint、MAX 胶囊、地址簿图标、错误提示均正确跟随。
- 不破坏动态字体缩放（100% / 160% / 200% / 300%）与窄屏布局；不触碰业务与签名逻辑。

## 5. 风险与边界
- 各链页 `containerStyle1` 承担了部分自定义点击/手势，迁移时需逐个确认 `onTap` 与 `InkWell` 语义保留。
- 金额字号从各链 `displayXl`/`amountFontSize` 统一为 `displayLg` 会改变视觉大小，如希望保留大金额强调，可在 P1 评审时改为统一 `displayXl` + 自适应缩排。
- 涉及测试较多，需分批迁移、按链回归，避免一次性大改导致定位困难。

---

## 6. 执行记录（2026-12-30，已确认执行）

- **P0**：`AppTextField._buildStandard` 补齐 `actions` / `leftWidget` / `prefix` 与 `suffix` 合并渲染；`_buildStandard` / `_buildFlat` 补齐 `alignVertical` 传递（修复 `standard` 下 `textAlignVertical` 未生效的问题）。MAX / 地址簿按钮通过新增共享 `lib/features/wallet/pages/send/send_form_widgets.dart`（`SendFormActions.max / addressBook`）统一视觉与 44pt 命中区，避免污染通用组件 API。
- **P1**：`send/` 下 35 处 `AppTextField` 全部收敛为 `standard`，删除全部 `height` / `boxShadow` / `borderRadius` / `bgColor` / `hintStyle` 旧色 / `messageMargin` / `isCollapsed` / `isDense` / `contentPadding` 覆盖；地址框 `maxLines:3, minHeight:96`、金额框 `displayLg + textAlignVertical.center`、备注框 `maxLines:2, minHeight:56`；ALGO / FIL 两个自绘无边框页重组为 `AppTextField.standard` + `AppCard` + `errorMessage`，扫码 / 粘贴 / MAX 全部进入 `actions`。
- **P2**：`send/` 下 `AppThemeKeys` / `theme_adapter` / `containerStyle1` 归零，12 个旧键映射到 `AppColorTokens`（`errorBgColor2→dangerBg`、`rightTextColor→success`、`mainBlueColor→brand`、`mainButtonBgColor→brandFill` 等）；8 处 `containerStyle1` → `Container(margin) + AppCard`；3 处 bool 确认弹窗 → `AppDialog.show`；10 处裸 `TextButton` → `AppButton(variant: text, expand: false)`；清理全部未使用导入与旧主题辅助函数。
- **P3**：更新 `algo_input_style_test.dart`、`fil_send_interaction_test.dart` 的旧「无边框」断言为 `standard` 规范断言；新增 `test/features/wallet/pages/send/send_form_style_test.dart` 覆盖三字段描边、尺寸、品牌动作与错误态。
- **验证**：`dart format` 57 个文件 0 changed；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（847 条既有 info）；`flutter test` → **8715 passed / 129 skipped / 0 failed**。转账页 35 处 `AppTextField` 均为 `standard`，`AppThemeKeys` / `containerStyle1` / 裸 `TextButton` / `InputBorder.none` 在该目录均归零。所有改动未提交。

---

## 7. EVM 转账页 Amount 区块再优化（2026-12-30，用户确认范围：仅 Amount）

截图定位：`WalletChainSend` → `SendAmountWidget`（`wallet_chain_send_form.dart`）。

- **问题**：`AppCard` 内嵌 `AppTextField.standard` + `Divider` + `_OwnerAddressRow`，造成双层边框、与 To/Note 左右边界错位；`0.01 N` 余额无标签易误读；初始化默认写入 `'0'` 覆盖浅色占位；缺少 USD 估值；完整发款地址折行占空间。
- **改动**：
  1. `SendAmountWidget` 去掉 `AppCard` / `Divider` / `_OwnerAddressRow`，改为与 To / Note 同宽的单个 `AppTextField.standard`（`hint: '0.00'`、`minHeight: 64`、`displayLg`），保留 `SendFormActions.max`。
  2. 标题行右侧余额改为本地化 `S.of(context).g_ui_balance_value('${balanceStringAll()} $unit')`（`Balance: 0.01 N`），`footnote + textSubtitle`。
  3. `wallet_chain_send.dart:95` 默认金额由 `'0'` 改为空串，让占位提示可见；`amountCheck` 已有空值校验分支，不影响发送流程。
  4. 输入行下新增 `_AmountMetaRow`：左 `buildUsdEquivalent`（复用 `send_utils.dart`，新增可选 `padding` 参数以对齐输入左缘，默认行为不变），右单行缩略 `From 0x8157…7e47cC`（`g_key_75` + `_shortAddress`，`captionSm + textTertiary`）。
- **测试**：`send_form_style_test.dart` 新增 Amount 结构断言（hint / 64pt 高度 / 空初始金额 / Balance 文案 / 缩略 From / 无 `SelectableText` / USD 估值）。
- **未改动（后续可选）**：To address 的扫码 / 粘贴快捷入口（页内已有 `scanQR`、`performPasteAddress`）；Max 胶囊样式保持全链一致。

### 7.1 内嵌动作间距与图标尺寸修正（同日，用户截图反馈）
- 问题：Max 胶囊宽度超过 44pt 命中区，`InputDecorator` 的 `contentPadding.right` 未作用于 `suffixIcon`，胶囊几乎贴到输入框右缘；`SendFormActions.addressBook` 误用间距令牌 `AppSpacing.space6`（12pt）作为图标尺寸，导致 To address 右侧图标偏小（其他链页为 19pt）。
- 修正 `send_form_widgets.dart`（全链共享）：
  - `SendFormActions.max`：胶囊外层水平内距改为 `AppSpacing.space8`（16pt），使胶囊距输入框右缘 16pt；锁定态锁图标尺寸由 12pt 改为 `AppSpacing.space12`（24pt）。
  - `SendFormActions.addressBook`：图标尺寸改为 `AppSpacing.space12`（24pt，44pt 命中区内），并加右侧 `AppSpacing.space4`（8pt）内距，使图标右缘约 18pt，与 Max 胶囊视觉对齐。
- `send_form_style_test.dart` 补断言：地址簿图标 24pt、Max 文案距输入框右缘 ≥ 24pt；以 `hig_main_pages_screenshot_test.dart` 生成 `send-light.png` 视觉复核。

---

## 8. 全链转账页 Amount 统一（2026-12-30，按 N42/EVM 页规范推广）

用户按 BTC 转账页截图要求「按照改好的以太坊链改一下，其它不同链的转账界面都要改一下」。

- **抽取共享组件**：在 `send_form_widgets.dart` 新增 `SendAmountField`，封装 EVM 已验证的 Amount 结构：标题行 `Amount` + `Balance: x UNIT`（`g_ui_balance_value`，`footnote + textSubtitle`）、单层 `AppTextField.standard`（`hint: '0.00'`、`minHeight: 64`、`displayLg`、`textAlignVertical.center`）、`SendFormActions.max`、输入下方 `buildUsdEquivalent` + 单行 `From 0x…` 缩略地址。支持 `balance` / `balanceAmountText` 覆盖与 `locked` / `readOnly` / `enabled` / `textInputAction`。
- **迁移 12 个非 EVM 链**：BTC、Memo 系（ADA/XLM/NEAR/EGLD 等）、ALGO、APT、DOT、FIL、SOL、SUI、TON、TRX、XRP、ZIL 的 `amountWidget()` / `buildAmountField()` 全部改为调用 `SendAmountField`，删除各自 `AppCard` / 自绘阴影容器、内嵌 `Divider`、`ownerAddress()`；ALGO 与 XRP 保留自定义多行 `amountBalanceWidget()` 作为 `balance` 覆盖，BTC 保留 satoshi 换算作为 `balanceAmountText`。
- **输入占位统一**：12 个链页初始金额由预填 `'0'` 改为空串，让浅色 `0.00` 占位提示与 EVM 一致；各链 `amountCheck` 已有空值校验分支，不影响发送与 Max 逻辑。
- **To 地址图标统一**：`send_utils.dart` 的 `buildSendIconBtn` 由 19pt（24pt 容器内 4pt padding，实际约 16pt）改为 24pt 图标 + 右侧 8pt 内距，与 EVM `SendFormActions.addressBook` 视觉一致。
- **测试**：新增 `test/features/wallet/pages/send/send_amount_field_test.dart`；更新 `egld_quote_interaction_test.dart` 中 Max 失败后金额断言（`0` → `isEmpty`）。

---

## 9. 全链 To address 单按钮 + 弹出层统一（2026-12-30，按 EVM 页规范）

用户反馈 BTC 转账页 To address 右侧三个按钮与以太坊页不一致，要求统一为一个按钮、点击弹出层。

- **统一做法**：全部 13 个转账页（EVM + 12 个非 EVM 链）的 To 输入框 `actions` 收敛为单个 `SendFormActions.addressBook`（24pt 品牌色图标、44pt 命中区、Tooltip），点击调用 `showAddressPickerSheet` 弹出「地址簿 / 扫码 / 粘贴」三选项底部弹层。
- **改造 6 个未收敛链页**：BTC、Memo 系、SOL、TON 移除「扫码 + 粘贴 + 地址簿」三图标；ALGO、FIL 移除「扫码 + 粘贴胶囊」两动作；FIL 在 `wallet_chain_send_fil_logic.dart` 新增 `searchToAddressWidget()` 复用 `showAddressPickerSheet`。其余 6 链（APT/DOT/SUI/TRX/XRP/ZIL）此前已是单按钮，保持不变。
- **死代码清理**：删除 `send_utils.dart` 的 `buildSendIconBtn` / `performPasteAddress`、Memo/SOL/TON logic 的 `pasteAddress`、ALGO/FIL widgets 的 `_pastePill`，以及 ALGO/FIL 父库多余的 `flutter/services.dart` 导入。
- **测试**：`btc_send_interaction_test.dart` 新增断言「To 仅 1 个 shared action、无旧三图标、点击打开包含地址簿/扫码/粘贴的弹出层」。
- **验证**：`dart format` 通过；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（849 条既有 info）；`flutter test` → **8719 passed / 129 skipped / 0 failed**。改动未提交。

---

## 10. XRP Reserved 叹号无响应 + 转账页导航残留按钮（2026-12-30，截图反馈）

用户反馈两张截图：XRP 币详情 `Reserved: 0 XRP` 旁 info 图标点击无反应；Transfer XRP 导航右侧仍有地址簿按钮，要求横向排查同类问题一并修复。

- **Reserved 叹号无响应根因**：`wallet_chain_info_xrp_actions.dart` 的 `showXMLLockAmountWidget()` 在 `coinModel.other == null`（预留账户数据尚未加载或 RPC 失败，此时页面显示 `Reserved: 0 XRP`）时直接 `return`，点击静默失效。改为无数据时仍弹出说明层（不报 `0 XRP`，详见 §11 修正）；有数据时保持原有 Base Reserve / Incremental Reserve / Owned Objects Count 明细不变。
- **横向排查 info 图标**：全项目 18 个文件中的 `Icons.info*` 仅 `WalletChainInfoBoard`（带 Tooltip/可点击）与另外两处有点击回调；其余均为纯说明图标。带点击回调的 info 图标中仅 XRP 预留弹层存在静默早退，已修复。
- **转账页导航残留按钮**：`wallet_chain_send_xrp.dart` 与 `wallet_chain_send_fil.dart` 的 `AppBarWidget.actions` 仍保留旧地址簿入口（与「To 输入框单按钮 + 弹出层」规范重复）；移除两处 actions 与多余 `address_book_list.dart` 导入。全项目 `assets/wallet/addressBook.png` 现仅由 `send_utils.dart` 的弹出层使用，13 个转账页导航右侧一致无多余按钮。
- **测试**：新增 `wallet_chain_info_xrp_reserve_info_test.dart`（无预留数据/有预留数据两场景）；`xrp_send_interaction_test.dart`、`fil_send_interaction_test.dart` 各补「导航右侧无地址簿按钮」断言。
- **验证**：`dart format` 通过；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（850 条既有 info）；`flutter test` → **8723 passed / 129 skipped / 0 failed**。改动未提交。

---

## 11. XRP Reserved 弹层文案正确性与入口交互优化（2026-12-30）

用户询问点击 Reserved 叹号弹出的说明是否正确、是否有必要保留叹号。核查结论：XRPL 预留公式 `Base Reserve + OwnerCount × Incremental Reserve` 与数值来源（`server_state` drops、`account_info.OwnerCount`）均正确，与 `XrpModel.getLockAmount` 及转账页 Max 计算同源；但无数据态展示 `0 XRP` 会误导（RPC 失败时并非预留为 0），且存在浮点尾巴与繁中机翻错误。叹号入口有必要保留（XRP 预留直接影响 Max 可转金额），故优化交互而非删除。

- **无数据态**：`wallet_chain_info_xrp.dart` 中 `other == null` 时 Reserved 行显示 `—` 而非 `0 XRP`；`showXMLLockAmountWidget()` 无数据时只显示 `g_key_xml_4` 标题 + `g_key_xml_44` 公式，不再展示误导性的 `0 XRP`。
- **数值格式化**：`g_key_xml_33` 的额外预留金额改用 `oCcy.format(...)`（`#,##0.####`），消除 `0.6000000000000001` 一类浮点尾巴。
- **本地化**：修正 `intl_zh_TW.arb` 与 `messages_zh_TW.dart` 中 `drops` 被机翻为「下降」「掉落」、`Reserved` 译为「預訂的」等 5 处错误。
- **入口交互**：`WalletChainInfoBoard` 将整个 `Reserved: x XRP` 行包进 `AppTapArea`（44pt 命中区，保留 20pt `Icons.info_outline`），Tooltip 由通用 `Details` 改为明确的 `g_key_xml_4`（"How to calculate total reserved amount"）。
- **弹层排版**：`_xmlInfoWidget` 在 value 为空时不显示冒号与空白右列、标题加粗；弹层内容包 `ConstrainedBox(maxHeight: 70% 屏高) + SingleChildScrollView`，避免小屏溢出。
- **测试**：`wallet_chain_info_xrp_reserve_info_test.dart` 更新无数据断言并新增 ownerCount=3 的 `0.6` 格式化断言；`wallet_chain_info_xrp_widget_test.dart` 新增「整行可点击 + Tooltip」与「无数据显示 — 而非 0 XRP」两用例。
- **验证**：`dart format` 通过；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（850 条既有 info）；`flutter test` → **8726 passed / 129 skipped / 0 failed**。改动未提交。

---

## 12. XLM Refresh 按钮按需显示 + 全链失败态页内重试（2026-12-30）

用户询问 XLM 页常驻 Refresh 按钮的用途，并要求收缩为失败时显示、同时为其它所有转账页提供「不退出页面即可重新加载」的能力。

- **XLM Refresh 收缩**：`wallet_chain_send_memo_widgets.dart` 的条件由 `if (_isStellarNative)` 改为 `if (_isStellarNative && _currentStellarFunds == null)`，即仅在 Stellar 报价未就绪/失败（Max gas fee 显示 `—`）时显示；报价成功后自动隐藏。XLM 页的 `buildErrorMessage()` 在同一条件下不再重复挂 Retry（下方 Refresh 已覆盖余额与报价重载）。
- **共享错误条升级**：`SendErrorWidget` 从 `wallet_chain_send_gas.dart` 迁至 `send_form_widgets.dart`，新增可选 `onRetry`；非空时在错误条右侧渲染 44pt 命中区的 `Refresh` 图标 + `Retry` 文案（`g_key_retry`），无回调时外观与旧版一致。
- **全链接入**：13 个转账页（EVM + 12 个非 EVM 链）统一委托 `SendErrorWidget(message: errorMessage, onRetry: ...)`，替换原有 11 处重复的红色 `Container` 与 Memo 页 `buildErrorMessage`、EVM 页旧调用。重试回调先 `setState(() => errorMessage = '')` 清掉旧错误，再调用各链已有的 `initData()` 重新拉取余额与手续费（13 个 `initData()` 均为纯数据重载，无一次性监听，重复调用安全）。
- **测试**：新增 `send_error_retry_test.dart`（共享错误条空消息/有回调/无回调 + EVM 页点击 Retry 触发余额重载计数）；`stellar_quote_interaction_test.dart` 补「报价成功隐藏 Refresh、失败显示、恢复后隐藏」断言；`btc_send_interaction_test.dart`、`xrp_send_interaction_test.dart` 补失败态 Retry 入口断言。
- **验证**：`dart format` 通过；`flutter analyze --no-fatal-infos` → 0 error / 0 warning（851 条既有 info）；`flutter test` → **8731 passed / 129 skipped / 0 failed**。改动未提交。
