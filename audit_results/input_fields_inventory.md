# 输入框盘点与分类（lib/）

> 统计口径：`lib/` 下所有 `.dart`，按语法实例化点统计；排除同名定义行与注释。

## 总览

| 类别 | 实现 | 实例/调用数 | 文件数 | 说明 |
|---|---|---:|---:|---|
| A · 设计系统统一封装 | AppTextField | 22 | 16 | 规范 §2.3 指定的统一入口 |
| B · 历史通用封装 | textFieldStyle2 / textFieldStyle3 | 46 | 19 | Container 自绘底 + 无边框 TextField + 操作槽 |
| C · 历史账号/密码封装 | CommInput | 8 | 7 | 无边框 underline-none + 密码显隐 |
| D · 业务专用封装 | EnsAddressField / EnsSearchBar / BrowserCollectionFormField / DanmuInputBar | 4 | 4 | 带业务逻辑的专用输入组件 |
| E · 页面级 Flutter 原生控件 | TextField / TextFormField / CupertinoTextField | 57 | 44 | 直接实例化，各自写 InputDecoration |

另：封装内部还有 9 处原生 `TextField`（3 个通用封装 + 5 个业务封装 + `wallet_search_coin.dart` 内部搜索框），不重复计入 E 类。

## A · AppTextField（设计系统规范入口）

定义：`lib/core/design_system/widgets/app_text_field.dart`

样式：`OutlineInputBorder(brMd)` + `filled: bgSurface` + 聚焦 `brand` 描边 + `errorText` 红色描边，minHeight 44，padding 12/12。

- `features/bridge/pages/bridge_home_page_logic.dart:309`
- `features/bridge/pages/bridge_select_chain_page.dart:80`
- `features/live/presentation/pages/live_home_page.dart:88`
- `features/wallet/pages/aa/aa_batch_add_operation_sheet.dart:155`
- `features/wallet/pages/aa/aa_batch_add_operation_sheet.dart:168`
- `features/wallet/pages/aa/aa_batch_add_operation_sheet.dart:177`
- `features/wallet/pages/aa/aa_batch_add_operation_sheet.dart:193`
- `features/wallet/pages/aa/aa_batch_transaction_page.dart:319`
- `features/wallet/pages/aa/aa_send_page_widgets.dart:90`
- `features/wallet/pages/aa/aa_send_page_widgets.dart:174`
- `features/wallet/pages/aa/create_session_key_sheet.dart:233`
- `features/wallet/pages/aa/session_key_form_widgets.dart:37`
- `features/wallet/pages/address_book/address_book_list.dart:257`
- `features/wallet/pages/batch_transfer/batch_transfer_widgets.dart:106`
- `features/wallet/pages/batch_transfer/batch_transfer_widgets.dart:121`
- `features/wallet/pages/batch_transfer/batch_transfer_widgets.dart:141`
- `features/wallet/pages/dex_swap/dex_limit_order_form.dart:332`
- `features/wallet/pages/lending/aave_action_page.dart:298`
- `features/wallet/pages/market/market_coin_tabs.dart:148`
- `features/wallet/pages/transactions/transaction_detail_eth_sections.dart:135`
- `features/wallet/pages/wallet_manage/edit_wallet.dart:192`
- `features/wallet/pages/wallet_receive_qr_content.dart:202`

## B · textFieldStyle2 / textFieldStyle3（历史主力封装）

定义：`lib/features/widgets/text_field_widget.dart`

样式：外层 `Container(itemBgColor2, brMd, minHeight 44, 可选阴影与描边)` + 内层 `TextField` 清 3 种 border + `isCollapsed`；`leftWidget` / `rightWidget1..3` 操作槽（MAX、地址簿、密码显隐）带透明 Material + 44pt 命中区；`message` / `errorMessage` 双轨提示（style3 错误带图标）。

### textFieldStyle2（37 处）

- `features/mining_v2/pages/key_management/mining_import.dart:289`
- `features/wallet/pages/add_token/wallet_chain_add.dart:340`
- `features/wallet/pages/add_token/wallet_chain_add.dart:473`
- `features/wallet/pages/address_book/add_address_page.dart:263`
- `features/wallet/pages/address_book/add_address_page.dart:328`
- `features/wallet/pages/address_book/add_address_page.dart:341`
- `features/wallet/pages/address_book/edit_address_page.dart:278`
- `features/wallet/pages/address_book/edit_address_page.dart:338`
- `features/wallet/pages/address_book/edit_address_page.dart:351`
- `features/wallet/pages/send/wallet_chain_send_apt_widgets.dart:23`
- `features/wallet/pages/send/wallet_chain_send_apt_widgets.dart:94`
- `features/wallet/pages/send/wallet_chain_send_btc_widgets.dart:29`
- `features/wallet/pages/send/wallet_chain_send_btc_widgets.dart:86`
- `features/wallet/pages/send/wallet_chain_send_dot_widgets.dart:20`
- `features/wallet/pages/send/wallet_chain_send_dot_widgets.dart:70`
- `features/wallet/pages/send/wallet_chain_send_dot_widgets.dart:146`
- `features/wallet/pages/send/wallet_chain_send_form.dart:58`
- `features/wallet/pages/send/wallet_chain_send_form.dart:119`
- `features/wallet/pages/send/wallet_chain_send_form.dart:211`
- `features/wallet/pages/send/wallet_chain_send_memo_widgets.dart:40`
- `features/wallet/pages/send/wallet_chain_send_memo_widgets.dart:115`
- `features/wallet/pages/send/wallet_chain_send_memo_widgets.dart:216`
- `features/wallet/pages/send/wallet_chain_send_sol_widgets.dart:20`
- `features/wallet/pages/send/wallet_chain_send_sol_widgets.dart:82`
- `features/wallet/pages/send/wallet_chain_send_sui_widgets.dart:20`
- `features/wallet/pages/send/wallet_chain_send_sui_widgets.dart:70`
- `features/wallet/pages/send/wallet_chain_send_sui_widgets.dart:150`
- `features/wallet/pages/send/wallet_chain_send_ton_widgets.dart:20`
- `features/wallet/pages/send/wallet_chain_send_ton_widgets.dart:63`
- `features/wallet/pages/send/wallet_chain_send_ton_widgets.dart:139`
- `features/wallet/pages/send/wallet_chain_send_trx_widgets.dart:23`
- `features/wallet/pages/send/wallet_chain_send_trx_widgets.dart:76`
- `features/wallet/pages/send/wallet_chain_send_trx_widgets.dart:144`
- `features/wallet/pages/send/wallet_chain_send_xrp_widgets.dart:73`
- `features/wallet/pages/send/wallet_chain_send_xrp_widgets.dart:146`
- `features/wallet/pages/send/wallet_chain_send_zil_widgets.dart:20`
- `features/wallet/pages/send/wallet_chain_send_zil_widgets.dart:91`

### textFieldStyle3（9 处）

- `features/mining_v2/pages/key_management/mining_import.dart:307`
- `features/mining_v2/pages/key_management/mining_output_pk.dart:157`
- `features/mining_v2/pages/key_management/mining_output_pk.dart:179`
- `features/wallet/pages/add_token/wallet_chain_add.dart:328`
- `features/wallet/pages/create_wallet/create_password.dart:161`
- `features/wallet/pages/create_wallet/create_password.dart:184`
- `features/wallet/pages/create_wallet/create_password.dart:214`
- `features/wallet/pages/wallet_backup/backup_three.dart:63`
- `features/wallet/pages/wallet_manage/edit_wallet_password.dart:70`

## C · CommInput（账号 / 密码）

定义：`lib/features/widgets/comm_input.dart`

样式：`UnderlineInputBorder(borderSide: none)` 无边框 + `AppTypography.headline` 大字 + `ViewPwdIcon` 密码显隐；仅支持 `account` / `password` 两种类型。

- `features/wallet/pages/create_wallet/import/import_cloud_backup.dart:280`
- `features/wallet/pages/wallet_backup/export_cloud_backup.dart:314`
- `features/wallet/pages/wallet_manage/edit_wallet.dart:81`
- `features/wallet/pages/wallet_manage/keystore/import_keystore.dart:120`
- `features/wallet/pages/wallet_manage/keystore/import_keystore.dart:141`
- `features/wallet/pages/wallet_manage/keystore/import_privatekey.dart:240`
- `features/wallet/pages/wallet_manage/keystore/one_coin_wallet_manage_widgets.dart:565`
- `features/widgets/dialog_widget/tips_dialog_4.dart:58`

## D · 业务专用封装

- `EnsAddressField`（`features/wallet/widgets/ens_address_field.dart`）：**0 处调用（死代码）**，内含 1 个 TextField。
- `EnsSearchBar`（`features/wallet/widgets/ens/ens_search_bar.dart`）：1 处调用，ENS 搜索。
- `BrowserCollectionFormField`（`features/browser/widgets/browser_collection_form_field.dart`）：2 处调用，显式覆盖全局 `OutlineInputBorder`。
- `DanmuInputBar`（`features/live/presentation/widgets/danmu_input_bar.dart`）：1 处调用，直播间深色弹幕输入。

## E · 页面级 Flutter 原生控件（按样式流派细分）

全局 `InputDecorationTheme` 在 `lib/presentation/themes/theme_adapter.dart:301-338` 给所有裸 `TextField` 注入 `OutlineInputBorder(brMd)` + `minHeight 44` + `12/12` padding；旧版主题（58 / 136 行）用的是 `UnderlineInputBorder`。因此无边框场景必须逐状态清空 `border/enabledBorder/focusedBorder/...`，这是样式漂移的主要来源。

### E1 · OutlineInputBorder 描边（19 处）

- `features/ai_assistant/presentation/wallet_assistant_page.dart:336`
- `features/live/prediction/widgets/create_prediction_sheet.dart:225`
- `features/live/prediction/widgets/trade_sheet.dart:212`
- `features/wallet/pages/aa/aa_account_create_form.dart:46`
- `features/wallet/pages/dex_swap/dex_token_select.dart:203`
- `features/wallet/pages/ens/ens_management_page.dart:280`
- `features/wallet/pages/ens/ens_record_sections.dart:35`
- `features/wallet/pages/ens/ens_record_sections.dart:118`
- `features/wallet/pages/ens/ens_subdomain_sheet.dart:226`
- `features/wallet/pages/ens/ens_subdomain_sheet.dart:249`
- `features/wallet/pages/gas/gas_settings_page.dart:359`
- `features/wallet/pages/market/price_alert_sheet.dart:296`
- `features/wallet/pages/market/trade_entry_sheet.dart:423`
- `features/wallet/pages/nft/nft_batch_send_page.dart:209`
- `features/wallet/pages/nft/nft_list_page_widgets.dart:18`
- `features/wallet/pages/nft/nft_send_page.dart:174`
- `features/wallet/pages/nft/nft_send_page.dart:217`
- `features/wallet/pages/send/wallet_chain_send_xrp_widgets.dart:35`
- `features/wallet/pages/wallet_coin_list_header.dart:395`

### E2 · 自绘容器 / 显式无边框（21 处）

- `features/browser/pages/browser_page_widgets.dart:95`
- `features/home/setting/security/google_auth_setup_page.dart:188`
- `features/staking/pages/validator_list_page.dart:150`
- `features/wallet/pages/add_token/wallet_coin_add_all.dart:271`
- `features/wallet/pages/add_token/wallet_coin_add_all_import_form_ui.dart:59`
- `features/wallet/pages/add_token/wallet_coin_token_add2.dart:263`
- `features/wallet/pages/ast_swap/swap_ast_get_widget.dart:51`
- `features/wallet/pages/ast_swap/swap_ast_pay_widget.dart:132`
- `features/wallet/pages/batch_transfer/csv_import_page.dart:92`
- `features/wallet/pages/create_wallet/import/import_one.dart:223`
- `features/wallet/pages/dex_swap/dex_swap_token_card.dart:68`
- `features/wallet/pages/gas/gas_tracker_widgets.dart:424`
- `features/wallet/pages/gas/non_evm_gas_settings_page.dart:204`
- `features/wallet/pages/message_sign/message_sign_page.dart:263`
- `features/wallet/pages/send/wallet_chain_send_algo_widgets.dart:121`
- `features/wallet/pages/send/wallet_chain_send_algo_widgets.dart:245`
- `features/wallet/pages/send/wallet_chain_send_fil_widgets.dart:79`
- `features/wallet/pages/send/wallet_chain_send_fil_widgets.dart:195`
- `features/wallet/pages/send/wallet_security_verification_sections.dart:255`
- `features/wallet/pages/transactions/transaction_detail_trx.dart:319`
- `features/wallet/pages/wallet_manage/add_watch_wallet_page.dart:93`

### E3 · 未显式设边框（继承全局 InputDecorationTheme）（16 处）

- `features/bridge/pages/bridge_home_page_widgets.dart:73`
- `features/home/setting/change_email_page.dart:300`
- `features/home/setting/change_email_ui_helpers.dart:26`
- `features/payments/presentation/local_packet_lab_page.dart:536`
- `features/payments/presentation/local_packet_lab_page.dart:565`
- `features/payments/presentation/local_payment_lab_page.dart:413`
- `features/payments/presentation/local_payment_lab_page.dart:439`
- `features/payments/presentation/local_payment_lab_page.dart:465`
- `features/payments/presentation/local_payment_lab_page.dart:475`
- `features/staking/pages/stake_page_forms.dart:103`
- `features/staking/pages/stake_page_sections.dart:251`
- `features/wallet/falcon/falcon_page.dart:419`
- `features/wallet/falcon/falcon_page.dart:622`
- `features/wallet/falcon/falcon_page.dart:663`
- `features/wallet/falcon/falcon_page.dart:684`
- `features/wallet/pages/send/wallet_security_verification_sections.dart:75`

### E4 · Cupertino 控件（1 处）

- `features/wallet/pages/address_book/choose_coins_page.dart:89`

## 共享 decoration 辅助函数（局部复用，非通用组件）

- `changeEmailInputDeco`（`lib/features/home/setting/change_email_ui_helpers.dart:112`）— 改邮箱 2 处
- `_borderlessInputDecoration`（`lib/features/staking/pages/stake_page.dart:38`）— 质押表单 2 处

## 统一时的能力缺口与建议

1. **规范入口已存在**：`docs/DESIGN_SYSTEM.md` §2.3 已定 `AppTextField` 为统一入口；`docs/UI_POLISH_PROGRESS.md` 2026-06-19 Phase 2 记录了「输入框收敛延后」的决策（理由：B/C 用于密码、keystore、发送等安全敏感流程，回归风险高；`AppTextField` 能力不足）。若现在启动统一，需先正式推翻/更新该决策。
2. **AppTextField 能力缺口**（对照 B/C 调用参数）：`focusNode`、`maxLength`/`maxLines`、`readOnly`、`textInputAction`、`onEditingComplete`、`contentPadding`/`borderRadius`/`bgColor` 覆盖、`message`/`errorMessage` 双轨、多左右 action 槽（MAX / 地址簿 / 显隐）、自定义字号与无边框变体。
3. **按场景分变体，不要一个样式硬套全部**：标准表单（描边 44pt）、金额/兑换大字号无边框（E2，外层卡片即容器）、搜索框（带 prefix/clear）、密码与助记词（含显隐与 maxLength）、直播弹幕深色叠层。`E4` CupertinoTextField 仅 1 处，可直接替换。
4. **先收口 Theme 层**：统一 `InputDecorationTheme`，可减少大量逐状态清空 border 的样板代码；但要注意会有视觉变化，建议先截图基线 + 双主题验证。
5. **死代码可先删**：`EnsAddressField` 无任何调用，可先清理再统计。
