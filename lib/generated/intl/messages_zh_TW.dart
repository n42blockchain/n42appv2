// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh_TW locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'zh_TW';

  static String m0(deviceName, os) =>
      "您的帳號剛剛登入 ${deviceName} (${os})。如果這不是您本人所為，我們建議您更改密碼。";

  static String m1(price) => "目前價格：\$${price}";

  static String m2(symbol) => "價格提醒 · ${symbol}";

  static String m3(s) => "${s} 秒後重新發送";

  static String m4(message) => "購買失敗：${message}";

  static String m5(productId) => "購買成功：${productId}";

  static String m6(productId) => "已恢復購買：${productId}";

  static String m7(value) => "金額大於 ${value}。";

  static String m8(value) => "錢包已存在，錢包名稱為“${value}”";

  static String m9(value) => "輸入超過 ${value} 的金額。";

  static String m10(value) => "第 ${value} 行的位址重複";

  static String m11(value) => "餘額不足：總金額將超過可用的${value}";

  static String m12(value) => "第 ${value} 行位址無效";

  static String m13(value) => "第 ${value} 行的金額無效";

  static String m14(value) => "最多 ${value} 個收款人";

  static String m15(token) => "需先授權 ${token} 才能繼續";

  static String m16(impact) => "價格影響過高（${impact}）！請謹慎操作。";

  static String m17(secs) => "報價將在 ${secs} 秒後過期";

  static String m18(value) => "賺取高達 ${value}% APY";

  static String m19(value) => "每 ${value} 秒自動刷新";

  static String m20(address) => "已新增帳戶 ${address}";

  static String m21(address, network) =>
      "您想追蹤這個硬體錢包帳戶嗎？\n\n地址：${address}\n網路：${network}";

  static String m22(app) => "目前應用程式：${app}";

  static String m23(days) => "${days} 天前";

  static String m24(value) => "匯入帳戶失敗：${value}";

  static String m25(date) => "上次連線：${date}";

  static String m26(app) => "確保 ${app} 應用在您的 Ledger 上開啟";

  static String m27(name) => "您確定要從已儲存的裝置中刪除「${name}」嗎？";

  static String m28(value) => "領取 ${value} 積分";

  static String m29(amount, symbol, network) =>
      "請求 ${amount} ${symbol}（${network}）";

  static String m30(value) => "移除自訂網路 ${value}？該網路的餘額將不再顯示，鏈上資產不受影響。";

  static String m31(max) => "備註太長：最多 ${max} 位元組（一個中文字佔 3 位元組）。";

  static String m32(value) => "預估 Gas：約 ${value} 單位";

  static String m33(reason) => "原因：${reason}";

  static String m34(value) => "${value} 天解除質押";

  static String m35(value) => "剩餘 ${value} 天";

  static String m36(value) => "取消質押需要 ${value} 天。在此期間您的代幣將被鎖定。";

  static String m37(value) => "您沒有足夠的“${value}”";

  static String m38(value) => "無法取得「${value}」帳戶";

  static String m39(value) => "首次轉帳最低需要 ${value} XRP";

  static String m40(count) => "新增 (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: '偵測到 1 個新代幣', other: '偵測到 ${count} 個新代幣')}，點按查看";

  static String m42(symbol, amount) =>
      "發送 ${symbol} 需要錢包中至少有 ${amount} TON 支付網路費，未用完的 TON 會退回。";

  static String m43(value) => "未加入${value}鏈。";

  static String m44(value) => "${value} 有未完成的交易，請稍後重試。";

  static String m45(value) => "找不到 ${value} 的位址。";

  static String m46(value) => "${value} 餘額不足。";

  static String m47(value, value1) =>
      "每個 XRP 帳戶必須保留 ${value} XRP（${value1} drops）作為基礎儲備，此金額無法花費。";

  static String m48(value, value1) =>
      "帳戶每擁有一個物件，儲備就會增加 ${value} XRP（${value1} drops）。";

  static String m49(value, value1) =>
      "此帳戶擁有 ${value} 個物件，因此額外保留了 ${value1} XRP。";

  static String m50(message) => "進入直播間失敗\n${message}";

  static String m51(value) => "手勢圖案輸入錯誤，還剩 ${value} 次機會";

  static String m52(value) => "手勢圖案輸入錯誤，還剩 ${value} 次機會";

  static String m53(value) => "您已成功設定 ${value}，並將開始使用 N42Wallet 進行驗證！";

  static String m54(value) =>
      "加入我在 @N42Wallet 上的 ${value} 群組，成為 Layer 1 鏈的早期礦工，在您的手機上獲取加密貨幣！";

  static String m55(value, value1) => "您確定要鎖定 ${value} N 直到 ${value1} 來執行節點嗎？";

  static String m56(value) => "匯入失敗：${value}";

  static String m57(value) => "需要至少 ${value} 的質押餘額才能獲得獎勵。";

  static String m58(value, value1) => "${value} N / 每開採 ${value1} 個區塊";

  static String m59(value) => "必須是 ${value} 個字符";

  static String m60(symbol) => "投入金額（${symbol}）";

  static String m61(amount, symbol) => "餘額：${amount} ${symbol}";

  static String m62(label) => "判定「${label}」獲勝並結算？此操作不可撤銷。";

  static String m63(n) => "${n} 分鐘";

  static String m64(n) => "結果 ${n}";

  static String m65(label, pct) => "${label} 獲勝（${pct}%）";

  static String m66(shares, avg, after) =>
      "預計獲得 ${shares} 份額 · 均價 ${avg}% · 成交後 ${after}%";

  static String m67(reason) => "贖回失敗：${reason}";

  static String m68(label) => "結果：${label}";

  static String m69(n) => "賣出 ${n}";

  static String m70(value) => "${value} 餘額不足。";

  static String m71(value) => "${value} 即將轉入...";

  static String m72(value) =>
      "在 App 內兌換的 ${value} 將很快發放到您的錢包，且無法透過此流程出售。它可用於運行節點。";

  static String m73(value) => "最大 ${value} 個字符";

  static String m74(value) => "已支援 ${value} 鏈！";

  static String m75(value) => "已支援 ${value} 鏈，是否要新增？";

  static String m76(value) => "${value} 地址連線測試失敗！";

  static String m77(value) => "RPC 回報的 Chain ID 為 ${value}，與您填寫的不一致。";

  static String m78(address, asset) => "收款地址 ${address} 尚未加入資產 ${asset},無法接收。";

  static String m79(spender, token) =>
      "撤銷 ${spender} 動用你的 ${token} 的權限？這會發送一筆交易並消耗手續費。";

  static String m80(action) => "授權${action}";

  static String m81(name) => "${name} · 資產顯示設定";

  static String m82(index) => "操作 #${index}：地址或金額無效";

  static String m83(amount, count) =>
      "此錢包另有 ${amount} BTC 位於 ${count} 個其他地址（例如其他應用產生的找零地址）。本應用只管理第一個地址。";

  static String m84(action) => "確認${action}";

  static String m85(key) => "公鑰：${key}";

  static String m86(count) => "找到 ${count} 台裝置";

  static String m87(name) => "${name}濾鏡";

  static String m88(name, gift) => "${name} 送出 ${gift}";

  static String m89(reason) => "載入失敗：${reason}";

  static String m90(name) => "${name} 來了";

  static String m91(count) => "${count} 人";

  static String m92(value) => "缺少 ${value} 的父鏈";

  static String m93(time) => "${time} 後截止";

  static String m94(shares) => "持 ${shares}";

  static String m95(amount, symbol) => "成交量 ${amount} ${symbol}";

  static String m96(name) => "移除 ${name}？";

  static String m97(host) =>
      "國際化 RPC 主機名稱：${host}\\n此名稱可能與其他服務相似，請另行核實其 ASCII 主機名稱。";

  static String m98(amount, symbol, protocol) =>
      "透過 ${protocol} 質押 ${amount} ${symbol}？這將從您的錢包發送一筆鏈上交易。";

  static String m99(name, decimals) => "${name} · ${decimals} 位小數";

  static String m100(asset, contract, address) =>
      "帳戶 ${address} 尚未新增資產 ${asset}（${contract}）。";

  static String m101(imported, skipped) => "已匯入錢包：${imported}。已略過：${skipped}。";

  static String m102(value) => "餘額：${value}";

  static String m103(value) => "基礎費用：${value} Gwei";

  static String m104(value) => "剪貼簿將於 ${value} 秒後自動清除";

  static String m105(value) => "第 ${value} 列：缺少欄位";

  static String m106(value) => "${value} 天";

  static String m107(value) => "已連線至 ${value}";

  static String m108(value) => "Gas 費用：${value}";

  static String m109(value) => "${value} 小時";

  static String m110(value) => "匯入有效收款人（${value}）";

  static String m111(quote, base) => "限價（每 ${base} 的 ${quote} 價格）";

  static String m112(value) => "限價 ${value}";

  static String m113(value) => "行情（${value}）";

  static String m114(value) => "最低餘額：${value}";

  static String m115(value) => "訂單（${value}）";

  static String m116(value) => "持倉（${value}）";

  static String m117(value) => "收款人：${value}";

  static String m118(value) => "已找到代幣：${value}";

  static String m119(value) => "代幣：${value}";

  static String m120(value) => "交易：${value}";

  static String m121(valid, issues) => "有效：${valid}。問題：${issues}。";

  static String m122(value) => "…另有 ${value} 個問題";

  static String m123(volume, interest) => "成交量：${volume} · 未平倉量：${interest}";

  static String m124(value) => "錢包 ${value}";

  static String m125(value) => "${value} 小時前更新";

  static String m126(value) => "${value} 分鐘前更新";

  static String m127(number) => "區塊 #${number}";

  static String m128(index) => "裝置 ${index}";

  static String m129(value) => "${value} 毫秒";

  static String m130(count) => "${count} 筆交易";

  static String m131(value) => "0~${value} 個字符";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("編輯"),
    "Verification": MessageLookupByLibrary.simpleMessage("驗證"),
    "address_Information": MessageLookupByLibrary.simpleMessage("地址資訊"),
    "copy": MessageLookupByLibrary.simpleMessage("複製成功"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("複製地址"),
    "descO": MessageLookupByLibrary.simpleMessage("描述（可選）"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "更改密碼",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("知道了"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage("新裝置登入"),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "請使用不同主機的 RPC 再次核對。",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage("廣播已簽署的轉帳"),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage("產生驗證碼（5 分鐘）"),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage("檢查網路支援"),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce 已使用，記錄已清除。再次付款前請核實入帳情況。",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage("證明或簽名無效或已過期"),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "僅限啟用 Falcon 的 N42 網路。其他鏈轉入的資產可能無法取回。不支援 personal_sign、EIP-712 或 permit。",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage("地址所有權證明"),
    "falcon_replay": MessageLookupByLibrary.simpleMessage("重送同一筆已簽署交易"),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage("簽署驗證碼"),
    "falcon_verified": MessageLookupByLibrary.simpleMessage("簽名驗證成功"),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage("驗證地址證明"),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage("驗證已簽署的轉帳"),
    "file": MessageLookupByLibrary.simpleMessage("文件"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage("新增衍生路徑"),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("清除"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage("清除搜尋"),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("清除文字"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("關閉"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage("匯出金鑰"),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("手電筒"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("前進"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage("按系列分組"),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage("隱藏密碼"),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("新增分頁"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("上一個"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage("交換幣種"),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage("捲動到底部"),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage("捲動到頂部"),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage("顯示密碼"),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("停止"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage("切換兌換方向"),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("分頁"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "快取餘額 · 更新失敗",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage("已知餘額"),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "僅顯示主網餘額。未取得或查詢失敗的網路不會視為零餘額。",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "各網路餘額",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "此網路沒有可用的主網帳戶",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage("尚未取得餘額"),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage("開啟網路"),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "所選錢包已無此資產，請返回錢包重新選擇。",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("漲破 ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("跌破 ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage("價格符合以下條件時提醒我"),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage("啟用此提醒"),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "請輸入大於 0 的有效價格",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("移除"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("設定提醒"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage("目標價（美元）"),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage("更新提醒"),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "代幣只能在同一網路內發送。從其他網路發送可能會導致遺失。",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage("掃描接收"),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "開啟區塊瀏覽器以查看此智慧帳戶的鏈上交易。",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage("版本、網站與支援"),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage("無法載入交易記錄。"),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "所有錢包的本機交易記錄。開啟資產頁可同步最新交易。",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("全部"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "獲得支出權限的合約",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage("代幣合約"),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage("批量轉帳"),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "向多個收款人轉帳或匯入 CSV",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage("生物辨識驗證"),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Face ID／指紋設定",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "管理連線；中斷連線不會撤銷代幣授權。",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage("顯示貨幣"),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "資產估值目前以美元顯示。",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "無法載入 DeFi 持倉，點擊重試。",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "正在載入 DeFi 持倉…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage("DeFi 持倉"),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "應用程式顯示語言",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "匯出加密錢包備份",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage("目前資金費率"),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage("Gas 追蹤"),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage("網路費用與價格提醒"),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage("硬體錢包"),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("載入更多"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("主網"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "管理錢包與偏好設定",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "建立、匯入及管理錢包",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage("標記價格"),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage("最高槓桿"),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "管理網路與 RPC 端點",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage("未平倉量"),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage("預言機價格"),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage("身分驗證與錢包保護"),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "報價已變更或過期，請檢查最新報價後再確認。",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("評價 N42"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage("開啟應用程式商店"),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage("已儲存的收款地址"),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("收起"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("測試網"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage("外觀與顯示模式"),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage("24 小時成交量（美元）"),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage("錢包管理"),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "僅自動連線至已驗證的 DApp；簽署交易仍須每次確認",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "選擇要從此瀏覽器移除的內容",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "清除瀏覽資料",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "查看並撤銷網站存取權限",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "連線與安全",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage("快取檔案"),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Cookie 與網站儲存資料",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "搜尋紀錄",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "瀏覽器內網站",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage("請輸入網址"),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage("輸入描述"),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("瀏覽器"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage("清除瀏覽器快取"),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage("自動連接DApp"),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("全部關閉"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("完成"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("歷史"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage("清除所有歷史記錄"),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage("清除所有瀏覽記錄？"),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage("歷史記錄已清除"),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("今天"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("昨天"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("發現 DApp"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("熱門"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("跨鏈橋"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("書籤"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("工具"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage("尚未加書籤"),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("書籤"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("名稱"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage("請輸入名稱"),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("網址"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("描述"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "尚無已連線的 DApp",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage("隱私與資料"),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "撤銷所有瀏覽器內網站的存取權限？",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "撤銷此網站的存取權限？下次仍需重新請求才能取得錢包地址。",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "請至少選擇一項要清除的資料",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("同意"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage("該訊息已被刪除"),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("交易"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("連接"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage("可用網路"),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("訊息簽名"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("連接中"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage("正在配對，請稍候。"),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("斷開"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("拒絕"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage("已封鎖"),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage("注意"),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("安全"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage("已驗證"),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "請選擇此網路可支出的主網錢包，觀察帳戶無法簽署兌換。",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "交易參數無效或執行失敗，請重新取得報價後重試。",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "兌換已提交，但未能更新歷史記錄。請勿重複提交。",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "網路費用由此智慧帳戶支付。",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage("支出帳戶"),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage("使用智慧帳戶"),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("聊天 ID"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "分享你的聊天 ID，讓好友找到你",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage("重新發送驗證碼"),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage("生物辨識掃描提示"),
    "g_face_10": MessageLookupByLibrary.simpleMessage("掃描您的指紋或臉部進行身份驗證。"),
    "g_face_3": MessageLookupByLibrary.simpleMessage("提示"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("前往設定"),
    "g_face_7": MessageLookupByLibrary.simpleMessage("掃描您的臉部或指紋以繼續。"),
    "g_face_8": MessageLookupByLibrary.simpleMessage("返回"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage("Google 身份驗證器"),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "使用 Google Authenticator App 掃描二維碼",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage("或手動輸入金鑰："),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage("輸入 6 位驗證碼"),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "開啟後，每次發起轉帳時需透過 Google 驗證器進行身份驗證。",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage("驗證碼錯誤，請重試"),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "尚未綁定 Google 驗證器",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage("綁定成功"),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage("清除日期"),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "匯出符合條件的本機記錄（CSV）",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "無法匯出交易記錄，請重試。",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "篩選與 CSV 匯出包含此裝置上所有符合條件的記錄。請開啟資產頁同步最新鏈上活動。",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("個人資料"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("新聞"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("驗證"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("邀請朋友"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("行情"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("已取消"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage("請檢查網路連線後重試"),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage("暫無可購買商品"),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage("恢復購買"),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage("正在恢復購買…"),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("重試"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage("應用商店暫不可用"),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("購買"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("刪除失敗！"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Gas 限額"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("沒有更多了"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("載入中"),
    "g_key_108": MessageLookupByLibrary.simpleMessage("地址簿"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("匯入錢包"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("管理"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("新增地址"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("刪除"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("儲存"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("複製"),
    "g_key_12": MessageLookupByLibrary.simpleMessage("建立/匯入錢包"),
    "g_key_126": MessageLookupByLibrary.simpleMessage("主題"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("系統"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("淺色"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("深色"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("錢包列表"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("暫無資料"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("金額無效"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("主錢包"),
    "g_key_140": MessageLookupByLibrary.simpleMessage("交易成功"),
    "g_key_146": MessageLookupByLibrary.simpleMessage("密碼錯誤"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("測試網"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("主網"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("系統語言"),
    "g_key_15": MessageLookupByLibrary.simpleMessage("設為主錢包"),
    "g_key_155": MessageLookupByLibrary.simpleMessage("錢包地址"),
    "g_key_156": MessageLookupByLibrary.simpleMessage("掃描以複製地址"),
    "g_key_159": MessageLookupByLibrary.simpleMessage("新增"),
    "g_key_16": MessageLookupByLibrary.simpleMessage("選擇驗證錢包"),
    "g_key_163": MessageLookupByLibrary.simpleMessage("代號"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("貼上"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("選擇鏈"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("交易失敗"),
    "g_key_179": MessageLookupByLibrary.simpleMessage("這是我的錢包地址"),
    "g_key_181": MessageLookupByLibrary.simpleMessage("其他"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("已成功儲存"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("成功"),
    "g_key_192": MessageLookupByLibrary.simpleMessage("確定要刪除此錢包嗎？"),
    "g_key_193": MessageLookupByLibrary.simpleMessage("啟用"),
    "g_key_195": MessageLookupByLibrary.simpleMessage("沒有存取相機的權限。"),
    "g_key_196": MessageLookupByLibrary.simpleMessage("區塊瀏覽器"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("最大"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("資產"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("帳本是空的！"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("交易概覽"),
    "g_key_203": MessageLookupByLibrary.simpleMessage("連結錯誤，請重新掃描 QR Code。"),
    "g_key_206": MessageLookupByLibrary.simpleMessage("修改密碼"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("舊密碼"),
    "g_key_208": MessageLookupByLibrary.simpleMessage("正在同步餘額..."),
    "g_key_209": MessageLookupByLibrary.simpleMessage("私鑰"),
    "g_key_21": MessageLookupByLibrary.simpleMessage("請輸入錢包密碼"),
    "g_key_210": MessageLookupByLibrary.simpleMessage("私鑰錯誤"),
    "g_key_213": MessageLookupByLibrary.simpleMessage("行情資訊"),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage("密碼不符。"),
    "g_key_29": MessageLookupByLibrary.simpleMessage("餘額"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("添加失敗！"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("接收"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("轉帳"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("收款人"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("掃描QR Code"),
    "g_key_41": MessageLookupByLibrary.simpleMessage("輸入錢包位址"),
    "g_key_43": MessageLookupByLibrary.simpleMessage("可用餘額"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("數量"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage("可用餘額不足，無法支付此交易。"),
    "g_key_48": MessageLookupByLibrary.simpleMessage("發送"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("加載失敗！"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("錢包"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("建立"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("從"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("確認"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("取消"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("所有代幣"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("設定"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage("帳戶建立成功"),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage("帳戶詳情"),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage("帳戶名稱"),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage("輸入帳號名"),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage("帳戶類型"),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("啟用"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "新增您的第一個操作",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage("新增操作"),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "正在計算地址...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "無法計算地址。請再試一次。",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("授權"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("批次"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage("原子執行"),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage("一次執行多個操作"),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "在單一操作中發送多個交易",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage("批次執行失敗"),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "沒有儲存的模板",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage("批量操作"),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage("節省 Gas"),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "另存為模板",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "正在提交...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage("批量提交成功"),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "載入模板",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "模板名稱",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "輸入模板名稱",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "模板已儲存",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage("範本"),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage("批量交易"),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "授權與兌換在一筆交易中完成，不再需要兩次確認",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "一鍵批次操作",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "由贊助方支付交易費，或使用 ERC-20 代幣代替 ETH 支付",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "使用任何代幣支付 Gas",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "如果您遺失私鑰，可以透過可信任聯絡人恢復存取權限",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "社交恢復",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "支援無gas交易的模組化ERC-7579智慧帳戶",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("由"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("鏈"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("鏈 ID"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("變更"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage("檢查狀態"),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage("即將推出"),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "這是預先計算的地址，帳戶會在您的第一筆交易時部署。",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage("建立智慧帳戶"),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "建立您的第一個智慧型帳戶",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage("建立工作階段金鑰"),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("已建立"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("自訂"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "帳戶將在您的第一筆交易時自動部署",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("已部署"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage("正在部署..."),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "部署將在您的第一筆交易時自動進行。",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "體驗具有增強功能的下一代以太坊帳戶",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("詳情"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "混合 EOA/智慧帳戶 - 無需部署",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("錯誤"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage("預估 Gas"),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage("執行批次"),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("已到期"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("到期"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("工廠合約"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("免費"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Gas 估算失敗，使用預設值",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage("Gas 支付"),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Gas 支付選項",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Gas 由贊助方支付",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("免 Gas 費"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "無 Gas 交易和批量操作",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "具有 ZeroDev 插件支援的模組化帳戶",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("標籤"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage("上次活動"),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage("我的智慧帳戶"),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage("尚無智慧帳戶"),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "沒有符合您的篩選條件的帳戶",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage("未新增任何操作"),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "沒有工作階段金鑰",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage("未部署"),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "建立智慧帳戶（免費，無需 ETH）",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "存入資金 — 可接收任何 EVM 代幣",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "透過 Paymaster 免 Gas 費交易",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("操作"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("擁有者"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "用代幣支付 Gas",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "用你的 ETH 支付 Gas 費",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage("付款代幣"),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage("使用 ETH 支付"),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "條鏈",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "正在檢查可用性...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage("支援的鏈"),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "選擇交易 Gas 費的支付方式",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage("預估費用"),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "無法載入 Gas 支付選項",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage("重試"),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Gas 代付暫未開放，請使用帳戶餘額支付 Gas。",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("待部署"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("權限"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage("預覽地址"),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("已就緒"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage("接收地址"),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("重試"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("撤銷"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "您確定要撤銷此工作階段金鑰嗎？已授權的 DApp 將無法再執行交易。",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage("撤銷工作階段金鑰"),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage("已撤銷本機工作階段記錄"),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage("已撤銷"),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage("正在撤銷工作階段金鑰..."),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "具有高級安全功能的多重簽名帳戶",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("已儲存"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage("選擇鏈"),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "選擇 Paymaster",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("已選擇"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage("使用您的智慧帳戶發送代幣"),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage("交易失敗"),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 天"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1小時"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30天"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7天"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "例如100.00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "最大金額",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "我了解此金鑰的權限",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "與已授權的 DApp 合約互動",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "建立工作階段金鑰失敗",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "已儲存本機工作階段記錄",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "例如Uniswap、Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "標籤/DApp名稱",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "工作階段金鑰詳情",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage("有效期限"),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "高風險－僅信任經過驗證的 DApp",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage("工作階段金鑰"),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "僅管理本機記錄，不會變更鏈上權限。",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "DApp 訪問",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "完全控制",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "僅發送",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage("高風險"),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage("低風險"),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "中等風險",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "確認前檢查權限",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "選擇權限級別",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "在設定額度內轉移代幣",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "單一擁有者的基本智慧帳戶 - 推薦給大多數使用者",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage("智慧帳戶"),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage("智慧錢包"),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage("消費限額"),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage("贊助（免費）"),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage("智慧帳戶"),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage("Gas 總計"),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage("交易"),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage("看全部"),
    "g_key_address": MessageLookupByLibrary.simpleMessage("地址"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage("請輸入名稱"),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage("請輸入地址"),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage("請選擇幣種"),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage("編輯地址"),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage("刪除成功"),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("選擇幣種"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("搜尋幣種"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage("進階功能"),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("進行中"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("發現"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage("分發"),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage("已結束"),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "暫無已驗證活動",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("待確認"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("來源"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "前往「來源」瀏覽由服務商維護的活動目錄。",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "第三方活動可能是惡意的。簽名前請務必核對專案網域與交易內容。",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage("空投"),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage("即將開始"),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("熱門"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("進行中"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage("新增收款人"),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage("廣播中..."),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage("全部清除"),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage("確認批量轉帳"),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("繼續"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "CSV 格式：地址,金額,標籤",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("完成"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "正在估算 Gas...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "批量轉帳僅支援 EVM 鏈",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage("匯出 CSV"),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage("批量轉帳說明"),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage("匯入 CSV"),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage("備註是可選的"),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "使用 Multicall3 降低 Gas 費",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage("沒有支援的代幣"),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage("收款人"),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage("選擇代幣"),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "在一筆交易中將代幣發送到多個地址",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage("簽名中..."),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "向左滑動即可刪除收款人",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage("批量轉帳"),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage("總金額"),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "區塊瀏覽器 URL（選填）",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "不支援此鏈",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage("最便宜"),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "您將收到（預計）",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage("最快"),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage("取得報價"),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage("跨鏈記錄"),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage("沒有可用的路線"),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage("推薦"),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("重新整理"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("路線"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage("搜尋鏈..."),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("選擇"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage("選擇代幣"),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage("滑點"),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "已完成",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage("失敗"),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "進行中",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage("處理中"),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("跨鏈"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage("跨鏈失敗"),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage("交易待處理"),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage("跨鏈成功"),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "鎖定直至",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "提交贖回前，請先確認鎖定期已結束。",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC仍處於鎖定狀態",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage("贖回 vBTC"),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "已解鎖 — 可以贖回",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "我了解風險並希望繼續",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage("繼續質押"),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "運作方式",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC將被鎖定，直到時間鎖到期。在下面的介面中完成質押過程。",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "您的 BTC 將在整個質押期內被鎖定，無法提前取出。",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "該鎖定由比特幣 OP_CHECKLOCKTIMEVERIFY (CLTV) 強制執行，無法繞過。",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "智能合約風險：儘管經過審計，但沒有任何協議是完全無風險的。",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "最低質押：0.001 BTC。最短鎖定期：0.125 天（約 3 小時）。",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "風險提示",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "您的 BTC 鎖定在帶有時間鎖（CLTV）的 2-of-2 多重簽名地址中，由您的金鑰和 N42 金庫金鑰共同保護。",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "鎖定你的比特幣",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "鏈上確認後，vBTC 將以 1:1 的比例鑄造到您的錢包中。",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "鑄造 vBTC",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "持有vBTC即可賺取質押獎勵。 vBTC 也可用於 DeFi 協定。",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage("賺取獎勵"),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "當鎖定期到期時，銷毀您的 vBTC 以收回您的原始 BTC。",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "解鎖後贖回",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage("BTC 自託管質押"),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("知道了"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. 選擇支援NFT的代幣",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. 前往 NFT 分頁",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. 選擇要銷毀的 NFT",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage("4. 點選「銷毀」按鈕"),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("步驟："),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "要銷毀 NFT，請前往 NFT 詳情頁並點選「銷毀」按鈕。",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage("熱門網路（點擊填入）"),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "該鏈暫不支援轉賬，敬請期待",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "所有資產均低於 1 美元",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage("其他資產"),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "點選即可顯示全部",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("最近"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage("帳戶"),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "此網站請求查看您的錢包地址並發起交易建議。未經您批准，它無法轉移資金。",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage("連接錢包"),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "偵測到本裝置疑似已 Root/越獄。在存在安全風險的裝置上使用錢包會增加私鑰洩露與未授權存取的風險，請謹慎操作。",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "裝置安全警告",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "授權完成，點擊「兌換」繼續。",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage("精確金額"),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage("無限"),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "無限授權：路由合約可隨時動用此代幣。這是常見做法，但若合約遭入侵，會有風險。",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage("正在授權…"),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage("最佳路線"),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage("最佳來源"),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("鏈"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage("確認兌換"),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage("Gas 預估"),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage("DEX 記錄"),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage("最少收到"),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("沒有代幣"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage("未找到代幣"),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage("價格走勢圖"),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage("價格影響"),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage("報價失敗"),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "報價服務暫時不可用，請稍後再試。",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage("搜尋符號/名稱/地址"),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("選擇"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage("最大滑點"),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage("已確認"),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage("失敗"),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage("處理中"),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage("已報價"),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("兌換"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage("兌換已提交"),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "代幣服務不可用，目前顯示精簡的離線清單。",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "兌換已攔截：路由合約地址無法識別，為保障資金安全已取消本次交易。",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("您支付"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("您收到"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "進行中的產品",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage("批次"),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage("最佳 APY"),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("銷毀"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("買N"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "使用 N42 協議購買 N",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "發現已驗證的第三方活動",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage("跨鏈轉帳"),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage("每日鏈上積分"),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("DEX 兌換"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage("開始質押"),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage("載入APY..."),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("挖礦"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage("賺取更多"),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "原生 Solana 質押",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage("沒有進行中的持倉"),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "參與節點挖礦賺取獎勵",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage("永續"),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage("快速工具"),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage("推薦"),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage("選擇兌換類型"),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage("存入"),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "經 Aave 賺取 USDC / USDT / DAI 活期收益",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "暫無可用的穩定幣市場",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "穩定幣活期",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "用 Lido 質押 ETH",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("兌換"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("賺幣"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage("總收益"),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage("看全部"),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "已更新解析位址",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("進階"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage("年費"),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("可註冊"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("基本價格"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage("正在檢查可用性..."),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("提交"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage("提交失敗"),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "註冊提交已過期，請重新開始註冊程序。",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage("提交中..."),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage("確認續期"),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage("確認並發送"),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "確認 ENS 解析",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage("地址已複製"),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage("目前到期日"),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage("剩餘天數"),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "註冊並管理您的 .eth 域名",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage("偵測到 ENS 名稱"),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("已到期"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("到期日"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage("延長註冊期限"),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("失敗"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage("正在完成註冊"),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage("開始使用 ENS"),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "取得您的 .eth 名稱",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "位址無效（必須是 0x + 40 個十六進位字元）",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage("ENS 名稱無效"),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage("現在是你的了！"),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "註冊期間請保持應用程式打開",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "管理您的 Web3 身份",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage("最少 3 個字符"),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage("我的域名"),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("ENS 名稱"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage("新到期日"),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage("新所有者地址"),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage("還沒有域名"),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("擁有者"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage("請稍等"),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage("高級名稱"),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage("價格明細"),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("主要"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage("主名稱設定成功"),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage("處理中..."),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage("註冊 ENS"),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("註冊"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "您在以太坊上的去中心化身份",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage("註冊失敗"),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage("立即註冊"),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage("註冊中..."),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage("註冊資訊"),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "註冊期限",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage("啟用到期提醒"),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "到期前30天、7天及1天通知",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("續期"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage("延長您的域名註冊期限"),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage("續期成功"),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage("解析位址"),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage("正在解析 ENS..."),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("搜尋"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "尋找可用的 .eth 名稱",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage("搜尋 .eth 名稱"),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "輸入 ENS 名稱進行搜尋",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage("搜尋並註冊"),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage("搜尋 ENS"),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "無法傳送到您自己的地址",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage("以太坊名稱服務"),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage("設定為主要"),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage("標準名稱"),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "開始註冊",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("步驟1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("步驟2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("步驟3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage("建立子網域"),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "子網域已建立",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage("刪除子網域"),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "該子網域將會永久刪除。",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "子網域已刪除",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage("還沒有子域"),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "僅使用字母、數字和連字符",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage("子網域標籤"),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "例如部落格、郵件、應用程式",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage("擁有者地址"),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "留空以使用當前錢包",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("子域"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("成功！"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage("建議"),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage("文字記錄"),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage("ENS 管理"),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("總計"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("轉移"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "將所有權轉移至另一個地址",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage("轉移成功"),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "轉移作業不可逆，請確認新擁有者地址正確。",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage("嘗試另一個名字"),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "ENS 註冊過程分為兩步",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage("無法註冊"),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("等待"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "等待期可防止搶先交易攻擊",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "等待期可防止搶先交易",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("等待中..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "請先驗證已解析的位址，然後再繼續。 ENS 名稱可由其所有者轉讓或更改。",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("年"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("年"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage("您的身分"),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage("解析響應資料錯誤！"),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Dio 錯誤"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage("請求語法錯誤"),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage("未授權，請登入"),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage("拒絕訪問"),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("請求錯誤"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage("請求超時"),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage("伺服器異常"),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage("服務尚未實作"),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("網關錯誤"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage("服務目前不可用"),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage("網關逾時"),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage("不支援HTTP版本"),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage("請求失敗，錯誤碼："),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage("系統繁忙，請稍後重試"),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage("請求頻率太快"),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage("解碼失敗"),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage("交易已經上鍊"),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage("證書配置錯誤！"),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage("狀態碼配置錯誤！"),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage("未知錯誤！"),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage("網路連線逾時，請檢查網路設定！"),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage("伺服器異常。請稍後再試！"),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage("請求已取消，請重新請求！"),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage("匯出金鑰庫"),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage("備份提示"),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "使用密碼管理工具來儲存。",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("已複製"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage("已取消複製"),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage("身份錢包"),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage("加密的私鑰檔案。"),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage("匯入方式"),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage("金鑰庫文件"),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage("請輸入金鑰庫資訊。"),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage("匯出私鑰"),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "獲得Keystore和密碼將使持有者完全控制錢包資產。",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "仔細記錄並存放在安全的地方。保留多個實體副本是最安全的儲存方法。",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "如果您的私鑰遺失，則無法找回。對其進行實體備份並安全存放。",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage("離線保存"),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "不要儲存到任何不安全的信箱、記事本、網盤或聊天軟體。",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage("請勿透過網路傳輸"),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "切勿透過網路工具傳輸，一旦被駭客取得，將造成無法挽回的損失。",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage("使用工具保存"),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "我了解任何獲得此文件和密碼的人都可以完全控制我的資金 - 損失是永久性的且無法挽回",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "輸入錢包密碼確認匯出",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage("輸入錢包密碼查看私鑰"),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("篩選"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Gas 提醒"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage("高於時提醒"),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage("低於時提醒"),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("儲存"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "閾值（Gwei）",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("基本費用"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("自訂"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("快速"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Gas 價格會隨網路需求波動。較低的 Gas = 較慢的確認速度，較高的 Gas = 較快的確認速度。",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage("最高費用"),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage("網路繁忙"),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage("網路空閒"),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage("網路正常"),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage("價格趨勢"),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage("優先費"),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "即時 Gas 價格",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage("Gas 設定"),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("慢速"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("標準"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage("Gas 追蹤"),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "帳號已匯入",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("新增"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage("新增帳戶"),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage("地址已複製"),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "連線前請確保您的裝置已解鎖且藍牙已啟用。",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage("檢查應用程式"),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "連接新設備",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Keystone 離線連接（QR）",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "連接 Ledger（藍牙）",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "連接 Trezor (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("已連接"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage("正在連接..."),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("斷開"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("返回"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "連接 Keystone",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "使用 Keystone 設備掃描此QR Code以簽署交易",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage("將相機對準 Keystone 裝置上顯示的QR Code"),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("掃描 Keystone 簽名"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "從 Keystone 裝置掃描QR Code以匯入帳戶",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "點擊掃描 Keystone 回應",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("加載更多"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "正在載入帳戶...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "如果出現提示，請在您的裝置上確認",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "沒有找到帳戶",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "目前沒有開啟任何應用程式",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage("裝置未連接"),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage("未連接"),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("移除"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage("移除裝置"),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage("已儲存的設備"),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage("支援的設備"),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("今天"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "無法連接到 Trezor。確保 USB 已連接。",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "連接 Trezor",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor 連接成功",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "正在連接到 Trezor...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "透過 USB 線連接您的 Trezor 裝置並解鎖",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage("查看帳戶"),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage("錢包帳戶"),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("昨天"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage("此幣種的錢包已存在。"),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage("無法讀取金鑰庫"),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage("金鑰庫"),
    "g_key_login": MessageLookupByLibrary.simpleMessage("登入"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("退出"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage("您確定要退出該應用程式嗎？"),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "可用積分",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "今日已簽到",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage("簽到"),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage("已完成"),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "簽到失敗",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "已在 N42 鏈確認簽到",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("複製"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage("每日簽到"),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "排行榜暫無資料",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("歷史記錄"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "分享你的推薦碼",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "推薦好友",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage("排行榜"),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage("暫無積分記錄"),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "暫無推薦記錄，分享推薦碼開始邀請。",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage("暫無可兌換獎勵"),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage("暫無可用任務"),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage("沒有可用的錢包"),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage("鏈下積分"),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage("推薦"),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage("獎勵"),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("任務"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("積分"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage("累計獲得"),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "服務暫時不可用",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("已使用"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Twitter"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("瀏覽器"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("Telegram"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Discord"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("Youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("市值"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("交易量"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("總供應量"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("流通中"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("關於"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("更多"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("連結"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("網站"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage("管理鏈"),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage("可用"),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "需要質押",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage("請輸入助記詞"),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("簽名"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage("請先輸入訊息"),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage("簽名失敗"),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "輸入要簽名的訊息",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("簽名結果"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage("訊息簽名"),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "該鏈暫不支持訊息簽名",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "僅簽名你完全信任的訊息。惡意訊息可能被用來冒你之名授權操作。",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("總計"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("名稱"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("返回"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("交易已提交"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage("錢包地址無效"),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("餘額"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "此操作是不可逆轉的。 NFT 將被發送至銷毀地址。",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("銷毀 NFT"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("系列"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("合約"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage("描述"),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "加載 NFT 失敗。點擊重試。",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("全部"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("影片"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("地板價"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("NFT畫廊"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage("隱藏垃圾"),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage("銘文#"),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage("未找到 NFT"),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage("沒有可用的瀏覽器連結"),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "不支援影片播放",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("Ordinals"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "尚不支援 Ordinals 轉移",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("數量"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage("按名稱或系列搜尋"),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("發送 NFT"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Solana NFT 轉帳即將推出",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage("代幣ID"),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("類型"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("其他"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage("密碼不匹配"),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "僅提供只讀行情資料，本版本暫不支持下單交易。",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage("從手機圖庫中選擇"),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("公鑰"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "付款請求",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage("移除網路"),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("重置"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("重試"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "此錢包不支援該付款請求的代幣或鏈",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "請謹慎",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "正在檢查合約安全性...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "偵測到高風險",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "未發現合約風險",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage("備註"),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage("備註（可選）"),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage("分享QR Code"),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage("分享連結"),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage("分享方法"),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage("預估餘額變化"),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage("交易可能會失敗"),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage("正在模擬交易..."),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage("交易模擬通過"),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage("此網路暫不支援模擬"),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("聊天"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("啟用"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "進行中的持倉",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("數量"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "取消質押數量",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("年化收益率"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage("平均年收益"),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "交易已構建，但本版本暫不支持該鏈的錢包內廣播。",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("佣金"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "預估每日獎勵",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "預估每年獎勵",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage("前往兌換"),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "流動質押",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("流動性"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "您的流動性代幣可以直接在 DEX 上進行交易。使用 Swap 將其兌換回原生資產。",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage("最低質押額"),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "沒有可取消質押的持倉",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage("無鎖定期"),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "還沒有質押持倉",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage("未找到驗證者"),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage("錢包地址不可用"),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage("質押總覽"),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage("我的持倉"),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("協定"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("獎勵"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "搜尋驗證者...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "選擇驗證者",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "選擇要取消質押的持倉",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "選擇驗證者",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage("排序方式"),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("質押"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("已質押"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage("開始質押"),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage("質押交易已提交"),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("質押"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage("交易準備成功"),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage("解除質押中"),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage("取消質押"),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage("更新中..."),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage("驗證者"),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage("您將收到"),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("完成"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Gas 價格"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("最高 Gas 費"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage("每單位 Gas 最高費用"),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("處理中"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("失敗"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("繼續"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage("錢包密碼"),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage("錢包密碼錯誤"),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage("請輸入錢包密碼"),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage("Gas 費率"),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage("最新區塊平均Gas費率"),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("轉出"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage("輸入大於 0 的整數。"),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage("取得數據失敗"),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage("檢查收款地址帳戶"),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("尋找"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("沒有帳戶"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("轉入"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("地址無效"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage("帳戶驗證成功"),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("已用 Gas"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage("新增"),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "已新增代幣",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "取消全選",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "沒有發現新的代幣",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage("忽略"),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "全選",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage("發現代幣"),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "此地址是代幣（jetton）錢包合約，不是 TON 錢包，轉入的代幣將無法取回。請輸入收款人的 TON 錢包地址。",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage("交易記錄"),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage("交易詳情"),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage("請查看歷史交易收據"),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("支出金額"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("收到金額"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage("開始日期"),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage("日期範圍"),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage("結束日期"),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage("方向"),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage("沒有交易符合您的篩選條件"),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage("尋找最新版本"),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("立即更新"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage("發現新版本"),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage("已經是最新版本了"),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage("查看助記詞"),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage("現在嘗試再次輸入助記詞。"),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("匯入帳戶"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("建立帳戶"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage("全部完成！"),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage("現在您可以充分享受您的錢包了。"),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("開始使用"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage("暫時跳過"),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "現在您可以跳過備份助記詞，如果需要，可以隨時在「設定」中再次執行此操作。",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage("直接建立"),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage("建立成功"),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "如果您想查看您的錢包詳細資訊或匯出金鑰庫，您可以前往側邊欄 > 管理錢包",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage("匯出我的金鑰庫"),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage("透過備份來保護您的錢包"),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "金鑰庫是安全憑證和關聯私鑰的儲存庫。",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage("步驟一：進入管理錢包。"),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage("步驟2：選擇錢包位址。"),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage("步驟 3：按匯出金鑰庫。"),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage("前往管理錢包"),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage("回首頁"),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage("添加錢包"),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage("使用助記詞建立錢包。"),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage("輸入錢包名稱"),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage("您還沒有備份您的錢包助記詞！"),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("立即備份"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage("設定錢包密碼"),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage("備份錢包"),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage("請記錄以下助記詞"),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("開始"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "連接網路的裝置可能會洩漏您的資訊。我們建議您記下助記詞並安全存放。",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "警告：請勿向任何人透露您的助記詞。 N42Wallet 絕不會要求您提供此資訊。請極度謹慎並安全地離線儲存。如果您的助記詞被暴露，您可能會失去所有資產並且無法恢復。",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "警告：助記詞是恢復您錢包資產的唯一方法。",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage("下一步"),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage("點擊看助記詞"),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage("請確保周圍沒有其他人或攝影機"),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage("確認助記詞"),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage("錢包資訊"),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage("錢包名稱"),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage("請先備份您的錢包助記詞！"),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage("檢查助記詞"),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage("現在輸入您的助記詞。"),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("設定助記詞"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "請確保記錄您的助記詞並安全儲存。您將需要它來匯入或恢復您的加密貨幣錢包。",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage("編輯錢包"),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("時間"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("結果"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage("交易哈希"),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("新增"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("路徑"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("區塊"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("金額"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Nonce"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("加速"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("備註"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage("當前代幣尚未新增。"),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage("輸入助記詞，單字之間用空格分隔"),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage("匯入錢包"),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage("當前代幣餘額不足。"),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("簽名錯誤"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage("管理錢包"),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "將以相同 nonce、約高 20% 的 Gas 廣播一筆替換交易；僅在原交易仍處於 pending 時生效。",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "替換交易已提交",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage("加速"),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "輸入以太坊地址（0x...）",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "觀察錢包無法發送或簽署交易",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage("觀察錢包"),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "無需私鑰即可追蹤任何 EVM 位址",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("已保留"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("基礎儲備"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("增量儲備"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage("擁有物件數"),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage("如何計算總預留金額"),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "總儲備 = 基礎儲備 +（擁有物件數 × 增量儲備）",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage("直播已結束"),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("關注"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage("關注功能開發中"),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("觸控 ID 與面容 ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("手勢密碼"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage("設置手勢密碼"),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage("繪製您的手勢圖案"),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage("再次繪製手勢圖案確認"),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage("繪製當前手勢密碼"),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage("重置手勢密碼"),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage("輸入錯誤次數過多，請重新設置"),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage("新增錢包密碼？"),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage("轉帳驗證"),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "開啟後，每次發起轉帳時需透過面容 ID 或指紋進行身份驗證。",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage("未設置手勢密碼"),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "開啟後，每次發起轉帳時需透過手勢密碼進行身份驗證。",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("成功"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("失敗"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage("生物特徵識別未啟用"),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage("新增生物辨識驗證？"),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("30 天漲跌"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("7 天漲跌"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("歷史最高"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("歷史最低"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage("市場深度"),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage("尚無自選"),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("24 小時最高"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage("流動性評分"),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("24 小時最低"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("新聞"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage("暫無圖表數據"),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage("沒有結果"),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("排名"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("搜尋"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage("搜尋幣種..."),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("流行趨勢"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage("自選"),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage("不再等待"),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "現在可以再次發送，先前的交易仍會持續查詢。",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage("繼續等待"),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "此地址先前的一筆轉帳尚未確認，目前無法判斷結果，因此新的轉帳被暫停。若您選擇不再等待，該筆交易仍會以「待處理」保留在紀錄中並持續查詢。警告：它仍可能在鏈上完成，再次發送可能導致重複付款。請先在區塊瀏覽器確認先前的交易。",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "先前交易狀態未知",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "驗證者閒置分數偏高。請檢查您的節點狀態以避免受罰。",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("解鎖N？"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage("雲端驗證活動"),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage("驗證設定"),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage("背景驗證音樂"),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("預設"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("靜音"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "啟用後台驗證後，音樂將在背景播放。如果音樂停止，驗證也會停止。",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("你的等級"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage("設定需要少量 Gas 費。"),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "您已成功加入N42Wallet上的群組節點。分享連結邀請好友，啟動節點並開始驗證！",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage("分享給朋友"),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("繼續"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "我剛剛在 @N42Wallet 上設置了一個節點，並開始在行動裝置上進行驗證！來加入我吧。去中心化的未來在行動端！",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("礦物"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("節點"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("網路"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "在測試網和主網之間切換以進行雲端挖礦。",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage("768 秒後即可贖回。"),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage("在此之前的請求將不會被處理。"),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("首頁"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage("今天的獎勵"),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "請將以下數據視為重要的關鍵。我們建議立即將其複製並備份到受信任的位置。",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("複製數據"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("未啟用"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage("匯入成功"),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage("加密資料不能為空！"),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage("密碼不能為空！"),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage("解密失敗。請檢查密碼是否正確！"),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage("不支援的加密資料格式！"),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage("昨天的獎勵"),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage("加密數據"),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage("匯入檔案"),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage("請輸入加密資料。"),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage("匯入中..."),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("確認"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage("贖回需要一些時間，請稍候！"),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "獎勵每天累積，只有達到 ~0.5 N 時才會發送到您的 N 錢包。",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage("總獎勵"),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("開採價值"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage("任務詳情"),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("摘要"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("活動"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage("開採總價值"),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("驗證開始日"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage("收益次數"),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage("已驗證價值"),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage("選擇計劃"),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage("解鎖期限：可隨時解鎖"),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage("每年最高獎勵"),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage("獎勵發放"),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage("每日限額"),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("速度"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage("驗證計劃"),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage("選擇付款方式"),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage("付款方式"),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("使用 N 支付"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage("錢包餘額"),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage("您沒有足夠的 N 來進行此交易"),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage("您確定要跳過嗎？"),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "在您選擇其中一項計劃之前，您將不會收到任何驗證獎勵。",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("已停用"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("獎勵"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("看更多"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage("驗證狀態"),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("解鎖"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("跳過"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("過去 7 天"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage("累積獎勵"),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage("鎖定N開始驗證獎勵。"),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage("收到的獎勵"),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("進階"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("入門"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("專業版"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("全節點"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("分鐘/天"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("進階節點"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("入門節點"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("專業節點"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage("500 個區塊/天~70 分鐘"),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("解鎖日期"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage("100 個區塊/天~15 分鐘"),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage("每次檢查 128 秒"),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "測試鏈正在升級，暫時無法驗證區塊。",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "連續四天未能完成任務將導致沒有收入並有被處罰的風險。",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage("風險評分"),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("贖回"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage("請先儲存驗證者的公私鑰對。"),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("匯出"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage("今天的驗證時間"),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage("轉帳餘額不足。"),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage("驗證者列表"),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage("匯入驗證者"),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage("驗證者已存在"),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("低風險"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage("中等風險"),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage("7 天獎勵"),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("高風險"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "合約正在加載，目前無法驗證。請稍等！",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage("安全提示"),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage("背景驗證"),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage("請妥善保管您的私鑰或助記詞。"),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "您的私鑰或助記詞是存取您錢包資產的唯一憑證。",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "請將其保存在安全的地方（紙張、密碼管理器等）。",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "請勿截取螢幕截圖、上傳至網路或與任何人分享。",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "一旦遺失或洩露，您的錢包資產將無法恢復。",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage("確認並保存"),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage("設定密碼並加密"),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage("請輸入加密密碼"),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage("請重新輸入您的密碼以確保其正確"),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage("全節點詳情"),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("節點 ID"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS 已連接"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage("WS 已斷開"),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage("WS 重新連接中"),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("到期日"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage("解鎖期限："),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "隨時可解鎖",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage("暫無新聞"),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage("返回（安全）"),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage("仍要繼續"),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "該網站已被確定為潛在惡意網站。它可能試圖竊取您的加密資產或私鑰。",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage("安全警告"),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "可疑網址：",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage("記錄持倉"),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage("平均成本"),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage("買入價（美元）"),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("成本基礎"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("數量"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("儲存"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage("未實現損益"),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("24小時變化"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage("全部持倉"),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage("資產配置"),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage("漲幅最大"),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage("跌幅最大"),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage("24 小時漲跌榜"),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage("未找到資產"),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("其他"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("總計"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("投資組合"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("總價值"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage("新增結果"),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("買入"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage("取消並退款"),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("僅停盤"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage("已停盤，等待開獎"),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage("確認開獎"),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage("開啟預測"),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("建立中…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("截止"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage("金額必須大於 0"),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "餘額不足",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "持倉不足",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage("無效的結果"),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "市場已結算，無法操作",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "市場已停盤，無法交易",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "市場不存在",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "市場未開獎，無法贖回",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "僅建立此預測的主播可執行此操作",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage("至少兩個有效結果"),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage("請填寫預測問題"),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage("滑點超限，請重試"),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("否"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("結果選項"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "選擇獲勝結果開獎（資金按結果結算）",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("處理中…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("發布預測"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage("預測問題，例如：本局誰贏？"),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("已開獎"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage("不限（手動停盤）"),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("是"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("已下載"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage("邀請碼"),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("受邀"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage("挖礦節點"),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("獎勵（N）"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "使用 Touch ID / Face ID 解鎖以繼續。",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "返回 App 時需要生物辨識解鎖",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "切至背景自動上鎖",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage("錢包已上鎖"),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage("解鎖"),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "瀏覽器與 DApp 安全",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "查看並撤銷網站存取權限",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "已連線 DApp",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "請先啟用 Touch ID 與 Face ID 以解鎖這些選項",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage("防護狀態"),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "攔截瀏覽器與 DApp 中的已知釣魚網站",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage("釣魚網站攔截"),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage("已關閉"),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("已開啟"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "經典挖礦（V1）",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage("挖礦（V2）"),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "手機驗證（V3）",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage("挖礦介面"),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("分享"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("推薦"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage("推薦朋友並獲得 N 代幣！"),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage("您最多可獲得 "),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N，當您推薦的好友開始驗證時！",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("推薦方式"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("連結"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("推薦碼"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage("取得幣價錯誤。"),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage("繼續操作即表示您同意以下內容"),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage("條款與條件。"),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("完成"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage("您的兌換將很快發放，請耐心等待。"),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "運行節點的成本：群組驗證 1-49 N 基本節點：50 N 高階節點：100 N 專業節點：500 N。",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("到期"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("未付"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage("付款確認中"),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("待分發"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage("兌換摘要"),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("新餘額"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("你支付"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("日期"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "兌換可在相應鏈的區塊瀏覽器（Etherscan、BscScan、TRONSCAN 及我們自己的瀏覽器）中查看。",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("兌換為 N"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("兌換"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("你收到"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("預覽兌換"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("再試一次"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage("強調色"),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage("重設為預設值"),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("外觀"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("風格"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage("自訂"),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "任何人都可以建立代幣，包括冒充現有代幣的假代幣。匯入前請務必自行做好研究。",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("代幣"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("搜尋代幣"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage("鏈名稱"),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage("鏈代號"),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("鏈 ID"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("小數位數"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage("新增自訂鏈"),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0～18 的整數"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("添加代幣"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage("格式錯誤！"),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("匯入代幣"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("所有網路"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage("自訂代幣"),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage("代幣地址"),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("代幣符號"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage("代幣小數位數"),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("匯入"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "此 Chain ID 已被其他網路占用。",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("注意"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("高風險"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("安全"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage("未確認"),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "鏈上尚未確認，結果未知。系統仍在持續查詢，交易仍可能完成。再次發送前請先在區塊瀏覽器中查看。",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "此鏈暫不支援 Aave V3",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage("帳戶安全"),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage("啟用時間"),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "惡意網路可能顯示虛假餘額並記錄你的活動。請只新增你信任的網路。",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage("地址或 ENS 名稱"),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "未發現對這些合約的授權。",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "無法在此網路上檢查授權。",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("撤銷授權"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "檢查你的代幣對常見 DEX、聚合器與 NFT 市場合約的授權。",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage("代幣授權"),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage("無限額"),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage("授權失敗"),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "這些設定只影響本錢包的顯示。隱藏不會撤銷授權，也不會改變餘額。隔離還會禁止從錢包列表開啟此資產。DApp 互動不受限制。",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "資產顯示設定",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "僅為本機顯示選擇，鏈上餘額和授權不變。",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "已隱藏和待審查的資產",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage("從列表隱藏"),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage("標記待審查"),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "你已將其標記為待審查。長按可查看或恢復。",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage("從列表隔離"),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("恢復"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "恢復正常顯示",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "無法恢復資產顯示。",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "無法儲存資產顯示設定。",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage("已隱藏"),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "已隔離",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "此錢包未儲存助記詞。",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage("建立操作失敗"),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "批次轉移 NFT",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("借款"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("借款年利率"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage("借款已提交"),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "請輸入 Calldata",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage("鏈設定無效"),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "缺少主鏈設定",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "清除瀏覽器快取的網站資料？網站可能需要重新登入。",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "清除最近的搜尋紀錄？",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "關閉所有分頁？",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage("複製範本"),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "必填 — EVM 地址(0x + 40 位十六進位)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "必填 — 十進位數字(如 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("欄位"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("範例"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage("選填 — 標籤或備註"),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage("空白行將被忽略"),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "以 # 開頭的行為註解,將被忽略",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "重複地址將被標記",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "標題列(address,amount,memo)可選,會自動識別",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("規則"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("資料"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "刪除此書籤？",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "刪除這筆交易記錄？",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "從此裝置刪除該驗證者金鑰？請確認已備份。",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage("請輸入金額"),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "授權 Falcon 錢包操作",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "備份密碼（至少 12 字元）",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "待恢復的加密備份",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "加密備份已驗證",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("確認離線簽名"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "確認 Falcon 交易",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage("複製結果"),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "建立 Falcon 帳戶",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "匯出加密備份",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Falcon 原生程式庫無法使用",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "該網路尚未啟用 Falcon-512 交易，可先使用離線簽名。",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "僅使用明確支援 Falcon-512 交易的網路。轉入資產前請核對 RPC 並驗證備份。Falcon 金鑰須獨立加密備份，不能透過原 EVM 助記詞恢復。發送結果不明時，請先查詢狀態，勿重複支付。",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "操作失敗，請檢查輸入、備份密碼及裝置認證。如已嘗試發送，請先查詢上一筆結果，勿重複支付。",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage("帳戶已切換"),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "查詢上一筆發送狀態",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "請先查詢上一筆發送結果，再進行新的支付。",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "恢復 Falcon 帳戶",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage("預覽並發送"),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "預覽並離線簽名",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage("簽名並發送"),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "驗證已儲存的備份",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "請在裝置設定中開啟藍牙以連接硬體錢包。",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage("藍牙已關閉"),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "請授予藍牙權限以搜尋硬體錢包。",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "需要藍牙權限",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage("Ledger 裝置"),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage("未找到裝置"),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage("重新掃描"),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage("搜尋完成"),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage("正在搜尋裝置…"),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage("停止掃描"),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "無法啟動購買",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "是否使用您的 N42 身分核准登入？",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "已核准，請返回另一台裝置。",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("綁定"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "是否將此錢包綁定到您的 N42 身分？",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage("綁定錢包"),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "綁定錢包",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "錢包已綁定，請返回另一台裝置。",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage("無法載入此請求。"),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage("登入請求"),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("請求"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage("伺服器"),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "簽名失敗，請重試。",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("登入"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "此請求類型與掃描的條碼不一致。",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "請先解鎖錢包，然後重新開啟此請求。",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "此請求指向不受信任的伺服器，已被攔截。",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "目前錢包已切換，請重新開啟此請求。",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage("金額無效"),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage("幣種設定無效"),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage("無效的交易雜湊"),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage("無效的交易回執"),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("借貸"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("限價"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage("美顏與濾鏡"),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage("恢復原圖"),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("美白"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "點擊「重新整理」載入直播間",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage("查看直播間"),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "金幣不足，請先儲值",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage("連線中…"),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage("暫無直播間"),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("結束直播"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "結束本場直播？觀眾將中斷連線。",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("進入"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("濾鏡"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("清冷"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage("黑白"),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage("自然"),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage("原圖"),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("鮮明"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("暖陽"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("禮物"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("乾杯"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("皇冠"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("鑽石"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("火箭"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("玫瑰"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage("按住查看原圖"),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("按讚"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("直播列表"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("靜音"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage("暫停畫面"),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "需要相機與麥克風權限才能開播",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage("恢復畫面"),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage("已複製房間號"),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("紅潤"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage("說點什麼…"),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage("送禮物"),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("磨皮"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage("開始直播"),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage("開播中…"),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage("切換鏡頭"),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("儲值"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage("關閉補光燈"),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage("開啟補光燈"),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "請切換到支援補光燈的後置鏡頭",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage("開啟麥克風"),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "影像暫不可用，其他直播功能可繼續使用",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage("等待畫面…"),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("做多"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("市價"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("方法"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage("最低餘額"),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "不支援轉移此 NFT",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage("暫無可用市場"),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage("暫無熱門資料"),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "未找到該鏈的錢包帳戶",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("手機號碼"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("選擇檔案"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage("待開獎"),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage("領取退款"),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("已截止"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage("贖回獎金"),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("開獎"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "交易回執查詢失敗",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "它將不再顯示在此錢包中，鏈上資產不受影響。",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "移除這筆最近的搜尋紀錄？",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "無法驗證 RPC 創世區塊，未新增網路。",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "未設定 RPC 位址",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage("搜尋幣種"),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage("搜尋失敗"),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("賣出"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage("傳送失敗，請重試"),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("做空"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "錢包簽名設定已變更",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "簽名金鑰與發送地址不符",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "此地址與最近的收款地址相似,但並不相同。",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "來源:本機轉帳紀錄,剛剛檢查。這只是相似提醒,並不代表存在詐騙。",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "請核對完整收款地址",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("存入"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("存款年化收益率"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage("存入已提交"),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("代幣"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage("新增成功"),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage("已存在"),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "代幣合約地址無效",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "請輸入代幣合約地址",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("關閉"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "已儲存的設定將被清除，重新開啟時需要重新設定。",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "關閉此驗證？",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage("未找到該交易"),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("未知"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "更新帳戶電子郵件",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("在線率"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "網站提供的代幣資訊與合約不一致，以上數值為從合約讀取的實際值。",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("WS 狀態"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage("Aave V3 借貸"),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage("帳戶電子郵件"),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "新增此資產需要支付網路費用。點選「新增」以繼續。",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "詢問餘額、投資組合或 Gas 費用",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("返回驗證碼"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage("返回電子郵件"),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage("建立並儲存備份"),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage("備份檔案中沒有錢包"),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "您的備份使用 AES-256 + PBKDF2 加密，只有正確的密碼才能還原。",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "請輸入備份密碼",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage("匯出雲端備份"),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "無法建立備份，請重試。",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("備份檔案"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage("無法存取所選檔案"),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage("匯入雲端備份"),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "無法還原備份，請檢查密碼和備份檔案後重試。",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage("匯入錢包"),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "不是有效的 N42Wallet 備份檔案",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage("尚未選擇檔案"),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "沒有選取可備份的有效錢包",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage("備份密碼"),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "設定安全的備份密碼（至少 8 個字元）",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "密碼至少需要 8 個字元",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "再次輸入備份密碼",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "從 iCloud Drive 或 Google Drive 中的加密備份還原錢包。",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "無法從此備份還原任何錢包",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "輸入建立備份時使用的密碼",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "請先選擇備份檔案",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "請至少選擇一個要備份的錢包",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "選擇要備份的錢包",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "N42Wallet 備份",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "此備份包含您的私鑰／助記詞、錢包密碼與錢包設定。請妥善保管備份檔案和密碼，切勿與任何人分享。",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "透過 N42 協議購買 N",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage("呼叫資料（十六進位）"),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "掃描 QR 碼需要相機權限。",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage("取消訂單"),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage("變更電子郵件"),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage("正在檢查授權…"),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage("剪貼簿是空的"),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "幣種載入失敗，請重試。",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage("確認密碼"),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage("確認更新"),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage("合約資訊"),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage("建立錢包"),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "沒有資料列（僅偵測到標題列）。",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage("移除註解後沒有資料。"),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage("自訂標籤…"),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage("目的地標籤"),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "透過 Uniswap / 1inch / Jupiter 兌換代幣",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "驗證碼已通過驗證",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage("已送出驗證碼請求"),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "無法載入 ENS 續期價格，請重試。",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "ENS 續期失敗，請重試。",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage("開倉價"),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("有效期限："),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("恐懼與貪婪"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "無法開啟檔案選擇器，請重試。",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "無法讀取所選檔案，請重試。",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("可用"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage("下一區塊 Gas 預測"),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage("請輸入有效的電子郵件地址"),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("問題："),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "已成功配對 Keystone",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage("限價單"),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("限價"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage("清算價"),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage("使用率"),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("備註"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("交易記憶池"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("訊息"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage("助記詞錢包"),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "使用社群帳戶登入以建立安全的 MPC 錢包。您的私鑰會拆分為加密分片，無需保管助記詞。",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage("無需助記詞"),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "採用 MPC-TSS 技術。您的私鑰會拆分為 3 份加密分片，分別存放於您的裝置、我們的伺服器及復原備份。",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage("新的電子郵件地址"),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "此裝置沒有儲存電子郵件地址",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage("尚無幣種"),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("沒有 DApp"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage("沒有限價單"),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage("沒有未完成訂單"),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage("沒有未平倉部位"),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage("尚無錢包"),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("選填"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage("取消失敗"),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage("已取消訂單"),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage("建立訂單失敗"),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage("已建立限價單"),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("已執行"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage("下限價單"),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("已觸發"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage("無法載入限價單"),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage("兩次密碼不一致"),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage("貼上連線連結"),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage("待處理（交易記憶池）"),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage("熱門代幣"),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("數量"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage("私鑰錢包"),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("唯讀"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("房間 ID"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage("儲存失敗，請重試。"),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("傳送驗證碼"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage("正在傳送請求…"),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage("選擇兌換方式"),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("標籤"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage("已複製範本"),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "代幣合約（0x…）",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage("正在查詢代幣資訊…"),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "清單中找不到代幣，請手動填寫符號與小數位數",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "無法刪除交易，請重試。",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "無法儲存交易，請重試。",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage("未知狀態"),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("更新"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage("更新電子郵件"),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage("驗證問題"),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage("驗證碼"),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("驗證驗證碼"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage("查看行情資料"),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("24 小時成交量"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("錢包 AI"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "建立或匯入錢包以開始使用",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage("錢包載入失敗"),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage("正在載入錢包…"),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("稍後"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage("餘額未能更新"),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage("總價值"),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("價格"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage("HD 錢包 · 助記詞"),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage("單鏈 · 已匯入"),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage("置頂幣種"),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage("使用快取行情"),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "剛剛更新",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage("部分行情"),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "行情暫不可用",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage("收款地址"),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage("付款地址"),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage("升序"),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage("降序"),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("未排序"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage("取消置頂"),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage("連線中斷，請重新連接。"),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage("DApp已斷開連接"),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage("全部斷開"),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "與所有 DApp 斷開連線？",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "與該 DApp 斷開連線？",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage("沒有活動連接"),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "掃描QR Code連接DApp",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage("連線請求逾時"),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage("工作階段已過期"),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("連接的 DApp"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage("轉帳到交易所時通常必填"),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("（可選）"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage("綁定"),
    "importantNotice": MessageLookupByLibrary.simpleMessage("重要通知"),
    "login_email": MessageLookupByLibrary.simpleMessage("電子郵件"),
    "login_password": MessageLookupByLibrary.simpleMessage("密碼"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage("正在驗證區塊"),
    "miningV3All": MessageLookupByLibrary.simpleMessage("全部"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage("需要關注"),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage("自動（建議）"),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage("近期平均驗證"),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage("已在背景暫停"),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage("區塊雜湊"),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage("已認證區塊"),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage("已認證"),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("選擇節點"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage("正在連線"),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage("連線已中斷"),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage("已複製區塊雜湊"),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage("複製區塊雜湊"),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage("本次運行時長"),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "開始挖礦後，即可查看已驗證區塊和認證狀態。",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage("從第一個區塊開始"),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage("最近回報的問題"),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage("驗證失敗"),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage("此分類暫無區塊。"),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "iOS 會在背景暫停驗證，返回前景後自動繼續。時長僅計算實際運行時間。",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage("驗證耗時"),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage("顯示更多區塊"),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("驗證節點"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage("連線至節點後即可開始驗證區塊。"),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage("暫停挖礦"),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "請先暫停挖礦，再變更節點。",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage("挖礦已暫停"),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage("等待認證"),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("準備就緒"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage("收據根"),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage("近期區塊"),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage("本次運行中近期觀測到的區塊"),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage("正在啟用裝置"),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage("系統會自動嘗試重新連線。"),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage("正在重新連線"),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage("挖礦收益"),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "目前沒有已確認的收益資料。",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "此節點提供區塊驗證和認證資料，但未提供收益金額。已驗證區塊數不代表實際收益。",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "暫無收益資料",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("儲存節點"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage("無法儲存節點，請再試一次。"),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage("挖礦設定"),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("設定挖礦"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage("認證簽署數"),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("開始挖礦"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "請選擇其他節點後再試。",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage("驗證成功率"),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("記錄時間"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("挖礦"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage("交易數量"),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage("未取得認證"),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage("已驗證區塊"),
    "next": MessageLookupByLibrary.simpleMessage("下一步"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage("編輯個人資料"),
    "photograph": MessageLookupByLibrary.simpleMessage("照片"),
    "please_input_address": MessageLookupByLibrary.simpleMessage("請輸入地址"),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "此裝置會限制後台應用，當應用在後台或關閉時，您可能會錯過聊天訊息與轉帳提醒。\n\n請點「前往設定」允許後台執行，並為本應用開啟「自動啟動」。",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "後台訊息可能被限制",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage("不再提醒"),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage("稍後再說"),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage("去設定"),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "您尚未開啟推送通知權限，將無法及時收到聊天訊息和轉帳提醒。\n\n建議前往系統設定為本應用開啟通知權限。",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "推送通知未開啟",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage("重新輸入密碼"),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "選擇密碼（8~18個字元）",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage("確認密碼"),
    "s_key_10": MessageLookupByLibrary.simpleMessage("關於應用程式"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("安全"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("交易"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("語言"),
    "search": MessageLookupByLibrary.simpleMessage("搜尋"),
    "verification": MessageLookupByLibrary.simpleMessage("驗證"),
    "w_item_1": MessageLookupByLibrary.simpleMessage("如果我遺失了助記詞，我的資金將永遠遺失。"),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "如果我向任何人透露或分享我的助記詞，我的資金可能會被偷走。",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage("我有責任確保我的助記詞的安全。"),
    "w_key_12": MessageLookupByLibrary.simpleMessage("助記詞不正確。"),
    "w_key_8": MessageLookupByLibrary.simpleMessage("輸入您要匯入的錢包的助記詞。"),
  };
}
