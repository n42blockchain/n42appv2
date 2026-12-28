# N42 设计规范（Design System）

> 单一事实来源（SSOT）。所有 UI 改动以本文件为基线；新代码不得引入未登记的色值/字号/间距/圆角。
> 适用范围：主程序 `n42appv2`、聊天插件 `n42_chat`（独立 repo）、直播模块 `features/live`。
> 配套工具：`/ui-review` skill（`.claude/skills/ui-review/`）按本规范审查任意页面并产出整改补丁。

版本：v2.0（2026-10-12，Apple 默认字阶、系统配色与逻辑点控件）· 维护：UI/UE 小组

---

## 0. 设计基调

默认使用 Apple 系统蓝、系统明暗中性色和语义颜色。保留菜单中全部旧配色预设、强调色选择和已保存的自定义选择；没有自定义选择时才使用新的 Apple 默认配色。明暗模式仍可分别选择。

字体、字阶、间距、圆角和触控规范跨配色保持一致。iOS/macOS 使用系统 SF Text/Display，其他平台使用系统字体回退。字体不随屏幕宽度放大或缩小，文字缩放通过系统 TextScaler 生效。

规范来源：[Apple Typography](https://developer.apple.com/design/human-interface-guidelines/typography)、[Buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)、[Layout](https://developer.apple.com/design/human-interface-guidelines/layout)、[WWDC UI typography](https://developer.apple.com/videos/play/wwdc2020/10175/)。Flutter Cupertino 的系统字体别名和字距也作为实现参考。4pt 间距节奏、16pt 页边距和圆角档位是产品统一令牌；Apple HIG 没有规定所有页面必须使用同一个间距或圆角。

---

## 1. 设计令牌（Design Tokens）

令牌是规范的可执行载体。落地为 Dart 常量类，**禁止**在业务代码里再写裸 `Color(0x...)` / `fontSize: 28` / `EdgeInsets.all(16)`。

> 单位：以下字体、间距、圆角和触控范围均使用逻辑点，不经过 `.sp/.w`。旧插图、导出位图、部分业务几何仍可保留 ScreenUtil 的 750 设计坐标。

### 1.1 默认系统配色

| 角色 | Light | Dark |
|---|---|---|
| 强调色 | 系统蓝 `#007AFF` | 系统蓝 `#0A84FF` |
| 页面底 | systemGroupedBackground `#F2F2F7` | `#000000` |
| 卡片/分组 | secondarySystemGroupedBackground `#FFFFFF` | `#1C1C1E` |
| 主文字 | label | label |
| 次文字 | secondaryLabel | secondaryLabel |
| 弱文字 | tertiaryLabel | tertiaryLabel |
| 分隔线 | separator | separator |
| 成功/错误/警示 | systemGreen / systemRed / systemOrange | 对应深色系统色 |

### 1.2 自定义配色与固定语义

`ThemeAdapter.defaultAccent` 表示 Apple 默认；旧靛蓝、翡翠、深空、暗夜紫等预设保留。自定义强调色经 ColorScheme 和主题令牌传播，保留旧中性色表。已保存的颜色不被覆盖，重置回 Apple 默认。聊天入口保留宿主主题，不再另行覆盖背景、字距和系统字号。

照片、视频和直播叠层继续使用固定白色文字/半透明黑底，保证内容上可读。币种标识、图表分类和插图颜色属于业务内容，不作为系统控件强调色。聊天默认自气泡使用系统蓝，独立聊天背景设置保留。

### 1.3 字阶

| Token | 字号 | 字重 | 行高 | 字距 |
|---|---:|---:|---:|---:|
| displayXl | 34 | 700 | 41 | 0.38 |
| displayLg | 28 | 400 | 34 | 0.36 |
| titleLg | 22 | 400 | 28 | 0.35 |
| title | 20 | 400 | 25 | 0.38 |
| headline | 17 | 600 | 22 | -0.41 |
| body / bodyStrong | 17 | 400 / 600 | 22 | -0.41 |
| bodySm / subheadline | 15 | 400 | 20 | -0.23 |
| footnote | 13 | 400 | 18 | -0.08 |
| caption | 12 | 400 | 16 | 0 |
| captionSm | 11 | 400 | 13 | 0.07 |

字号使用默认 Dynamic Type 字阶；系统缩放不被截断。字体与字距采用 Cupertino/Apple 系统指标，不再统一加负字距。OTP 数字分组和开屏品牌字标可保留功能性字距；普通正文、标题、金额沿用语义样式。

### 1.4 间距

| Token | 逻辑点 | 用途 |
|---|---:|---|
| space2 | 4 | 紧凑内距 |
| space4 | 8 | 元素间距 |
| space6 | 12 | 卡片内距 |
| space8 | 16 | 页面水平边距、卡片间距 |
| space12 | 24 | 区块间距 |
| space16 | 32 | 大区块、空状态 |

### 1.5 圆角与触控

圆角档位为 4 / 8 / 12 / 16 / 20pt，使用现有 AppRadius 名称。共用主按钮使用 12pt，面板顶部使用 20pt。

触控范围至少 44×44pt。按钮、输入和导航使用最小高度；大字可以增加高度，不能压缩字体来适应固定高度。短屏内容允许滚动。钱包筛选栏在窄屏或大字下改为多行，固定头部的高度与内容一致。

### 1.6 高度 / 阴影（Elevation）

深色优先下**少用阴影、多用背景分层**。仅三档：

| Token | 用途 | 实现 |
|---|---|---|
| `elevFlat` | 列表项、AppBar | 无阴影，靠 `bgSurface` 与 `bgBase` 对比 |
| `elevCard` | 浮起卡片 | 暗色：`bgElevated` + 1px `border`；亮色：`y2 blur8 black8%` |
| `elevModal` | 弹窗/菜单 | 暗色：`bgElevated` + `overlay` 背景遮罩；亮色：`y8 blur24 black12%` |

### 1.7 动效（Motion）

| Token | 时长 | 曲线 | 用途 |
|---|---|---|---|
| `durFast` | 150ms | `easeOut` | 点击反馈、开关 |
| `durBase` | 250ms | `easeInOut` | 页面/弹窗入场 |
| `durSlow` | 400ms | `easeInOutCubic` | 飘心、强调 |

---

## 2. 组件准则（Component Guidelines）

### 2.1 按钮
- 三类：**Primary**（`brand` 填充，白字，`radiusLg`，最小 44pt、大字可增高）、**Secondary**（`brand` 描边 + 同色系达标文字，随主题强调色切换）、**Text/Ghost**（无底，`brand` 字）。
- 危险操作用 Primary + `danger` 底。禁用态：`textTertiary` 字 + `bgSurface` 底，不可点。
- **按钮类别判定**：页面底部固定栏的主操作（如转账页 Send、币详情页 Add Trade）与空/错误态的 Retry 均为 Primary 品牌填充，不因「和之前改过的页面不一致」降级为 Text/Ghost；`AppButtonVariant.text` 仅用于卡片内的弱操作或次级入口。
- **必须有按压态**（透明度或缩放 `durFast`）与 loading 态（替换文案为 spinner）。
- 主程序 `button_widget.dart` 的 6 个 styleN 收敛映射到这三类，逐步弃用裸样式。
- 可点筛选标签统一 `AppFilterChip`：胶囊（`radiusPill`）、**无描边**；未选中 `disabledBg` + `textSecondary`，选中 `brandFill` + `onBrandFill`；最小 72×44pt，左右内距 `space8`。禁止 Material `ChoiceChip` 的默认描边 / 勾选图标。

### 2.2 卡片 / 列表项
- 统一 `AppCard`：`bgSurface` + `radiusXl` + 内距 `space6/space8` + `elevCard`。各 feature **禁止**再自造 card 容器。
- 列表项最小可点高度 **≥ 44pt**；左右边距 `space8`；分隔线 `border` 1px，左缩进与内容对齐。
- ENS 模块（首页 / 搜索 / 域名卡 / 管理页 / 购买 / 续费）已按本规范收敛：卡片用 `AppCard`，状态/徽章用 `AppBadge`，可点标签用 `AppFilterChip`，空状态用 `AppEmptyState`，按钮用 `AppButton`。禁止语义色描边卡、渐变语义卡与裸 `ElevatedButton`。
- Smart Account / AA 模块（首页 / 账户列表 / 创建 / 详情 / Session Key / 发送 / 批量交易 / Paymaster）同样收敛：`AppCard` 取代渐变卡与描边卡，`AppBadge` 取代手写状态 chip，`AppFilterChip` 取代链/类型/有效期等 `ChoiceChip`，`AppTextField` 取代裸输入框，`AppButton` 取代裸按钮，`AppDialog` / `showAppSheet` 取代裸弹窗与 bottom sheet，空状态统一 `AppEmptyState`。语义色统一走 `AppColorTokens`（`info`/`success`/`warning`/`danger`/`onBrandFill`），禁止硬编码紫色/橙色及自绘遮罩。
- 代币详情 / 交易链路（币种详情、聚合余额、交易历史与详情、收款、首页币种列表/行情预览）同样收敛：余额区与交易卡用 `AppCard`，操作按钮用 `AppButton`（主操作 primary、次操作 secondary、弱操作 text），状态/风险/趋势标签用 `AppBadge`，筛选标签用 `AppFilterChip`，输入用 `AppTextField`，空状态用 `AppEmptyState`（首页币种列表保留轻量 `EmptyView`，避免窄屏/大字体下溢出），弹层用 `AppDialog` / `showAppSheet`。禁止旧三绿按钮、裸 `Card` / `ChoiceChip` / `ElevatedButton`、手写描边 chip 与硬编码 `Colors.black/white` 阴影。
- 钱包其余子模块（批量转账 / CSV 导入、DEX Swap / 限价单、创建钱包 / 地址簿、NFT / Gas / 市场）同样收敛：裸 `ElevatedButton`/`OutlinedButton`/`TextButton` 一律改 `AppButton`（带 spinner/自定义内容的用 `child` 参数或 `loading`），`ChoiceChip`→`AppFilterChip`，裸 `AlertDialog.adaptive`→`AppDialog`（危险操作 `danger:true`），错误/空态→`AppEmptyState`，手绘卡→`AppCard`，输入→`AppTextField`。`AppButton` 增加 `child`（自定义内容）、`AppDialog` 增加 `titleIcon`（标题前导图标）两个向后兼容参数，用于承接带 spinner/警告图标的场景。图片/NFT 叠层标记用固定叠层令牌（`overlay`/`onOverlayPrimary`），品牌/链/头像调色板色（如第三方登录品牌色、BTC 橙、链标识色）属数据色，保留。`SegmentedButton` 选中前景用 `onBrandFill`。带 `enableDrag:false` 或自绘 handle+subtitle 的 sheet（Gas 提醒、价格提醒、交易录入）保留自定义 `showModalBottomSheet` 结构，属功能性例外。
- DEX Swap 主页二次收敛：链选择用 `AppFilterChip`；滑点、图表周期、授权方式等**窄屏内联选项**用与 `AppFilterChip` 同款填色（`brandFill`/`disabledBg` + `onBrandFill`/`textSecondary`）的无描边胶囊，但保留紧凑尺寸（不强制 72pt 最小宽），保证「Max Slippage + 4 选项」在 320pt 屏不溢出。价格图卡、兑换卡、报价卡、限价单卡、历史骨架卡统一 `AppCard`（亮色无描边 + 阴影）；限价单状态用 `AppBadge`；兑换/限价输入框用 `AppTextField`；`SegmentedButton` 去掉描边（`BorderSide.none`），靠 `brandFill`/`bgSurface` 填色区分选中态。
- AST Swap（Swap to N）主页及其链路（确认 / 记录 / 详情 / 链选择）同样收敛：兑换卡、矿工费面板、确认摘要卡、记录骨架卡、详情摘要卡统一 `AppCard`（亮色无描边 + 阴影）；汇率胶囊用 `brandSubtle` 填色、币种选择胶囊与 25/50/75/100% 快捷选项用 `disabledBg` 填色，`Add` 胶囊用 `brandFill`/`onBrandFill`，全部去掉描边；交易状态用 `AppBadge` 替代手绘状态行。汇率/快捷选项为**窄屏内联控件**，保留紧凑尺寸，不强制 72pt 最小宽；固定目标 N 币不展示箭头，避免承诺不存在的币选择器。全模块移除 `AppThemeKeys` 与 `theme_adapter` 依赖，统一走 `AppColorTokens` 语义令牌。
- Earn 模块（主页 / Stablecoin Earn / Lending / Aave Action）已对齐 Mining V3：总收益 Hero 与统计卡改用 `brand` + `brandOnOverlay` 经 `overlay` 调暗的渐变，前景用 `onOverlayPrimary/Secondary`；功能卡、仓位卡、推荐产品卡、稳定币市场卡、Aave 信息卡统一 `AppCard`（亮色无描边 + 阴影）；APY / 解绑 / 状态标签统一 `AppBadge`；空态与错误态统一 `AppEmptyState` + `AppButton`；裸 `TextButton` 改 `AppButtonVariant.text`，`sheetBottom` 改 `showAppSheet`，Burn NFT 弹窗改 `AppDialog(titleIcon:)`。链标识色属数据色保留。
- Earn 入口跳转的外模块同步收敛：Staking（协议卡 / 仓位卡 / 验证器列表 / 质押表单）、Bridge（路由卡 / 滑点选项 / 链选择 / 错误提示）、Hardware Wallet（连接状态 Hero / 设备卡 / 连接选项 / 删除弹窗）、Airdrop / Loyalty / Perps、Gas Tracker 与批量转账残留的描边卡、裸按钮、`AppThemeKeys` 已按同一规范处理。选择态一律用填色（`brandFill`/`disabledBg`/`brandSubtle`）或勾选图标，不再用彩色描边；`SegmentedButton` 去描边（`BorderSide.none`）、选中前景用 `onBrandFill`。
- Bridge 主页与历史页二次收敛：From / To 合并为一张 `AppCard`（与 DEX Swap / Swap to N 同款），中间用分割线 + 圆形品牌方向按钮连接；链/代币选择器为 `disabledBg` 无描边胶囊，金额输入清除所有边框状态；滑点用紧凑无描边胶囊，路由卡与标签用 `AppCard` / `AppBadge`，代币选择弹层用 `showAppSheet` + 搜索。右上角历史入口用 `AppTapArea` + `brand` 图标，历史页记录卡、空态、刷新按钮与哈希链接统一 `AppCard` / `AppEmptyState` / `AppButton` / `AppTapArea`；链选择页搜索框改 `AppTextField`。
- 左侧抽屉菜单本体及全部入口链路已统一：抽屉账户卡改 `brandSubtle` 无描边填色、Invite a friend 改 `AppButton`、关闭/顶栏图标改 `AppTapArea` 44pt、登录退出卡去彩色描边；Profile 改 `AppBarWidget` + `AppCard` + `AppBadge`，分类图标色改语义令牌；Settings / About App / Change Email / Security 移除 `theme_adapter` 与 `AppThemeKeys`，语言与步骤选中态改 `brandSubtle` 淡底 + 勾选、主题色板去白描边、裸按钮与弹窗改 `AppButton` / `AppDialog`；Manage Wallet 及 keystore 子页 `ChoiceChip` 改 `AppFilterChip`、钱包选中卡去 1.5px 描边改淡底 + V3 阴影、删除弹窗改 `AppDialog.confirm`、添加钱包弹层改 `showAppSheet`；Address Book 搜索框改 `AppTextField`、空态改 `AppEmptyState`；Browser 主/标签页/历史/收藏/DApp 目录清旧主题键与描边选中态，签名弹层走 `showAppSheet`。底部固定栏主操作（Send / Add Trade / Retry 等）保持 Primary 品牌填充，不降级为 Text/Ghost。
- Markets 主页与币种详情链路同步收敛：主页分段 Tab、币详情周期选择器与图表卡去描边（`BorderSide.none` + `brandFill`/`bgSurface` 填色）；行情/新闻/恐惧贪婪/骨架/统计/简介/社交链接卡统一 `AppCard`（亮色无描边 + 阴影）；涨跌、来源、P&L 胶囊统一 `AppBadge`；空态与错误态统一 `AppEmptyState` + `AppButton`（图表内紧凑错误态因 180pt 高度限制保留紧凑图标，仅按钮走 `AppButtonVariant.text`）；搜索框走 `AppTextField`（新增可选 `prefix`）；提醒/收藏、P&L 添加、关闭/删除图标按钮与社交链接行统一 44pt 命中区；币详情底部操作改 `AppButton`，币简介弹窗改 `showAppSheet`。全模块移除 `theme_adapter` / `AppThemeKeys`，统一 `AppColorTokens` 语义令牌；价格提醒与交易录入弹层保留自定义 `showModalBottomSheet` 壳（键盘安全 / 禁止拖拽），内部方向胶囊改 `brandFill`/`disabledBg` 无描边填色、输入改 `bgBase` 无描边填色。
- `n42_chat` 插件（独立 repo）对齐：主程序在 `chat_initialization.dart` 开启 `N42Chat.hostControlsAppearance = true`，明暗模式以宿主为唯一来源，聊天入口与外观设置页不再用自身存储覆盖宿主；聊天侧默认配色与 Apple 同源，`AppColors.primaryOf(context)` 从宿主 `colorScheme.primary` 取色以跟随自定义强调色。卡片/弹窗圆角对齐 V3（`cardRadius=16`、`dialogRadius=20`），`chatCardDecoration` 与 `buildChatAppearanceTheme` / `N42ChatTheme.toThemeData` 统一 `elevCard`（亮色无描边 + `y2/blur8/black8%` 阴影，暗色 1px 边框）；设置页提示卡、语言/背景/贴纸等选中态去彩色描边改淡底 + 勾选图标。聊天内容专用 `ChatColors`（气泡、内嵌填充、代码块、引用条）、头像/媒体白边、二维码取景框、通话说话高亮环、日历今日环属功能性例外，保留。导航条二次对齐：`N42AppBar` 默认 `showDivider=false`（与宿主 `AppBarWidget` 一致，`elevFlat` 不画 0.5px 底线）；`ChatNavigationBar` 对齐宿主 `buildBottomNavBar`（顶部 0.5px `divider` 31% + 向上轻阴影、选中图标 8pt 圆角 + `brand` 22/255 淡底）；筛选标签统一 `ChatFilterChip`（对齐 `AppFilterChip` 无描边填色胶囊，72×44pt，替换全部 `ChoiceChip`/`FilterChip`）；搜索框统一 8pt 圆角 + `divider` 中性描边 + 聚焦 `brand`；提示/方法卡走 `chatCardDecoration`，Secondary `OutlinedButton` 改中性描边 + `textPrimary`，禁止彩色描边。页面与导航背景统一跟随宿主 Theme：`pageBackground = scaffoldBackgroundColor`、`navBarColor = appBarTheme.backgroundColor ?? pageBackground`（主程序均为 V3 `bgBase`，亮 `#F5F6F8` / 暗 `#0E0F13`），顶部与底部导航不再使用独立的 `surface` 白色或微信色板常量，安全区外层 `ColoredBox` 同样取宿主 `scaffoldBackgroundColor`。聊天主导航右侧主操作图标（`+` 新建、加好友、创建群、链上通知）统一用 `AppColors.primaryOf(context)` 跟随宿主强调色，与宿主 `AppColorTokens.of(context).brand` 一致；返回箭头、分享/设置/刷新等工具图标保持中性 `textPrimary`。Story 栏跟随 `pageBackground` 且无底部分隔线（`elevFlat`），圆形头像走 `chatCircleDecoration`（亮色无描边 + 阴影、暗色 1px 边框），`+` 角标用 `surface` 白底 + `AppColors.primaryFillOf(context)` 品牌加号 + `pageBackground` 间隔环，避免与彩色头像撞色。
- 直播广场 `LiveHomePage` 与 `LiveApp` 同步收敛：`LiveApp` 新增可选 `hostTheme`，从宿主「发现 → 直播」进入时继承宿主明暗模式与自定义强调色（独立入口 `main_live.dart` 仍保持默认深色直播间风格）；广场导航改 `AppBarWidget`，右上角开播图标走 `brand`、关闭走 `textPrimary`；Room ID 输入与 Enter / Refresh 按钮改 `AppTextField` / `AppButton`，房间列表以 `AppCard` 替代裸 `Divider` + `ListTile`，空态与错误态提供 V3 刷新按钮。直播**房间内**固定深色叠层（top bar / 弹幕 / 侧栏 / 预测卡）仍属 §1.1 叠层例外，不随主题变。
- Discover 二三级链路导航右侧按钮同步统一：Moments（视频/发布）、Communities（列表 `+` / 详情页治理与更多）、Nearby（刷新）、Mini Apps（内页刷新）、动态详情（举报/分享）、游戏脚手架（重开/暂停）、聊天页与群聊页（通话/话题/搜索/更多/AI）均用 `AppColors.primaryOf(context)` 跟随宿主强调色；返回/关闭保持中性，相机黑底取景（相册/手电筒）与全屏媒体查看器白图标属功能性例外。社区详情页 `SliverAppBar` 改用 `context.navBarColor` 与 `context.textPrimary`，与 Moments 头部保持一致。
- **合理例外**：扫描动画圈（蓝牙雷达）、二维码扫描遮罩（相机取景需要黑底/白码）与 QR 图像底色保留固定黑白/品牌色，不套 `AppCard`；这些属于功能性图形，不是状态卡。

### 2.3 输入框
- 统一 `AppTextField`：`bgSurface`/描边 `border`，聚焦描边 `brand`，错误描边 `danger` + 下方 `caption` 红字。
- 主程序 `text_field_widget.dart` 与 `comm_input.dart` 功能重叠，合并为一。

### 2.4 弹窗 / BottomSheet
- 统一 `AppDialog` / `AppSheet`：`bgElevated` + `radiusSheet` 顶角 + `overlay` 遮罩；标题 `title`，正文 `body`，操作区右对齐（次按钮在左）。
- 主程序 **7 个 `tips_dialog_*` 合并为 1 个参数化 `AppDialog`**（title / content / actions）。

### 2.5 反馈
- Toast/SnackBar：`bgElevated`，`body` 文案，≤ 2 行，默认 2s；错误用 `danger` 图标。
- 空状态：图标 + `headline` 标题 + `bodySm` 说明 + 可选 Primary 按钮，居中，上下 `space16`。
- Loading：列表用骨架屏优先，全屏用居中 spinner；**禁止**白屏无反馈。

### 2.6 无障碍 / 触控
- 触控目标 ≥ 44×44 dp。正文与背景对比度 ≥ 4.5:1，大字 ≥ 3:1。
- 不靠颜色单独传达状态（涨跌/成败需配图标或文字）。
- 支持系统字号放大不溢出（共享控件验证 100% / 160% / 200% / 300%，系统缩放不截断）。

### 2.7 徽章 / 状态药丸
- 统一 `AppBadge`：胶囊形（`radiusPill`），色调底（语义色 12% alpha）+ 同色文字（`captionSm`），可选前导**圆点** / **图标** / **自定义 leading**（承接「处理中」动画 spinner）。
- 色调 `AppBadgeTone`：`neutral`/`brand`/`success`/`warning`/`danger`/`info`，全部走 `AppColorTokens` 语义色，**禁止**裸 `Colors.green/orange/red`（§2.6 配图标，不靠颜色单独传达）。
- **仅用于显示态状态指示**（交易状态、节点/计划状态、在线数等），非交互。各 feature 散落的 `_buildStatusBadge`/`_buildStatusChip`/`buttonStyle3(onTap:null)` 逐步收敛至此（§2.2 禁重复）。
- **边界**：① **可点**的筛选 chip / tonal 小按钮不是 Badge（属按钮线）；② 贴在**品牌彩色卡 / 直播叠层**上的白底标签用固定叠层色或卡内反色，**不**用随主题的 `AppBadge`（否则亮色主题对比失效）。

---

## 3. 主题与跨 repo 一致性

- **主程序**：建 `lib/core/design_system/`（`app_color_tokens.dart` / `app_typography.dart` / `app_spacing.dart` / `app_radius.dart` / `app_motion.dart`），语义令牌映射到现有 `AppThemeKeys`。**启用 Material 3**（`useMaterial3: true`）作为后续目标，分页迁移。
- **chat 插件（n42_chat 独立 repo）**：已有 `AppColors`/`AppTextStyles`/`N42ChatTheme`（M3）。任务是①把品牌/语义色数值对齐 §1.1；②消除 100+ 处 `isDark ? a : b`，改用 `ColorToken.resolve(isDark)`；③补 `AppSpacing`/`AppRadius` 常量。**须在 n42_chat repo 改并发版**，主仓库缓存改动无效。
- **直播 `features/live`**：深色叠层场景，直接用语义令牌（`overlay`/`brand`/`textPrimary`）；现有 `Colors.black.withValues(alpha:.55)` 收敛为 `overlay`。

---

## 4. 落地路线（与 /ui-review 配合）

1. **建令牌层**（主程序 `core/design_system/` + chat 常量）——一次性，零行为变更。
2. **收敛重复组件**：`AppDialog`、`AppCard`、`AppTextField`、按钮三类。
3. **逐模块审查整改**：用 `/ui-review <feature>` 输出违规清单 + 补丁，按 feature 推进（建议序：直播 live → 钱包首页 wallet/home → 交易 swap/market → 挖矿 mining → 设置/个人 → chat）。
4. **回归**：每模块 `flutter analyze` + 截图前后对比；关键页验证亮/暗双主题 + 100%～300% 字号。

整改进度登记在 `docs/UI_POLISH_PROGRESS.md`（首次运行 /ui-review 时创建）。

---

## 5. 硬性红线（PR 检查项）

- [ ] 无新增裸 `Color(0x...)`（用语义令牌）。
- [ ] 无新增硬编码 `fontSize` / `EdgeInsets` 数字（用 typography / spacing 令牌）。
- [ ] 圆角取自 `radius*` 阶。
- [ ] 交互元素有按压/loading/禁用态。
- [ ] 触控目标 ≥ 44dp。
- [ ] 亮/暗双主题均验证。
- [ ] 不靠颜色单独传达状态。
