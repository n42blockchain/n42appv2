# N42 UI V4 优化计划（钱包 + n42_chat）

> 起点：`feat/ui-refresh`（V3 设计线 + main 签名安全修复）。日期：2026-12-24。
> 旧版 `DESIGN_SYSTEM.md` 只作参考，与本文冲突时以本文为准。

## 1. 目标与底线

让两个仓库看起来、用起来像同一个产品：打开快、一眼看懂、每屏只有一件主要的事。

以下底线不因美化让步：

- 签名、转账、授权、助记词的校验与二次确认逻辑不改，只改呈现。
- 触控区 ≥ 44pt；正文对比度 ≥ 4.5:1，图标 ≥ 3:1；系统字号 130% 不截断金额与地址。
- 涨跌、风险、成功失败不能只靠颜色表达。
- 没有数据就说没有数据。价格缺失显示"—"和原因，不显示 `$0.00`。
- 保留测试与自动化依赖的 `ValueKey`；用户自选强调色继续生效。

## 2. 对标与取舍

| 来源 | 借鉴 | 不照搬 |
|---|---|---|
| Apple HIG / Liquid Glass [1] | 内容优先；导航浮于内容之上；材质只用于导航层 | 不在内容卡片上叠玻璃：费 GPU，也降低可读性 |
| Material 3 Expressive [2] | 用大小、形状、留白突出主操作；保留文字标签 | 不做夸张变形动画 |
| Phantom、Rainbow [3][4] | 大余额、圆形快捷操作、干净的资产行 | 不做游戏化渐变 |
| Rabby、MetaMask 交易模拟 [5][6] | 签名前先讲清"你会付出什么、得到什么" | 没有模拟结果时明确标注，不伪造 |
| AI 钱包交互 [7] | 自然语言 → 结构化交易卡 → 用户确认 | 模型不接触密钥，也不能跳过确认 |
| 微信、Telegram、iMessage | 会话列表密度、气泡分组、输入栏 | 不照抄品牌色 |

## 3. V4 设计标准

**颜色**：中性底 + 一个强调色。渐变只留给品牌时刻（启动、开屏、挖矿主卡），不再做余额底板。语义色只用于语义。

**层级**：靠底色差和留白分层，不靠阴影和分割线。同一卡片内的行用缩进细线，跨组用 24pt 间距。

**字体**：金额是主角，余额 44/52 粗体、等宽数字；页面标题 28；行标题 17 半粗；说明 13–15。一屏不超过 4 个字号。

**形状**：卡片 20，按钮与输入框 14，标签与快捷操作为胶囊或圆形。

**操作**：每屏一个实心主按钮，固定在底部安全区上方；其余为浅色底或文字按钮。

**动效**：按压 100ms、切换 200ms、进场 300ms；系统开启"减弱动态效果"时只保留淡入。不做循环装饰动画。

**四态**：每页都要有加载（骨架，尺寸与内容一致）、空、错误（原因 + 重试）、正常四态，不再出现整页空白或孤立转圈。

**AI 入口**：放在用户需要判断的地方（解释交易、风险、手续费），结果以可核对的卡片呈现，不做到处漂浮的机器人图标。

### 页面类型模板

| 模板 | 用于 | 结构 |
|---|---|---|
| T1 总览 | 钱包、赚取、挖矿、积分 | 大数字 → 快捷操作 → 分组列表 |
| T2 列表 | 会话、资产、历史、联系人 | 标题 → 搜索/筛选 → 懒加载行 |
| T3 输入流程 | 发送、兑换、跨链、充值 | 一步一问 → 实时校验 → 底部主按钮 |
| T4 确认签名 | 转账确认、授权、消息签名 | 资产变化 → 对方身份 → 费用 → 风险 → 确认 |
| T5 详情 | 币种、交易、NFT、资料 | 身份头 → 关键事实 → 操作 → 次要信息 |
| T6 设置 | 设置及所有子项 | 分组行，行内显示当前值 |
| T7 沉浸 | 通话、直播、故事、扫码、图片 | 内容满屏，控件浮层 |
| T8 引导 | 创建、导入、登录、备份 | 进度 → 一个说明 → 一个动作 |

## 4. 每个单元怎么做

每个单元小到可以一次读完相关代码、一次改完、一次验收。固定七步：

1. **取证**：旧版真实页面截图（亮/暗 × 100%/130%），记录首帧构建耗时、组件数、请求数。
2. **定目标**：写明模板、对标产品、本页唯一主操作。
3. **改界面**：只用 V4 令牌和组件；碰到的 `coin['…']` 改走 `CoinConfigView`。
4. **改性能**：缩小重建范围、列表懒加载、图片按显示尺寸解码、不可见时停定时器、并发请求去重。
5. **修审计问题**：本单元发现的缺陷先写能复现的测试，再修。
6. **验证**：analyze 无新增问题；单元相关测试通过；每批结束跑两仓全量。
7. **出视频**：`step-NN-名称.mp4`，左旧右新，逐页上翻切换，顶栏显示步骤、页面和前后数据；同名 `.json` 存指标。

**验收**：四态齐全；亮暗与 130% 字号无溢出；首帧构建耗时和组件数不高于旧版；没有新增依赖或资源（确需新增时单独说明）。

## 5. 单元拆分

页面以文件名列出；同目录的弹层与子组件归同一单元。"重点"里的性能项是待核实的线索，以取证结果为准。

### A 批 · 基础（先做，后面全部依赖它）

| # | 单元 | 范围 | 重点 |
|---|---|---|---|
| 01 | 令牌与组件 | 宿主 `core/design_system`、`themes`；chat `core/theme`、`n42_chat_widgets` `shareable_link_actions` | 两仓共用一套数值；chat 约 1234 处写死字号、340 处写死颜色随各单元清掉 |
| 02 | 启动与导航 | `home_page` `splash_page` `chat_main_page` `app_router` | 首帧不等 Firebase；清理无引用资源（约 1 MB，逐个确认动态路径） |
| 03 | 图片与网络底座 | `ImageNetWork`、头像、chat 图片组件 | 按显示尺寸解码；同一请求去重 |

### B 批 · 钱包核心

| # | 单元 | 页面 | 模板 | 对标与重点 |
|---|---|---|---|---|
| 04 | 钱包首页 | `wallet_page` | T1 | Phantom；去掉渐变底板；价格缺失不显示 $0.00；局部重建 |
| 05 | 资产与链管理 | `wallet_chain_info` `wallet_chain_info_xrp` `wallet_aggregate_detail_page` `manage_chains_page` | T5 | Rainbow；空白页补四态 |
| 06 | 加币加链 | `wallet_coin_add_all` `wallet_coin_token_add2` `wallet_chain_add` `token_discovery_page` | T2/T3 | MetaMask；搜索防抖 |
| 07 | 发送 | `wallet_base_send` `wallet_chain_send` `wallet_chain_send_algo` `wallet_chain_send_apt` `wallet_chain_send_btc` `wallet_chain_send_dot` `wallet_chain_send_fil` `wallet_chain_send_memo` `wallet_chain_send_sol` `wallet_chain_send_sui` `wallet_chain_send_ton` `wallet_chain_send_trx` `wallet_chain_send_xrp` `wallet_chain_send_zil` | T3 | Cash App；一套版式覆盖所有链，差异只留字段 |
| 08 | 交易确认与手续费 | `wallet_security_verification` `gas_settings_page` `non_evm_gas_settings_page` `gas_tracker_page` | T4 | Rabby；手续费先讲金额与时间，Gwei 收进高级 |
| 09 | 收款与扫码 | `wallet_receive_qr` `scan_page` `image_crop_page` | T5/T7 | 二维码优先，地址分段可核对 |
| 10 | 交易记录 | `wallet_activity_page` `transaction_history_list` `transaction_detail_page` `transaction_detail_eth` `transaction_detail_trx` | T2/T5 | Rainbow；10 秒轮询只在页面可见时运行 |
| 11 | 兑换 | `dex_swap_home` `dex_swap_confirm` `dex_swap_history` `dex_token_select` `dex_limit_orders_page` | T3/T4 | Uniswap；输入防抖，丢弃过期报价 |
| 12 | N 购买与内购 | `swap_ast_home_build` `swap_ast_select_chain` `swap_ast_summary` `swap_ast_transactions` `swap_ast_transaction_detail` `iap_page` | T3 | 与 11 同版式 |
| 13 | 跨链 | `bridge_home_page` `bridge_select_chain_page` `bridge_history_page` | T3 | Across；错误说人话（现为 "Request syntax error"） |
| 14 | 签名与授权 | `message_sign_page` `token_approvals_page` `wallet_connect_page` `wc_session_list_page` `id_hub_sign_page` | T4 | Rabby；域名与风险置顶 |

### C 批 · 钱包开户与安全

| # | 单元 | 页面 | 模板 | 对标与重点 |
|---|---|---|---|---|
| 15 | 创建钱包 | `create_one` `create_two` `create_three` `create_password` `create_mpc_wallet` `create_finish` | T8 | Phantom；按钮文案不再三行折行 |
| 16 | 导入钱包 | `import_one` `import_cloud_backup` `import_keystore` `import_privatekey` `choose_import_coin` | T8 | 自动识别输入类型，敏感内容不进日志 |
| 17 | 备份 | `backup_one` `backup_two` `backup_three` `export_cloud_backup` `export_keystore_desc` `export_keystore_page` | T8 | 保持防截屏 |
| 18 | 钱包管理 | `wallet_list` `wallet_manage` `one_coin_wallet_manage` `edit_wallet` `edit_wallet_password` `add_watch_wallet_page` | T6 | 危险操作单独成组 |
| 19 | 地址簿 | `address_book_list` `add_address_page` `edit_address_page` `choose_coins_page` | T2 | 顺带清 3 条 analyzer 警告 |
| 20 | 智能账户 | `aa_home_page` `aa_account_list_page` `aa_account_create_page` `aa_account_detail_page` `aa_send_page` `aa_batch_transaction_body` `paymaster_select_page` `session_key_manage_page` | T1/T4 | 先讲好处，再给术语 |
| 21 | 硬件钱包 | `hardware_wallet_page` `device_scan_page` `hardware_wallet_accounts_page` `keystone_pair_page` `keystone_sign_page` `trezor_connect_page` | T8 | Ledger；扫描离页即停 |
| 22 | 抗量子账户 | `falcon_page` | T5 | 说明与风险分层 |

### D 批 · 钱包服务

| # | 单元 | 页面 | 模板 | 对标与重点 |
|---|---|---|---|---|
| 23 | 行情与组合 | `market_page` `market_coin_info` `portfolio_page` | T1/T5 | Coinbase；图表隔离重绘 |
| 24 | 赚取与质押 | `earn_page` `stablecoin_earn_page` `staking_home_page` `stake_page` `validator_list_page` `lending_page` `aave_action_page` | T1/T3 | Lido；年化写明来源与浮动 |
| 25 | 永续合约 | `perps_page` | T3 | Hyperliquid；强平价先于开仓按钮 |
| 26 | NFT | `nft_list_page` `nft_detail_page` `nft_send_page` `nft_batch_send_page` | T2/T5 | Rainbow；网格图按格子尺寸解码 |
| 27 | ENS | `ens_home_page` `ens_search_page` `ens_purchase_page` `ens_renew_page` `ens_management_page` | T3 | 总价与到期日前置 |
| 28 | 批量转账 | `batch_transfer_select_page` `batch_transfer_page` `csv_import_page` | T3 | 逐行校验 |
| 29 | DApp 浏览器 | `browser_page` `dapp_directory_page` `browser_collection` `browser_collection_info` `browser_collection_list` `browser_history_page` `browser_setting` | T2/T7 | Safari；取消 2 秒一次的剪贴板轮询 |
| 30 | AI 助手（钱包） | `wallet_assistant_page` | T4 | 结构化交易卡 + 确认 |
| 31 | 资讯与活动 | `news_page` `airdrop_home_page` `loyalty_home_page` `setting_share` | T2 | 空白页补四态 |
| 32 | 近场支付 | `local_packet_lab_page` `local_payment_lab_host` `local_payment_lab_page` | T3 | 实验功能明确标注 |

### E 批 · 挖矿、直播、设置

| # | 单元 | 页面 | 模板 | 重点 |
|---|---|---|---|---|
| 33 | 挖矿 V3 | `mining_v3_dashboard` | T1 | 收益与在线状态优先 |
| 34 | 挖矿 V2 | `mining_full_node_v2` `mining_node_detail_page` `mining_plans_v2` `mining_setting` `mining_today_v2` `share_mining` `mining_import` `mining_key_list` `mining_output_pk` `mining_output_tip` | T1/T5 | 密钥列表空白页补四态 |
| 35 | 挖矿 V1 | `full_node_page` `mining_index` `share_mining`（V1） `mining_settings` `mining_task_list` `select_mining_plans` `summary_page` `task_detail_page` `today_mining_page` | T1 | 仅维护：只换令牌、修缺陷 |
| 36 | 直播 | `live_home_page` `live_room_page` `go_live_page` | T7 | 弹幕层隔离重绘 |
| 37 | 设置（宿主） | `profile_home_page` `setting_home_page` `personal_setting` `about_app` `change_email_page` `setting_sys_language` `setting_theme` | T6 | 图标颜色收敛 |
| 38 | 安全设置 | `security_setting` `gesture_password_page` `google_auth_setup_page` | T6 | 整页转圈改骨架 |

### F 批 · 聊天核心

| # | 单元 | 页面 | 模板 | 对标与重点 |
|---|---|---|---|---|
| 39 | 会话列表 | `conversation_list_page` `unread_attention_page` | T2 | 微信、Telegram；单行更新不重建整表 |
| 40 | 聊天主界面 | `chat_page` 与气泡、输入栏、表情面板 | T2 | iMessage；气泡分组；长列表滑动不掉帧 |
| 41 | 聊天内扩展 | `thread_detail_page` `scheduled_messages_page` `history_share_page` `chat_export_page` `article_reader_page` `whiteboard_page` `chat_folder_management_page` `chat_lock_page` | T2/T6 | 统一工具页版式 |
| 42 | 聊天详情 | `chat_detail_page` | T6 | 2142 行，拆成分组子组件 |
| 43 | 位置 | `location_picker_page` `live_location_page` | T7 | 离页停止定位 |
| 44 | 媒体查看 | `image_viewer_page` `image_text_page` `video_player_page` `pdf_viewer_page` `text_document_preview_page` `media_gallery_page` `media_preview_page` | T7 | 缩略图解码尺寸 |
| 45 | 通话 | `call_screen` `group_call_screen` | T7 | FaceTime；计时只重建计时器 |
| 46 | 语音房 | `voice_room_list_page` `voice_room_page` | T2/T7 | 麦位状态不只靠颜色 |
| 47 | 联系人 | `contact_list_page` `official_accounts_page` `service_accounts_page` `enterprise_contacts_page` `chat_only_friends_page` `phone_contacts_page` `add_friend_page` | T2 | 2124 行，字母索引懒加载 |
| 48 | 联系人详情 | `contact_detail_page` `contact_settings_page` `contact_permissions_page` `common_groups_page` `friend_photos_page` `tags_management_page` `tag_contacts_page` `user_profile_page` | T5/T6 | 与 42 同组件 |
| 49 | 搜索 | `global_search_page` `chat_search_page` | T2 | 防抖；隐藏会话仍不可见 |
| 50 | 群组 | `create_group_page` `group_list_page` `group_members_page` `invite_members_page` `group_settings_page` | T2/T6 | 大群成员懒加载 |
| 51 | 群功能 | `group_album_page` `group_channels_page` `group_files_page` `group_media_hub_page` `group_topics_page` `bot_settings_page` `content_filter_settings_page` `token_gate_settings_page` `token_gate_verify_page` | T2/T6 | 统一空态 |
| 52 | 空间 | `space_list_page` `space_create_page` `space_detail_page` | T2/T5 | Discord |

### G 批 · 聊天资金、社交、设置

| # | 单元 | 页面 | 模板 | 对标与重点 |
|---|---|---|---|---|
| 53 | 红包与转账 | `send_red_packet_page` `red_packet_detail_page` `red_packet_history_page` `send_transfer_page` | T3 | 微信红包；金额校验不变 |
| 54 | 聊天内收付 | `transfer_page` `receive_page` `merchant_qr_page` `fiat_ramp_page` | T3 | 与 07、09 同版式 |
| 55 | 跨平台桥接 | `bridge_list_page` `bridge_detail_page` | T2 | 连接状态写成文字 |
| 56 | 登录 | `welcome_page` `login_page` `register_page` `reset_password_page` `oauth_webview_page` | T8 | 一屏一个问题 |
| 57 | 朋友圈与视频 | `moment_list_page` `moment_detail_page` `create_moment_page` `visibility_selection_page` `video_feed_page` | T2/T7 | 离屏视频暂停 |
| 58 | 故事 | `story_viewer_page` `create_story_page` `story_viewers_page` | T7 | Instagram；预载仅一张 |
| 59 | 发现 | `discover_page` `channel_discover_page` `listen_page` `nearby_page` `social_hub_page` `social_graph_page` `user_similarity_page` | T2 | 入口按使用频率分组 |
| 60 | 小程序与游戏 | `mini_app_market_page` `mini_app_page` `game_center_page` `game_scaffold` `block_drop_page` `game_2048_page` `match3_page` `minesweeper_page` | T2/T7 | 后台暂停游戏循环 |
| 61 | 贴纸 | `sticker_store_page` `ai_sticker_generate_page` `custom_sticker_pack_page` `sticker_import_page` `sticker_publish_page` `sticker_subscriptions_page` | T2 | 两仓重复贴纸（959 KB）合并 |
| 62 | 治理与积分 | `proposals_list_page` `proposal_detail_page` `create_proposal_page` `points_dashboard_page` `points_admin_page` `leaderboard_page` `redemption_page` | T1/T2 | 投票权重写清楚 |
| 63 | 个人资料 | `profile_page` `profile_edit_page` `avatar_studio_page` `nft_avatar_picker_page` `set_username_page` `status_page` `services_page` `n42_bean_page` `orders_and_cards_page` `profile_address_manage_page` `profile_invoice_manage_page` `profile_ringtone_select_page` | T5/T6 | 与 37 同版式 |
| 64 | 二维码与收藏 | `my_qrcode_page` `scan_qr_page` `favorite_list_page` | T7/T2 | 与 09 统一扫码 |
| 65 | AI 助手（聊天） | `ai_assistant_page` `ai_assistant_settings_page` `local_llm_settings_page` `translation_settings_page` | T2/T6 | 流式输出只重建最后一条 |
| 66 | 聊天安全 | `security_settings_page` `privacy_security_page` `privacy_settings_page` `sas_verification_page` `totp_2fa_setup_page` `change_email_page` `change_password_page` `hidden_chats_page` | T6 | 2563 行，拆分组；安全逻辑不动 |
| 67 | 聊天设置 | `settings_page` `about_page` `account_switch_page` `appearance_settings_page` `chat_background_page` `chat_settings_page` `language_settings_page` `quick_replies_page` `system_accounts_page` | T6 | 与 37 同组件 |
| 68 | 通知与存储 | `notification_settings_page` `notification_filter_page` `on_chain_notifications_page` `auto_download_settings_page` `backup_restore_page` `storage_management_page` `room_storage_detail_page` | T6 | 存储统计放到后台计算 |

### H 批 · 文案（紧跟 A 批，不等其他单元）

| # | 单元 | 范围 | 重点 |
|---|---|---|---|
| 69 | 繁体中文术语 | 宿主 `lib/l10n/intl_zh_TW.arb`（1891 条） | 机翻误译会误导资金操作，见下 |
| 70 | 其余语言抽查 | 宿主与 chat 的其他语言 | 先查金额、签名、风险类文案 |

渲染中文界面时已确认的误译：质押按钮是乱码 `ـע`；Positions 译成"職位"；Portfolio 译成"資料夾"；
Burn 译成"燒傷"；Gas 译成"氣體"或"汽油"；Gasless 译成"無氣"；Keystone 译成"梯形校正"。
另外 App 只有繁体中文，没有简体；是否新增由产品决定。

## 6. 执行顺序

A → 69 → B → F → C → D → E → G → 70。先做用得最多的钱包核心和聊天核心，再铺开。每批结束跑两仓全量测试，并与升级前基线对照。

离线渲染能证明版式、文案、四态和构建开销，不能证明真机帧率、耗电和原生插件行为；后者需要真机单独测。

## 7. 完成情况（2026-12-24）

70 个单元的代码均已完成。每个有界面的单元都有新旧对照视频（`step-NN-名称.mp4`，左旧右新，上翻切页）；
单元 03 是图片与网络底座，没有独立界面，不出视频。视频不进仓库。

尚未验证：Android / iOS 原生构建、真机帧率与耗电、截屏保护、相机、蓝牙硬件钱包、生物识别。

留给产品决定（代码未改）：

- NFT 发送与跨链执行前没有二次安全验证；是否补上会改变资金操作流程。
- NFT 头像只核对"持有该系列任意一枚"，没有核对具体 Token ID。
- 理财页进入质押时没带地址，持仓始终为空。
- 批量转账的币种列表按 `symbol` 过滤，可能选不到内置原生币。
- 聊天锁在没有生物识别时没有可用的 PIN 入口。
- 联系人索引只认英文字母，中文名全部归入 `#`。
- 宿主是否新增简体中文。

## 8. 参考

1. <https://developer.apple.com/documentation/technologyoverviews/liquid-glass>
2. <https://design.google/library/expressive-material-design-google-research>
3. <https://coingetter.com/reviews/phantom-review-2026>
4. <https://crawlux.com/compare/rainbow-vs-phantom/>
5. <https://docs.tenderly.co/simulations/guides/rabby-wallet>
6. <https://support.metamask.io/manage-crypto/transactions/simulations/>
7. <https://diyai.io/ai-tools/crypto/ai-crypto-wallets/>
