// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a vi locale. All the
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
  String get localeName => 'vi';

  static String m0(deviceName, os) =>
      "Tài khoản của bạn vừa được đăng nhập trên ${deviceName} (${os}). Nếu không phải bạn, chúng tôi khuyên bạn nên đổi mật khẩu.";

  static String m1(price) => "Giá hiện tại: \$${price}";

  static String m2(symbol) => "Thông báo giá · ${symbol}";

  static String m3(s) => "Gửi lại trong ${s}s";

  static String m4(message) => "Mua thất bại: ${message}";

  static String m5(productId) => "Mua thành công: ${productId}";

  static String m6(productId) => "Đã khôi phục: ${productId}";

  static String m7(value) => "Số lượng lớn hơn ${value}.";

  static String m8(value) => "Ví đã tồn tại, tên ví là \"${value}\"";

  static String m9(value) => "Nhập số lượng lớn hơn ${value}.";

  static String m10(value) => "Địa chỉ trùng lặp ở hàng ${value}";

  static String m11(value) =>
      "Số dư không đủ: tổng số tiền sẽ vượt quá ${value} khả dụng";

  static String m12(value) => "Địa chỉ không hợp lệ ở hàng ${value}";

  static String m13(value) => "Số tiền không hợp lệ ở hàng ${value}";

  static String m14(value) => "Tối đa ${value} người nhận";

  static String m15(token) => "Phê duyệt ${token} để tiếp tục";

  static String m16(impact) =>
      "Tác động giá cao (${impact})! Tiến hành thận trọng.";

  static String m17(secs) => "Báo giá sẽ hết hạn sau ${secs}s";

  static String m18(value) => "Kiếm tới ${value}% APY";

  static String m19(value) => "Tự động làm mới mỗi ${value} giây";

  static String m20(address) => "Đã thêm tài khoản ${address}";

  static String m21(address, network) =>
      "Bạn có muốn theo dõi tài khoản ví cứng này không?\n\nĐịa chỉ: ${address}\nMạng: ${network}";

  static String m22(app) => "Ứng dụng hiện tại: ${app}";

  static String m23(days) => "${days} ngày trước";

  static String m24(value) => "Nhập tài khoản thất bại: ${value}";

  static String m25(date) => "Kết nối lần cuối: ${date}";

  static String m26(app) =>
      "Đảm bảo ứng dụng ${app} đang mở trên Ledger của bạn";

  static String m27(name) =>
      "Bạn có chắc chắn muốn xóa \"${name}\" khỏi các thiết bị đã lưu không?";

  static String m28(value) => "Nhận ${value} điểm";

  static String m29(amount, symbol, network) =>
      "Yêu cầu ${amount} ${symbol} trên mạng ${network}";

  static String m30(value) =>
      "Xóa mạng tùy chỉnh ${value}? Số dư trên mạng này sẽ không còn hiển thị. Tài sản của bạn trên chuỗi không bị ảnh hưởng.";

  static String m31(max) =>
      "Ghi chú quá dài. Tối đa ${max} byte (một chữ Hán chiếm 3 byte).";

  static String m32(value) => "Ước tính. khí: ~${value} đơn vị";

  static String m33(reason) => "Lý do: ${reason}";

  static String m34(value) => "${value}d hủy liên kết";

  static String m35(value) => "${value} số ngày còn lại";

  static String m36(value) =>
      "Việc hủy đặt cược mất ${value} ngày. Token của bạn sẽ bị khóa trong thời gian này.";

  static String m37(value) => "Bạn không có đủ \"${value}\"";

  static String m38(value) => "Không thể lấy tài khoản \"${value}\"";

  static String m39(value) => "Tối thiểu ${value} XRP cho lần chuyển đầu tiên";

  static String m40(count) => "Thêm (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: 'Đã phát hiện 1 mã thông báo mới', other: 'Đã phát hiện mã thông báo mới ${count}')} — nhấn để xem lại";

  static String m42(symbol, amount) =>
      "Để gửi ${symbol}, ví này cần có ít nhất ${amount} TON để trả phí mạng. Số TON còn lại sẽ được hoàn trả.";

  static String m43(value) => "Chưa thêm chuỗi ${value}.";

  static String m44(value) =>
      "${value} có giao dịch chưa hoàn tất, vui lòng thử lại sau.";

  static String m45(value) => "Không tìm thấy địa chỉ cho ${value}.";

  static String m46(value) => "Số dư ${value} không đủ.";

  static String m47(value, value1) =>
      "Mỗi tài khoản XRP phải dự trữ ${value} XRP (${value1} drops) làm mức cơ bản, không thể chi tiêu.";

  static String m48(value, value1) =>
      "Với mỗi đối tượng tài khoản sở hữu, ${value} XRP (${value1} drops) được thêm vào dự trữ.";

  static String m49(value, value1) =>
      "Tài khoản này sở hữu ${value} đối tượng, có nghĩa là thêm ${value1} XRP được dự trữ.";

  static String m50(message) => "Không vào được phòng\n${message}";

  static String m51(value) => "Mẫu không đúng, còn ${value} lần thử";

  static String m52(value) => "Mẫu không đúng, còn ${value} lần thử";

  static String m53(value) =>
      "Bạn đã thiết lập thành công ${value} và sẽ bắt đầu xác minh với N42Wallet!";

  static String m54(value) =>
      "Tham gia nhóm ${value} của tôi trên @N42Wallet để trở thành thợ đào sớm của chuỗi Layer 1 và nhận tiền mã hóa trên điện thoại!";

  static String m55(value, value1) =>
      "Bạn có chắc muốn khóa ${value} N cho đến ${value1} để chạy node không?";

  static String m56(value) => "Nhập thất bại:${value}";

  static String m57(value) =>
      "Cần có số dư staking tối thiểu ${value} để nhận phần thưởng.";

  static String m58(value, value1) => "${value} N mỗi ${value1} khối đã đào";

  static String m59(value) => "Phải có ${value} ký tự";

  static String m60(symbol) => "Số tiền (${symbol})";

  static String m61(amount, symbol) => "Số dư: ${amount} ${symbol}";

  static String m62(label) =>
      "Tuyên bố “${label}” thắng và thanh toán? Không thể hoàn tác.";

  static String m63(n) => "${n} phút";

  static String m64(n) => "Kết quả ${n}";

  static String m65(label, pct) => "${label} thắng (${pct}%)";

  static String m66(shares, avg, after) =>
      "Ước tính ${shares} phần · TB ${avg}% · sau ${after}%";

  static String m67(reason) => "Đổi thưởng thất bại: ${reason}";

  static String m68(label) => "Kết quả: ${label}";

  static String m69(n) => "Bán ${n}";

  static String m70(value) => "${value} Số dư không đủ.";

  static String m71(value) => "${value} đang đến...";

  static String m72(value) =>
      "${value} hoán đổi trong ứng dụng sẽ được phân phối đến ví của bạn trong thời gian ngắn và không thể bán qua quy trình này. Có thể sử dụng để vận hành node.";

  static String m73(value) => "Tối đa ${value} ký tự";

  static String m74(value) => "Ứng dụng đã hỗ trợ chuỗi ${value}!";

  static String m75(value) =>
      "Ứng dụng đã hỗ trợ chuỗi ${value}, bạn có muốn thêm không?";

  static String m76(value) => "Kết nối thử nghiệm địa chỉ ${value} thất bại!";

  static String m77(value) =>
      "RPC báo cáo ID Chuỗi ${value}, không khớp với giá trị bạn nhập.";

  static String m78(address, asset) =>
      "Địa chỉ người nhận ${address} chưa đăng ký (opt-in) tài sản ${asset} nên không thể nhận.";

  static String m79(spender, token) =>
      "Thu hồi quyền sử dụng ${token} của ${spender}? Một giao dịch sẽ được gửi và bạn sẽ phải trả phí gas.";

  static String m80(action) => "Phê duyệt ${action}";

  static String m81(name) => "${name} · Cài đặt hiển thị tài sản";

  static String m82(index) =>
      "Thao tác #${index}: địa chỉ hoặc số tiền không hợp lệ";

  static String m83(amount, count) =>
      "Có ${amount} BTC ở ${count} địa chỉ khác của ví này, chẳng hạn như địa chỉ nhận tiền thừa do ứng dụng khác tạo. Ứng dụng này chỉ quản lý địa chỉ đầu tiên.";

  static String m84(action) => "Xác nhận ${action}";

  static String m85(key) => "Khóa công khai: ${key}";

  static String m86(count) => "Đã tìm thấy ${count} thiết bị";

  static String m87(name) => "Bộ lọc ${name}";

  static String m88(name, gift) => "${name} đã tặng ${gift}";

  static String m89(reason) => "Tải thất bại: ${reason}";

  static String m90(name) => "${name} đã vào";

  static String m91(count) => "${count} người xem";

  static String m92(value) => "Thiếu chuỗi gốc cho ${value}";

  static String m93(time) => "Đóng sau ${time}";

  static String m94(shares) => "Đang giữ ${shares}";

  static String m95(amount, symbol) => "Khối lượng ${amount} ${symbol}";

  static String m96(name) => "Xóa ${name}?";

  static String m97(host) =>
      "Tên máy chủ RPC quốc tế hóa: ${host}\\nTên này có thể giống một dịch vụ khác. Hãy tự xác minh tên máy chủ ASCII.";

  static String m98(amount, symbol, protocol) =>
      "Stake ${amount} ${symbol} qua ${protocol}? Thao tác này sẽ gửi một giao dịch on-chain từ ví của bạn.";

  static String m99(name, decimals) => "${name} · ${decimals} chữ số thập phân";

  static String m100(asset, contract, address) =>
      "Tài sản ${asset} (${contract}) chưa được thêm vào tài khoản ${address}.";

  static String m101(imported, skipped) =>
      "Ví đã nhập: ${imported}. Bỏ qua: ${skipped}.";

  static String m102(value) => "Số dư: ${value}";

  static String m103(value) => "Phí cơ bản: ${value} Gwei";

  static String m104(value) => "Bộ nhớ tạm tự xóa sau ${value}s";

  static String m105(value) => "Dòng ${value}: thiếu trường";

  static String m106(value) => "${value} ngày";

  static String m107(value) => "Đã kết nối với ${value}";

  static String m108(value) => "Phí mạng: ${value}";

  static String m109(value) => "${value} giờ";

  static String m110(value) => "Nhập người nhận hợp lệ (${value})";

  static String m111(quote, base) => "Giá giới hạn (${quote} mỗi ${base})";

  static String m112(value) => "Giới hạn ${value}";

  static String m113(value) => "Thị trường (${value})";

  static String m114(value) => "Số dư tối thiểu: ${value}";

  static String m115(value) => "Lệnh (${value})";

  static String m116(value) => "Vị thế (${value})";

  static String m117(value) => "Người nhận: ${value}";

  static String m118(value) => "Đã tìm thấy token: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "Giao dịch: ${value}";

  static String m121(valid, issues) => "Hợp lệ: ${valid}. Vấn đề: ${issues}.";

  static String m122(value) => "… và ${value} vấn đề khác";

  static String m123(volume, interest) =>
      "Thể tích: ${volume} · OI: ${interest}";

  static String m124(value) => "Ví ${value}";

  static String m125(value) => "Cập nhật ${value} giờ trước";

  static String m126(value) => "Cập nhật ${value} phút trước";

  static String m127(number) => "Khối #${number}";

  static String m128(index) => "Thiết bị ${index}";

  static String m129(value) => "${value} mili giây";

  static String m130(count) => "${count} giao dịch";

  static String m131(value) => "0~${value} ký tự";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Sửa"),
    "Verification": MessageLookupByLibrary.simpleMessage("Xác minh"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Thông tin địa chỉ",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Sao chép thành công"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Sao chép địa chỉ"),
    "descO": MessageLookupByLibrary.simpleMessage("Mô tả (Tùy chọn)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Đổi mật khẩu",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Đã hiểu"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Đăng nhập thiết bị mới",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra qua máy chủ RPC khác.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "Phát giao dịch đã ký",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Thử thách mới (5 phút)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra hỗ trợ mạng",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce đã dùng. Đã xóa bản ghi. Kiểm tra trước khi thanh toán lại.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Bằng chứng hoặc chữ ký không hợp lệ hoặc đã hết hạn",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Chỉ dùng N42 đã bật Falcon. Có thể mất tiền trên mạng khác. Không hỗ trợ personal_sign, EIP-712 hoặc permit.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage(
      "Bằng chứng sở hữu địa chỉ",
    ),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Gửi lại đúng giao dịch đã ký",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Ký thử thách",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage(
      "Đã xác minh chữ ký",
    ),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Xác minh bằng chứng địa chỉ",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "Xác minh giao dịch đã ký",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Tệp"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Thêm đường dẫn dẫn xuất",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Xóa"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage("Xóa tìm kiếm"),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Xóa văn bản"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Đóng"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage("Xuất khóa"),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Đèn pin"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("Tiến"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Nhóm theo bộ sưu tập",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage("Ẩn mật khẩu"),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Thẻ mới"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Trước"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage("Đảo token"),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "Cuộn xuống cuối",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "Cuộn lên đầu",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Hiện mật khẩu",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Dừng"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage("Đổi chiều"),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Các thẻ"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Số dư đã lưu · tải lại thất bại",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Số dư đã biết",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Chỉ số dư trên mạng chính. Các truy vấn mạng bị thiếu hoặc thất bại sẽ không được tính là 0.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Số dư theo mạng",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "Không có tài khoản mạng chính đang hoạt động cho mạng này",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Số dư chưa được tải",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage("Mở mạng"),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Tài sản này không còn khả dụng trong ví đã chọn. Quay lại ví để chọn tài sản khác.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Vượt lên trên ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Giảm xuống dưới ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Thông báo cho tôi khi giá",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage("Bật cảnh báo này"),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập giá hợp lệ lớn hơn 0",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Xóa"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Đặt cảnh báo"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Giá mục tiêu (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage(
      "Cập nhật thông báo",
    ),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "Token chỉ có thể gửi trong cùng một mạng. Gửi từ mạng khác có thể dẫn đến mất mát.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage("Quét để nhận"),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Mở trình duyệt khối để xem hoạt động trên chuỗi của tài khoản thông minh này.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Phiên bản, trang web và hỗ trợ",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "Không thể tải lịch sử giao dịch.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Lịch sử giao dịch cục bộ trên các ví của bạn. Mở một tài sản để đồng bộ hóa hoạt động mới nhất của nó.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("Tất cả"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Quyền chi tiêu cho",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Hợp đồng token",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage(
      "Chuyển tiền hàng loạt",
    ),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Chuyển tiền cho nhiều người nhận hoặc nhập từ tệp CSV",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Xác thực sinh trắc học",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Cài đặt Face ID / vân tay",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Quản lý phiên kết nối; ngắt kết nối không ảnh hưởng đến quyền phê duyệt token.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage(
      "Đơn vị tiền tệ hiển thị",
    ),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "Giá trị danh mục đầu tư hiện đang được hiển thị bằng đô la Mỹ.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "Không thể tải vị trí DeFi. Nhấn để thử lại.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "Đang tải vị trí DeFi…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "Vị trí DeFi",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Ngôn ngữ hiển thị ứng dụng",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Xuất bản sao lưu ví được mã hóa",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Tỷ lệ thanh toán hiện tại",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage(
      "Trình theo dõi phí gas",
    ),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Phí mạng và thông báo giá",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage("Ví phần cứng"),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("Tải thêm"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Mạng chính"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Quản lý ví và cài đặt của bạn",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Tạo, nhập và quản lý ví",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage("Giá đánh dấu"),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Đòn bẩy tối đa",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Quản lý mạng và điểm cuối RPC",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage("Lượng mở"),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Giá tham chiếu",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Xác thực và bảo vệ ví",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "Lời mời trao đổi giá đã thay đổi hoặc hết hạn. Vui lòng kiểm tra lại lời mời trao đổi giá mới nhất trước khi xác nhận.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("Đánh giá N42"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "Mở cửa hàng ứng dụng",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ người nhận đã lưu",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("Hiện ít hơn"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Mạng thử nghiệm"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Giao diện và chế độ hiển thị",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage(
      "Khối lượng giao dịch 24h (USD)",
    ),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Quản lý ví",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Chỉ tự kết nối với DApp đã xác minh. Luôn yêu cầu xác nhận khi ký.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Chọn dữ liệu cần xóa khỏi trình duyệt",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Xóa dữ liệu duyệt web",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Xem và thu hồi quyền truy cập của trang web",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Kết nối và bảo mật",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "Tệp trong bộ nhớ đệm",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Cookie và bộ nhớ trang web",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Lịch sử tìm kiếm",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Trang web trong trình duyệt",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage("Vui lòng nhập URL"),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage("Nhập mô tả"),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Trình duyệt"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Xóa bộ nhớ đệm trình duyệt",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "Tự động kết nối DApp",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Đóng tất cả"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Xong"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Lịch sử"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Xóa tất cả lịch sử",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "Xóa tất cả lịch sử duyệt web?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage("Đã xóa lịch sử"),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("Hôm nay"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("Hôm qua"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("Khám phá DApps"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("Phổ biến"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("Cầu nối"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Dấu trang"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Công cụ"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Chưa có dấu trang nào",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("Dấu trang"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Tên"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage("Vui lòng nhập tên"),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Mô tả"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "Chưa kết nối DApp nào",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Quyền riêng tư và dữ liệu",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Thu hồi quyền của mọi trang đã kết nối trong trình duyệt?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "Thu hồi quyền của trang này? Trang sẽ phải xin phép lại để xem địa chỉ ví của bạn.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Chọn ít nhất một mục để xóa",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("Đồng ý"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage("Tin nhắn đã bị xóa"),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("Giao dịch"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Kết nối"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage("Mạng khả dụng"),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("Ký tin nhắn"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("Đang kết nối"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Đang ghép nối, vui lòng đợi.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Ngắt kết nối"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Từ chối"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage("Bị chặn"),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage(
      "Thận trọng",
    ),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("An toàn"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage(
      "Đã xác minh",
    ),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Vui lòng chọn ví mainnet có thể chi tiêu cho mạng này. Tài khoản chỉ xem được không thể ký giao dịch trao đổi.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "Tham số giao dịch không hợp lệ hoặc thực thi thất bại. Vui lòng làm mới lời mời trao đổi giá và thử lại.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "Đổi đã được gửi, nhưng lịch sử không thể cập nhật. Không gửi lại.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Phí mạng được thanh toán bởi tài khoản thông minh này.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Tài khoản chi tiêu",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Sử dụng tài khoản thông minh",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("ID trò chuyện"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Chia sẻ ID trò chuyện để bạn bè tìm thấy bạn.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage("Gửi lại mã"),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage(
      "Hướng dẫn quét sinh trắc học",
    ),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Quét vân tay hoặc khuôn mặt để xác thực.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("Gợi ý"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Đi cài đặt"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Quét khuôn mặt hoặc vân tay để tiếp tục.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Quay lại"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "Quét mã QR bằng ứng dụng Google Authenticator",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "Hoặc nhập khóa thủ công:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "Nhập mã xác minh 6 chữ số",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu Google Authenticator để xác nhận mỗi giao dịch.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Mã không đúng, vui lòng thử lại",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Chưa cấu hình Google Authenticator",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Liên kết thành công",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage("Xóa ngày"),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Xuất tất cả bản ghi cục bộ khớp (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "Không thể xuất lịch sử giao dịch. Vui lòng thử lại.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "Bộ lọc và xuất CSV bao gồm tất cả bản ghi khớp được lưu trên thiết bị này. Mở tài sản để đồng bộ hoạt động trên chuỗi mới nhất.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Hồ sơ"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Tin tức"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Xác minh"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Mời bạn bè"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Thị trường"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("Đã hủy"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra kết nối mạng và thử lại",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "Không có sản phẩm nào",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage(
      "Khôi phục giao dịch",
    ),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage(
      "Đang khôi phục giao dịch…",
    ),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "Cửa hàng không khả dụng",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Mua"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("Xóa thất bại!"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Giới hạn Gas"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("Không còn nữa"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Đang tải "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Danh bạ địa chỉ"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Nhập ví"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Quản lý"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Địa chỉ mới"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Xóa"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Lưu"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Sao chép"),
    "g_key_12": MessageLookupByLibrary.simpleMessage("Tạo/Nhập ví"),
    "g_key_126": MessageLookupByLibrary.simpleMessage("Giao diện"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("Hệ thống"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Sáng"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Tối"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Danh sách ví"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Không có dữ liệu"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Số lượng không hợp lệ"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Ví chính"),
    "g_key_140": MessageLookupByLibrary.simpleMessage("Giao dịch thành công"),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Mật khẩu không đúng"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Mạng thử nghiệm"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Mạng chính"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Ngôn ngữ hệ thống"),
    "g_key_15": MessageLookupByLibrary.simpleMessage("Đặt làm ví chính"),
    "g_key_155": MessageLookupByLibrary.simpleMessage("Địa chỉ ví"),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Quét để sao chép địa chỉ",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Thêm"),
    "g_key_16": MessageLookupByLibrary.simpleMessage("Chọn ví xác minh"),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Ký hiệu"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Dán"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Chọn chuỗi"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("Giao dịch thất bại"),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Đây là địa chỉ ví của tôi",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Khác"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("Lưu thành công"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Thành công"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "Bạn có chắc chắn muốn xóa ví không?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Đang hoạt động"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Không có quyền truy cập camera.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Trình duyệt"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Tối đa"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Tài sản"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("Sổ cái trống!"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("Tổng quan giao dịch"),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "Lỗi liên kết, quét lại mã QR.",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Sửa mật khẩu"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Mật khẩu cũ"),
    "g_key_208": MessageLookupByLibrary.simpleMessage("Đang đồng bộ số dư..."),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Khóa riêng tư"),
    "g_key_21": MessageLookupByLibrary.simpleMessage("Nhập mật khẩu ví"),
    "g_key_210": MessageLookupByLibrary.simpleMessage("Lỗi khóa riêng tư"),
    "g_key_213": MessageLookupByLibrary.simpleMessage("Thông tin thị trường"),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage("Mật khẩu không khớp."),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Số dư"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("Thêm thất bại!"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Nhận"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Chuyển"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("Đến"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("Quét mã QR"),
    "g_key_41": MessageLookupByLibrary.simpleMessage("Nhập địa chỉ ví"),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Số dư khả dụng"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Số lượng"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage(
      "Số dư không đủ để thực hiện giao dịch này.",
    ),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Gửi"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("Tải thất bại!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Ví"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Tạo"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("Từ"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Xác nhận"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("Hủy"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Tất cả token"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Cài đặt"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Tài khoản được tạo thành công",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Chi tiết tài khoản",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage(
      "Tên tài khoản",
    ),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Nhập tên tài khoản",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage(
      "Loại tài khoản",
    ),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Đang hoạt động"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "Thêm thao tác đầu tiên của bạn",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "Thêm hoạt động",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Đang tính toán địa chỉ...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Không thể tính toán địa chỉ. Vui lòng thử lại.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Phê duyệt"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("Lô"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Thực thi nguyên tử",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Thực hiện nhiều thao tác cùng một lúc",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Gửi nhiều giao dịch trong một thao tác",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "Thực hiện hàng loạt không thành công",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "Không có mẫu nào được lưu",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Hoạt động hàng loạt",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Tiết kiệm xăng",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Lưu dưới dạng mẫu",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Đang gửi...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Đã gửi lô thành công",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Tải mẫu",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Tên mẫu",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Nhập tên mẫu",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Đã lưu mẫu",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage("Mẫu"),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Giao dịch hàng loạt",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Phê duyệt và trao đổi trong một giao dịch - không cần xác nhận hai bước nữa",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Hành động hàng loạt chỉ bằng một cú nhấp chuột",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Tài trợ giao dịch hoặc thanh toán phí bằng token ERC-20 thay vì ETH",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Trả tiền gas bằng bất kỳ mã thông báo nào",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Khôi phục quyền truy cập thông qua các liên hệ đáng tin cậy nếu bạn mất khóa riêng",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Phục hồi xã hội",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh ERC-7579 mô-đun với hỗ trợ giao dịch không gas",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("bởi"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("Chuỗi"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("ID chuỗi"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Thay đổi"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra trạng thái",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage("sắp ra mắt"),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Đây là một địa chỉ phản thực tế. Nó sẽ được triển khai trong giao dịch đầu tiên của bạn.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Tạo tài khoản thông minh",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "Tạo tài khoản thông minh đầu tiên của bạn",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Tạo khóa phiên",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Đã tạo"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("tùy chỉnh"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "Tài khoản sẽ được triển khai tự động trong giao dịch đầu tiên của bạn",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Đã triển khai"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage(
      "Đang triển khai...",
    ),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "Việc triển khai sẽ diễn ra tự động với giao dịch đầu tiên của bạn.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Trải nghiệm thế hệ tài khoản Ethereum tiếp theo với các tính năng nâng cao",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Chi tiết"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh/EOA kết hợp - Không cần triển khai",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("Lỗi"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Khí ước tính",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Thực hiện hàng loạt",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("Đã hết hạn"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Hết hạn"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Nhà máy"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("MIỄN PHÍ"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Ước tính khí không thành công, sử dụng mặc định",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage(
      "Thanh toán gas",
    ),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Tùy chọn thanh toán gas",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Gas được tài trợ",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Không cần gas"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Giao dịch không cần gas và hoạt động hàng loạt",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "Tài khoản mô-đun có hỗ trợ plugin từ ZeroDev",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Nhãn"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Hoạt động cuối cùng",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh của tôi",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Chưa có tài khoản thông minh",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Không có tài khoản nào phù hợp với bộ lọc của bạn",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "Không có hoạt động nào được thêm vào",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Không có khóa phiên",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage(
      "Chưa được triển khai",
    ),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Tạo tài khoản thông minh (miễn phí, không cần ETH)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Nạp tiền - nhận bất kỳ mã thông báo EVM nào",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Giao dịch dễ dàng với Paymaster",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Hoạt động"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("chủ sở hữu"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Trả xăng bằng token",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "Thanh toán gas bằng ETH của bạn",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage(
      "Thanh toán bằng",
    ),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "Thanh toán bằng ETH",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "chain được hỗ trợ",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Đang kiểm tra khả dụng...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Phạm vi Chain",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "Chọn cách bạn muốn thanh toán phí gas giao dịch",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Chi phí ước tính",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Không tải được tùy chọn gas",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Hỗ trợ phí gas chưa khả dụng. Vui lòng thanh toán phí gas bằng số dư tài khoản của bạn.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("Đang chờ xử lý"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("Quyền"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Xem trước địa chỉ",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Sẵn sàng"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Nhận địa chỉ",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("Thu hồi"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "Bạn có chắc chắn muốn thu hồi khóa phiên này không? DApp được ủy quyền sẽ không thể thực hiện các giao dịch nữa.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Thu hồi khóa phiên",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Đã thu hồi bản ghi phiên cục bộ",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage(
      "Đã thu hồi",
    ),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Đang thu hồi khóa phiên...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Tài khoản đa chữ ký với các tính năng bảo mật nâng cao",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("đã lưu"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage("Chọn chuỗi"),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Chọn Người quản lý thanh toán",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Đã chọn"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Gửi mã thông báo bằng tài khoản thông minh của bạn",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "Giao dịch thất bại",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 ngày"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 giờ"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 ngày"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 ngày"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "ví dụ: 100.00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Số tiền tối đa",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Tôi hiểu quyền của khóa này",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Tương tác với hợp đồng DApp được chấp thuận",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tạo khóa phiên",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Đã lưu bản ghi phiên cục bộ",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "ví dụ: Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Nhãn / Tên DApp",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Chi tiết khóa phiên",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Có hiệu lực trong",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Rủi ro cao — chỉ dùng DApp đã xác minh",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage("Khóa phiên"),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Chỉ quản lý bản ghi cục bộ. Quyền trên chuỗi không thay đổi.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "Truy cập DApp",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Kiểm soát đầy đủ",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Chỉ gửi",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Rủi ro cao",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Rủi ro thấp",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Rủi ro trung bình",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Xem lại quyền trước khi xác nhận",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "Chọn cấp độ quyền",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Chuyển token trong giới hạn đã đặt",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh cơ bản với một chủ sở hữu duy nhất - được khuyến nghị cho hầu hết người dùng",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Ví thông minh",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Giới hạn chi tiêu",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Được tài trợ (miễn phí)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage(
      "Tài khoản thông minh",
    ),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage(
      "Tổng lượng khí",
    ),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage("Giao dịch"),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage("Xem tất cả"),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Địa chỉ"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập tên",
    ),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập địa chỉ",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Vui lòng chọn loại coin",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage("Sửa địa chỉ"),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage("Xóa thành công"),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Chọn coin"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Tìm kiếm coin"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Tính năng nâng cao",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage(
      "Đang hoạt động",
    ),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Khám phá"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage(
      "Phân phối",
    ),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage(
      "Đã kết thúc",
    ),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "Không có chiến dịch xác minh nào khả dụng",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("Đang Chờ"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Nguồn"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Mở mục Nguồn để duyệt các thư mục chiến dịch do nhà cung cấp duy trì.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Các chiến dịch bên thứ ba có thể độc hại. Xác minh tên miền dự án và chi tiết giao dịch trước khi ký.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage(
      "Phát tiền airdrop",
    ),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage("Sắp tới"),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("NÓNG"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("TRỰC TIẾP"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Thêm người nhận",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Đang phát sóng...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage("Xóa tất cả"),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Xác nhận chuyển hàng loạt",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Tiếp tục"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "Định dạng CSV: địa chỉ,số tiền,nhãn",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("Xong"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Ước tính khí...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "Chuyển hàng loạt chỉ hỗ trợ chuỗi EVM",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage("Xuất CSV"),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Trợ giúp chuyển hàng loạt",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage("Nhập CSV"),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "Bản ghi nhớ là tùy chọn",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Sử dụng Multicall3 để giảm phí gas",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "Không có mã thông báo được hỗ trợ",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage(
      "Người nhận",
    ),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Chọn mã thông báo",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Gửi mã thông báo đến nhiều địa chỉ trong một giao dịch",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage("Đang ký..."),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Vuốt sang trái để xóa người nhận",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage(
      "Chuyển hàng loạt",
    ),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Tổng số tiền",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "URL Khai thác Khối (tùy chọn)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Chuỗi không được hỗ trợ",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage("Rẻ nhất"),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Bạn sẽ nhận (ước tính)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage("Nhanh nhất"),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage(
      "Lấy báo giá",
    ),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Lịch sử cầu nối",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "Không có tuyến đường",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage("Đề xuất"),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("Làm mới"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Tuyến đường"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Tìm chuỗi...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("chọn"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Chọn Token",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage("Trượt giá"),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Đã hoàn thành",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "thất bại",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "Đang tiến hành",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "Đang chờ xử lý",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Cầu nối"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Cầu nối thất bại",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "Giao dịch đang chờ",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Cầu nối thành công",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Bị khóa cho đến khi",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Xác minh thời gian khóa đã hết trước khi gửi quy đổi của bạn.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC vẫn bị khóa",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage("Đổi vBTC"),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Đã mở khóa - sẵn sàng đổi quà",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Tôi hiểu những rủi ro và mong muốn tiếp tục",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Tiếp tục đặt cược",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Nó hoạt động như thế nào",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC sẽ bị khóa cho đến khi hết thời gian khóa. Hoàn tất quá trình đặt cược trong giao diện bên dưới.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "BTC của bạn sẽ bị khóa trong toàn bộ thời gian đặt cược. Việc rút tiền sớm là không thể.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "Khóa được thực thi bởi Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) và không thể bỏ qua.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Rủi ro hợp đồng thông minh: mặc dù đã được kiểm toán nhưng không có giao thức nào hoàn toàn không có rủi ro.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Đặt cược tối thiểu: 0,001 BTC. Thời gian khóa tối thiểu: 0,125 ngày (~3 giờ).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo rủi ro",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "BTC của bạn bị khóa ở địa chỉ có 2 chữ ký trong 2 chữ ký có khóa thời gian (CLTV), được bảo mật bằng khóa của bạn và khóa hộp N42.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "Khóa BTC của bạn",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Sau khi xác nhận trên chuỗi, vBTC sẽ được đúc vào ví của bạn theo tỷ lệ 1:1.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "vBTC đúc tiền",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Giữ vBTC để kiếm phần thưởng đặt cược. vBTC cũng có thể được sử dụng trong các giao thức DeFi.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Kiếm phần thưởng",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Khi hết thời gian khóa, hãy đốt vBTC của bạn để nhận lại BTC ban đầu.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Đổi sau khi mở khóa",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "Đặt cược tự quản BTC",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Hiểu rồi"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. Chọn mã thông báo có hỗ trợ NFT",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. Chuyển đến tab NFT",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Chọn NFT bạn muốn đốt",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. Nhấn nút \"Đốt\"",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("Các bước:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Để đốt NFT, vui lòng truy cập trang chi tiết NFT và nhấn nút \"Đốt\".",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Các mạng phổ biến (chạm để điền)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Chuỗi này chưa hỗ trợ chuyển khoản, hãy chú ý theo dõi",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Tất cả tài sản đều dưới 1 USD",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Tài sản khác",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Nhấn để hiển thị tất cả",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("Gần đây"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage(
      "Tài khoản",
    ),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Trang web này đang yêu cầu xem địa chỉ ví của bạn và đề xuất giao dịch. Nó không thể chuyển tiền mà không có sự chấp thuận của bạn.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Kết nối Ví",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Thiết bị này dường như đã được root hoặc jailbreak. Sử dụng ví trên thiết bị bị can thiệp sẽ làm tăng nguy cơ bị đánh cắp khóa và truy cập trái phép. Vui lòng cẩn trọng.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo bảo mật thiết bị",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "Đã được phê duyệt! Nhấn Hoán đổi để tiếp tục.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Số tiền chính xác",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Không giới hạn",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Phê duyệt không giới hạn: bộ định tuyến có thể chi tiêu token này bất cứ lúc nào. Thông lệ tiêu chuẩn nhưng có rủi ro nếu hợp đồng bị xâm phạm.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage(
      "Đang phê duyệt…",
    ),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage(
      "Tuyến Tốt Nhất",
    ),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "Nguồn Tốt Nhất",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("Mạng"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Xác nhận Swap",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage(
      "Ước Tính Gas",
    ),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "Lịch sử DEX",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "Tối thiểu. Đã nhận",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage(
      "Không có token",
    ),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy token",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Biểu đồ giá",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage(
      "Tác Động Giá",
    ),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Lấy báo giá thất bại",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ cung cấp giá hoán đổi tạm thời không khả dụng. Vui lòng thử lại sau.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Tìm ký hiệu / tên / địa chỉ",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("Chọn"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Trượt tối đa",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Đã Xác Nhận",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage("Thất Bại"),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "Đang Chờ",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage(
      "Đã Báo Giá",
    ),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Hoán Đổi"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Swap đã được gửi thành công",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ token không khả dụng. Đang hiển thị danh sách ngoại tuyến hạn chế.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Hoán đổi bị chặn: địa chỉ bộ định tuyến không được nhận diện. Vì an toàn, giao dịch này đã bị hủy.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Bạn Trả"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("Bạn Nhận"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Sản phẩm đang hoạt động",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage(
      "Chuyển khoản hàng loạt",
    ),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage(
      "Lợi suất cao nhất",
    ),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Đốt"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("Mua N"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "Mua N bằng giao thức N42",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm các chiến dịch bên thứ ba được xác minh",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Chuyển giao chuỗi chéo",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Điểm hàng ngày trên chuỗi khối",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("Hoán đổi DEX"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("Khí đốt"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu Staking",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "Đang tải APY...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("Đào coin"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage("Kiếm thêm tiền"),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Đặt cược Solana bản địa",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Không có vị thế hoạt động",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Kiếm phần thưởng bằng cách tham gia đào node",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage(
      "Hợp đồng vĩnh cửu",
    ),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Công cụ nhanh",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage(
      "Được đề xuất",
    ),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Chọn loại hoán đổi",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Nạp tiền",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "Nhận lợi suất hàng ngày trên USDC / USDT / DAI",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "Hiện tại chưa có thị trường ổn định nào",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Tích lũy ổn định",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "Đặt cược ETH với Lido",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Hoán đổi"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("kiếm tiền"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Tổng thu nhập",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage("Xem tất cả"),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Đã cập nhật địa chỉ đã giải quyết",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("Nâng cao"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage(
      "Phí thường niên",
    ),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("Có sẵn"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("Giá cơ sở"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Đang kiểm tra tính khả dụng...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("Cam kết"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "Cam kết không thành công",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "Cam kết đăng ký đã hết hạn. Vui lòng bắt đầu lại quy trình đăng ký.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage("Cam kết..."),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Xác nhận gia hạn",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Xác nhận & Gửi",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Xác nhận độ phân giải ENS",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép địa chỉ",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Hết hạn hiện tại",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage("ngày còn lại"),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "Đăng ký và quản lý tên miền .eth của bạn",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "Đã phát hiện tên ENS",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("Đã hết hạn"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("Hết hạn"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Gia hạn thời gian đăng ký",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("thất bại"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Hoàn tất đăng ký",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu với ENS",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "Lấy tên .eth của bạn",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ không hợp lệ (phải là 0x + 40 ký tự hex)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Tên ENS không hợp lệ",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage(
      "bây giờ là của bạn!",
    ),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Vui lòng mở ứng dụng trong quá trình đăng ký",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Quản lý danh tính Web3 của bạn",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Tối thiểu 3 ký tự",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage(
      "Tên miền của tôi",
    ),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("Tên ENS"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage("Mới hết hạn"),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ chủ sở hữu mới",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Chưa có tên miền",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("chủ sở hữu"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Vui lòng đợi",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Tên cao cấp",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Phân tích giá",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Chính"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Tên chính được đặt thành công",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "Đang xử lý...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "Đăng ký ENS",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("Đăng ký"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "Danh tính phi tập trung của bạn trên Ethereum",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "Đăng ký không thành công",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Đăng ký ngay",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Đang đăng ký...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Thông tin đăng ký",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Thời gian đăng ký",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Bật nhắc nhở hết hạn",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "Thông báo 30, 7 và 1 ngày trước khi hết hạn",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Gia hạn"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Gia hạn đăng ký tên miền của bạn",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Gia hạn thành công",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ đã được giải quyết",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "Giải quyết ENS...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Tìm kiếm"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Tìm tên .eth có sẵn",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm tên .eth",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Nhập tên ENS để tìm kiếm",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm & Đăng ký",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm ENS",
    ),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "Không thể gửi đến địa chỉ của chính mình",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ tên Ethereum",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Đặt làm chính",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Tên chuẩn",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu đăng ký",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("Bước 1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("Bước 2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("Bước 3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Tạo tên miền phụ",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Đã tạo tên miền phụ",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Xóa tên miền phụ",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Tên miền phụ này sẽ bị xóa vĩnh viễn.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Đã xóa tên miền phụ",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Chưa có tên miền phụ",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Chỉ sử dụng chữ cái, số và dấu gạch nối",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Nhãn tên miền phụ",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "ví dụ: blog, thư, ứng dụng",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ chủ sở hữu",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Để trống để sử dụng ví hiện tại",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage(
      "Tên miền phụ",
    ),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("Thành công!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage("Đề xuất"),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Bản ghi văn bản",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage(
      "Người quản lý ENS",
    ),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("Tổng cộng"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Chuyển khoản"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Chuyển quyền sở hữu sang địa chỉ khác",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Chuyển thành công",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "Việc chuyển giao là không thể đảo ngược. Đảm bảo địa chỉ chủ sở hữu mới là chính xác.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Hãy thử tên khác",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "Đăng ký ENS là một quá trình gồm hai bước",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "Không có sẵn",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("Đợi đã"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "Thời gian chờ đợi ngăn chặn các cuộc tấn công chạy trước",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Khoảng thời gian chờ đợi ngăn cản việc chạy trước",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("Đang chờ..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Vui lòng xác minh địa chỉ đã giải quyết trước khi tiếp tục. Tên ENS có thể được chủ sở hữu chuyển nhượng hoặc thay đổi.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("năm"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("năm"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "Danh tính của bạn",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "Lỗi phân tích dữ liệu phản hồi!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Lỗi Dio"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "Lỗi cú pháp yêu cầu",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "Chưa xác thực, vui lòng đăng nhập",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage(
      "Truy cập bị từ chối",
    ),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("Lỗi yêu cầu"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu hết thời gian",
    ),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage(
      "Máy chủ bất thường",
    ),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ chưa được triển khai",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("Lỗi cổng"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ không khả dụng",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage(
      "Cổng hết thời gian",
    ),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "Phiên bản HTTP không được hỗ trợ",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu thất bại, mã lỗi:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "Hệ thống đang bận, vui lòng thử lại sau",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "Tần suất yêu cầu quá nhanh",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage("Giải mã thất bại"),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "Giao dịch đã được ghi nhận trên chuỗi",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "Lỗi cấu hình chứng chỉ!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "Lỗi cấu hình mã trạng thái!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage(
      "Lỗi không xác định!",
    ),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "Kết nối mạng hết thời gian, vui lòng kiểm tra cài đặt mạng!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "Máy chủ bất thường. Vui lòng thử lại sau!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu đã bị hủy, vui lòng yêu cầu lại!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage("Xuất Keystore"),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage("Mẹo sao lưu"),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "Sử dụng công cụ quản lý mật khẩu để lưu trữ.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Đã sao chép"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      "Đã hủy sao chép",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      "Ví danh tính",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "Tệp khóa riêng tư được mã hóa.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      "Phương thức nhập",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "Tệp Keystore",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập thông tin Keystore.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Xuất khóa riêng tư",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Việc có được Keystore và mật khẩu sẽ cho phép người sở hữu toàn quyền kiểm soát tài sản ví.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Ghi lại cẩn thận và lưu trữ ở nơi an toàn. Giữ nhiều bản sao vật lý là phương pháp lưu trữ an toàn nhất.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Nếu khóa riêng tư bị mất, không thể khôi phục được. Sao lưu vật lý và lưu trữ an toàn.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Lưu ngoại tuyến",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "Không lưu vào bất kỳ hộp thư, ghi chú, ổ đĩa mạng hoặc phần mềm chat không an toàn.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "Không gửi qua mạng",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Tuyệt đối không gửi bằng công cụ mạng. Nếu tin tặc lấy được, tổn thất không thể khôi phục.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "Sử dụng công cụ để lưu",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Tôi hiểu rằng bất kỳ ai có được file này và mật khẩu đều có toàn quyền kiểm soát tài sản của tôi — mất mát là vĩnh viễn và không thể khôi phục",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Nhập mật khẩu ví để xác nhận xuất",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Nhập mật khẩu ví để xem khóa riêng tư",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Lọc"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Cảnh báo khí"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo khi ở trên",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo khi ở dưới",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Lưu"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Ngưỡng (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("Phí cơ bản"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("Tùy chỉnh"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Nhanh"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Giá gas dao động dựa trên nhu cầu mạng. Khí thấp hơn = xác nhận chậm hơn, khí cao hơn = xác nhận nhanh hơn.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage("Phí tối đa"),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage(
      "Mạng đang bận",
    ),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage("Mạng rảnh"),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Mạng bình thường",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage(
      "Xu hướng giá",
    ),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Phí ưu tiên",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Giá xăng theo thời gian thực",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage("Cài đặt Gas"),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Chậm"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Tiêu chuẩn"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage(
      "Máy theo dõi khí",
    ),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Tài khoản đã được nhập",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Thêm"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage(
      "Thêm tài khoản",
    ),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép địa chỉ",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Đảm bảo thiết bị của bạn đã được mở khóa và Bluetooth được bật trước khi kết nối.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra ứng dụng",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Kết nối thiết bị mới",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Kết nối Keystone (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Kết nối Ledger (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Kết nối Trezor (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Đã kết nối"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage(
      "Đang kết nối...",
    ),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("Ngắt kết nối"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Quay lại"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Kết nối Keystone",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "Quét mã QR này bằng thiết bị Keystone của bạn để ký giao dịch",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage(
          "Hướng máy ảnh của bạn vào mã QR được hiển thị trên thiết bị Keystone của bạn",
        ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Quét chữ ký Keystone"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Quét mã QR từ thiết bị Keystone của bạn để nhập tài khoản",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Nhấn để quét phản hồi Keystone",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("Tải thêm"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Đang tải tài khoản...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "Vui lòng xác nhận trên thiết bị nếu được nhắc",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy tài khoản",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "Hiện không có ứng dụng nào đang mở",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Thiết bị chưa kết nối",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "Chưa kết nối",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Xóa"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Xóa thiết bị",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Thiết bị đã lưu",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Thiết bị được hỗ trợ",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("hôm nay"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể kết nối với Trezor. Đảm bảo USB được kết nối.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Kết nối Trezor",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor đã kết nối thành công",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Đang kết nối với Trezor...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Kết nối thiết bị Trezor của bạn qua cáp USB và mở khóa",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Xem tài khoản",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Tài khoản Ví",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("Hôm qua"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Ví tiền tệ hiện tại đã tồn tại.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "Không thể đọc Keystore",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage("Kho khóa"),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Đăng nhập"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Đăng xuất"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "Bạn có chắc chắn muốn thoát ứng dụng không?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Điểm khả dụng",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Đã kiểm tra hôm nay",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra vào",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage("Xong"),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra vào thất bại",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra vào thành công trên N42",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Sao chép"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra hàng ngày",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Bảng xếp hạng trống",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Lịch sử"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Chia sẻ mã giới thiệu của bạn",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Mời bạn bè",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Bảng xếp hạng",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Không có lịch sử điểm",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Chưa có người được mời. Chia sẻ mã của bạn để bắt đầu.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "Không có phần thưởng nào khả dụng",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "Không có nhiệm vụ nào khả dụng",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Không có ví đang hoạt động",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Điểm ngoài chuỗi",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage(
      "Giới thiệu",
    ),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng",
    ),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Nhiệm vụ"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Điểm"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Tổng điểm đã nhận",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Dịch vụ không khả dụng",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Đã sử dụng"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Twitter"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Trình duyệt"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("điện tín"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Bất hòa"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("Youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("Vốn hóa thị trường"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("Khối lượng giao dịch"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Tổng cung"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("Đang lưu hành"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("Giới thiệu"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("Xem thêm"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Liên kết"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("Trang web"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Quản lý chuỗi",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage("Có sẵn"),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu đặt cược",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập cụm từ khôi phục",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("Ký"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập tin nhắn trước",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage("Ký thất bại"),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "Nhập tin nhắn cần ký",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("Chữ ký"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage("Ký tin nhắn"),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "Chưa hỗ trợ ký tin nhắn cho chuỗi này",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Chỉ ký tin nhắn mà bạn hoàn toàn tin tưởng. Một tin nhắn độc hại có thể được sử dụng để ủy quyền hành động thay bạn.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("Tổng"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Tên"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Quay lại"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("Giao dịch đã gửi"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ ví không hợp lệ",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Số dư"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Hành động này không thể hoàn tác. NFT sẽ được gửi đến địa chỉ đốt.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("Đốt NFT"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Bộ sưu tập"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("hợp đồng"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage("Mô tả"),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "Không tải được NFT. Nhấn để thử lại.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("Tất cả"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("Băng hình"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("Tầng"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("Thư viện NFT"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage(
      "Ẩn nội dung rác",
    ),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage("Dòng chữ #"),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy NFT",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "Không có liên kết thám hiểm nào",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "Phát lại video không được hỗ trợ",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("thứ tự"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "Chuyển khoản thông thường chưa được hỗ trợ",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("số lượng"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm theo tên hoặc bộ sưu tập",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("Gửi NFT"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Chuyển khoản Solana NFT sắp ra mắt",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage(
      "ID mã thông báo",
    ),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("loại"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("Khác"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu không khớp",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Dữ liệu thị trường chỉ đọc. Chức năng đặt lệnh không được hỗ trợ trong phiên bản này.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Chọn từ thư viện ảnh điện thoại",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("Khóa công khai"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu thanh toán",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage("Xóa Mạng"),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Đặt lại"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Thử lại"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "Token hoặc chuỗi trong yêu cầu thanh toán không có trong ví này",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Sử dụng thận trọng",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra tính bảo mật của hợp đồng...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Đã phát hiện rủi ro cao",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Hợp đồng đã được xác minh an toàn",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage(
      "Bản ghi nhớ / Ghi chú",
    ),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Bản ghi nhớ / Ghi chú (tùy chọn)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage("Chia sẻ mã QR"),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage(
      "Chia sẻ liên kết",
    ),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Phương thức chia sẻ",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Thay đổi số dư ước tính",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "Giao dịch có thể sẽ thất bại",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "Mô phỏng giao dịch…",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "Mô phỏng giao dịch đã thông qua",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Mô phỏng không có sẵn cho mạng này",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Trò chuyện"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage(
      "Đang hoạt động",
    ),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Vị trí hoạt động",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Số tiền"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Số tiền cần hủy đặt cược",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage(
      "APY trung bình",
    ),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "Giao dịch đã được tạo, nhưng chức năng phát trực tiếp trong ví cho chuỗi này chưa được hỗ trợ.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("Hoa hồng"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Ước tính. Phần thưởng hàng ngày",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Ước tính. Phần thưởng hàng năm",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Chuyển đến Hoán đổi",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Đặt cọc lỏng",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("Chất lỏng"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Mã thông báo thanh khoản của bạn có thể được giao dịch trực tiếp trên DEX. Sử dụng Hoán đổi để trao đổi nó trở lại tài sản gốc.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Stake tối thiểu",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "Không có vị trí hoạt động nào để hủy đặt cược",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage(
      "Không có khóa",
    ),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Chưa có vị trí đặt cược nào",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy trình xác nhận nào",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ ví không có sẵn",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Tổng quan về tổng số tiền đặt cược",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Vị thế của tôi",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("Giao thức"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Phần thưởng"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm trình xác thực...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Chọn người xác nhận",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Chọn một vị trí để hủy đặt cược",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Chọn người xác thực",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage("Sắp xếp theo"),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("cổ phần"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("đặt cược"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu đặt cược",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Giao dịch đặt cược đã được gửi",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("đặt cược"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "Giao dịch được chuẩn bị thành công",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage(
      "Đang mở khóa",
    ),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage("Rút stake"),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Đang cập nhật...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage(
      "Người xác thực",
    ),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage(
      "Bạn sẽ nhận được",
    ),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Hoàn tất"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Giá Gas"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("Phí Gas tối đa"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage("Phí tối đa mỗi Gas"),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("Đang chờ"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Thất bại"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Tiếp tục"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage("Mật khẩu ví"),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage("Sai mật khẩu ví"),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập mật khẩu ví",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage("Tỷ lệ phí Gas"),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "Tỷ lệ phí Gas trung bình của khối mới nhất",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("Chuyển đi"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "Nhập số nguyên lớn hơn 0.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage("Không thể lấy dữ liệu"),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra tài khoản địa chỉ nhận",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Tìm"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Không có tài khoản"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("Chuyển đến"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Địa chỉ không hợp lệ"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Xác minh tài khoản thành công",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Gas đã dùng"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("Khí đốt"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage("Thêm"),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Đã thêm mã thông báo",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Bỏ chọn tất cả",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy mã thông báo mới",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "Bỏ qua",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Chọn tất cả",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Mã thông báo được phát hiện",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Địa chỉ này thuộc hợp đồng ví Jetton. Không thể thu hồi token đã gửi vào địa chỉ này. Hãy nhập địa chỉ ví TON của người nhận.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage("Lịch sử giao dịch"),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage("Chi tiết giao dịch"),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Vui lòng xem biên lai giao dịch trong lịch sử",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Số tiền chi tiêu"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Số tiền nhận"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Ngày bắt đầu",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Phạm vi ngày",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage(
      "Ngày kết thúc",
    ),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage("Hướng"),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Không có giao dịch nào khớp với bộ lọc của bạn",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage(
      "Tìm thấy phiên bản mới nhất",
    ),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("Cập nhật ngay"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage(
      "Phát hiện phiên bản mới",
    ),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage(
      "Đã là phiên bản mới nhất",
    ),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Xem cụm từ khôi phục",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Bây giờ hãy thử nhập lại cụm từ khôi phục của bạn.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("Nhập tài khoản"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Tạo tài khoản"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage(
      "Bạn đã hoàn tất!",
    ),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Bạn có thể tận hưởng đầy đủ ví của mình ngay bây giờ.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Bắt đầu"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage("Bỏ qua bây giờ"),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Bạn có thể bỏ qua sao lưu cụm từ khôi phục bây giờ và thực hiện lại trong Cài đặt bất kỳ lúc nào nếu cần.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage("Tạo trực tiếp"),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage("Tạo thành công"),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Nếu bạn muốn kiểm tra chi tiết ví hoặc xuất keystore, bạn có thể vào Thanh bên > Quản lý ví",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Xuất keystore của tôi",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Bảo mật ví của bạn bằng cách sao lưu",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Keystore là kho lưu trữ chứng chỉ bảo mật và khóa riêng tư liên quan.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Bước 1: Đi đến Quản lý ví.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Bước 2: Chọn Địa chỉ ví.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Bước 3: Nhấn Xuất Keystore.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Đi đến Quản lý ví",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage(
      "Quay lại trang chủ",
    ),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage("Thêm ví"),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Tạo ví bằng cụm từ khôi phục.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage("Nhập tên ví"),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "Bạn chưa sao lưu cụm từ khôi phục ví!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("Sao lưu ngay"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage("Đặt mật khẩu ví"),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage("Sao lưu ví"),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Vui lòng ghi lại cụm từ khôi phục sau đây",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Bắt đầu"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "Các thiết bị kết nối internet có thể làm lộ thông tin của bạn. Chúng tôi khuyến nghị bạn viết ra cụm từ khôi phục và lưu trữ an toàn.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo: Không tiết lộ cụm từ khôi phục cho bất kỳ ai. N42Wallet sẽ không bao giờ yêu cầu thông tin này. Hãy cực kỳ cẩn thận và lưu trữ ngoại tuyến an toàn. Nếu cụm từ khôi phục bị lộ, bạn có thể mất tất cả tài sản và không thể khôi phục được.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo: Cụm từ khôi phục là cách duy nhất để khôi phục tài sản ví của bạn.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage("Bước tiếp theo"),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Nhấn để xem cụm từ khôi phục",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Hãy đảm bảo không có người khác hoặc camera xung quanh",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Xác nhận cụm từ khôi phục",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage("Thông tin ví"),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage("Tên ví"),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "Vui lòng sao lưu cụm từ khôi phục ví của bạn trước!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra cụm từ khôi phục",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Bây giờ nhập cụm từ khôi phục của bạn.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("Đặt cụm từ"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Hãy đảm bảo bạn ghi lại cụm từ khôi phục và lưu giữ an toàn. Bạn sẽ cần nó để nhập hoặc khôi phục ví tiền mã hóa của mình.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage("Chỉnh sửa ví"),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Thời gian"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Kết quả"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage(
      "Mã băm giao dịch",
    ),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Thêm"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Đường dẫn"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Khối"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Giá trị"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Nonce"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Tăng tốc"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Ghi chú"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "Token hiện tại chưa được thêm.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Nhập cụm từ khôi phục với các từ cách nhau bằng dấu cách",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage("Nhập ví"),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "Số dư token hiện tại không đủ.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("Lỗi ký"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage("Quản lý ví"),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Giao dịch thay thế sẽ được phát sóng với cùng số nonce và phí gas cao hơn khoảng 20%. Hành động này chỉ có hiệu lực khi giao dịch gốc vẫn đang chờ xử lý.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Giao dịch thay thế đã được gửi",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage("Tăng tốc"),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Nhập địa chỉ Ethereum (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "Ví chỉ xem không thể gửi hoặc ký giao dịch",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage("Ví đồng hồ"),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Theo dõi bất kỳ địa chỉ EVM nào mà không cần khóa riêng",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Dự trữ"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Dự trữ cơ bản"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("Dự trữ gia tăng"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Số lượng đối tượng sở hữu",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Cách tính tổng số tiền dự trữ",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Tổng dự trữ = Dự trữ cơ bản + (Số lượng đối tượng sở hữu × Dự trữ gia tăng)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage(
      "Lưu trực tiếp đã kết thúc",
    ),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Theo dõi"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Tính năng theo dõi sắp ra mắt",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID và Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Mật khẩu cử chỉ"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage("Đặt mật khẩu cử chỉ"),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Vẽ mẫu cử chỉ của bạn",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage(
      "Xác nhận mẫu cử chỉ của bạn",
    ),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage("Vẽ cử chỉ hiện tại"),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Đặt lại mật khẩu cử chỉ",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Quá nhiều lần thử thất bại, vui lòng thử lại",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage("Thêm mật khẩu ví?"),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage(
      "Xác minh chuyển khoản",
    ),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu xác thực sinh trắc học (Face ID / vân tay) để xác nhận mỗi giao dịch chuyển tiền từ ví.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Chưa đặt mật khẩu cử chỉ",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu xác thực cử chỉ để xác nhận mỗi giao dịch.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Thành công"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Thất bại"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "Nhận dạng sinh trắc học chưa được bật",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "Thêm xác minh sinh trắc học?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("Thay đổi 30D"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("Thay đổi 7D"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("ATH"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage("Độ sâu thị trường"),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Chưa có danh sách theo dõi",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("Cao 24H"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Điểm thanh khoản",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("Thấp 24H"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Tin tức"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Không có dữ liệu biểu đồ",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage(
      "Không có kết quả",
    ),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Xếp hạng"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Tìm kiếm"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm đồng xu...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Xu hướng"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "Danh sách theo dõi",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage("Ngừng chờ"),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Bạn có thể gửi lại. Giao dịch trước đó vẫn đang được kiểm tra.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Tiếp tục chờ",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Một lần chuyển trước đó từ địa chỉ này chưa được xác nhận và hiện chưa thể xác định kết quả, nên các lần chuyển mới đang bị chặn. Nếu bạn ngừng chờ, giao dịch đó vẫn nằm trong lịch sử ở trạng thái đang chờ và vẫn tiếp tục được kiểm tra. Cảnh báo: giao dịch đó vẫn có thể hoàn tất trên chuỗi, nên gửi lại có thể khiến bạn thanh toán hai lần. Hãy kiểm tra giao dịch trước đó trên trình khám phá khối trước.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Không rõ trạng thái giao dịch trước",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "Điểm không hoạt động của trình xác thực cao. Kiểm tra trạng thái nút của bạn để tránh bị phạt.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("Mở khóa N?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Hoạt động xác minh đám mây",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage("Cài đặt xác minh"),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Nhạc xác minh lý lịch",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Mặc định"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Tắt tiếng"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Khi xác minh nền được bật, nhạc sẽ phát ở chế độ nền. Nếu nhạc dừng, quá trình xác minh cũng sẽ dừng.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Cấp độ của bạn"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "Thiết lập cần một lượng nhỏ để trả phí gas.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "Bạn đã tham gia thành công Node nhóm trên N42Wallet. Chia sẻ liên kết để mời bạn bè, kích hoạt Node và bắt đầu xác minh!",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Chia sẻ cho bạn bè",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Tiếp tục"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "Tôi vừa thiết lập một node trên @N42Wallet và bắt đầu xác minh trên thiết bị di động! Hãy tham gia cùng tôi. Tương lai phi tập trung là di động!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("Khoáng sản"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("nút"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Mạng"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Chuyển đổi giữa testnet và mainnet để khai thác trên nền tảng đám mây.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "Có thể đổi thưởng sau 768 giây.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Các yêu cầu trước đó sẽ không được xử lý.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Trang chủ"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng hôm nay",
    ),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Vui lòng coi dữ liệu dưới đây như một khóa quan trọng. Chúng tôi khuyến nghị sao chép và sao lưu ngay đến một vị trí đáng tin cậy.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage(
      "Sao chép dữ liệu",
    ),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Không hoạt động"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage("Nhập thành công"),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "Dữ liệu mã hóa không được để trống!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu không được để trống!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Giải mã thất bại. Vui lòng kiểm tra mật khẩu có đúng không!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "Định dạng dữ liệu mã hóa không được hỗ trợ!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng hôm qua",
    ),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage("Dữ liệu mã hóa"),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage("Nhập tệp"),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập dữ liệu mã hóa.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage("Đang nhập..."),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Xác nhận"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "Đổi thưởng cần một chút thời gian, vui lòng đợi một lát!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng tích lũy hàng ngày và chỉ được gửi đến ví N của bạn khi đạt ~0.5 N.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage("Tổng phần thưởng"),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Giá trị đã đào"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage(
      "Chi tiết nhiệm vụ",
    ),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Tóm tắt"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Hoạt động"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Tổng giá trị được khai thác",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("Xác minh kể từ"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage("Số lần lợi nhuận"),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage(
      "Giá trị được xác minh",
    ),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage("Chọn gói"),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Thời gian mở khóa: Có thể mở khóa bất kỳ lúc nào",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng tối đa hàng năm",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage(
      "Phân phối phần thưởng",
    ),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage(
      "Giới hạn hàng ngày",
    ),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Tốc độ"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage("Gói xác minh"),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Chọn phương thức thanh toán",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage(
      "Phương thức thanh toán",
    ),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage(
      "Thanh toán bằng N",
    ),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage("Số dư ví"),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "Bạn không có đủ N cho giao dịch này",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "Bạn có chắc chắn muốn bỏ qua không?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "Bạn sẽ không nhận được bất kỳ phần thưởng xác minh nào cho đến khi bạn chọn 1 trong các gói.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Đã tắt"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("Phần thưởng"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Xem thêm"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage(
      "Trạng thái xác minh",
    ),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("Để mở khóa"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Bỏ qua"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("7 ngày qua"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng tích lũy",
    ),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Khóa N để bắt đầu nhận phần thưởng xác minh.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng đã nhận",
    ),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Nâng cao"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Nhập cuộc"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("chuyên nghiệp"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("NÚT ĐẦY ĐỦ"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("PHÚT/NGÀY"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("Node nâng cao"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Node nhập cuộc"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Node Pro"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 khối/ngày~70 phút",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("Ngày mở khóa"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 khối/ngày~15 phút",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "128 giây mỗi lần kiểm tra",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "Chuỗi thử nghiệm đang được nâng cấp và tạm thời không thể xác minh khối.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Không hoàn thành nhiệm vụ trong bốn ngày liên tiếp sẽ không có thu nhập và có nguy cơ bị phạt.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage("Điểm rủi ro"),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("Đổi thưởng"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Vui lòng lưu cặp khóa công khai và khóa riêng tư của người xác minh trước.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Xuất"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Thời gian xác minh hôm nay",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Số dư không đủ để chuyển.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage(
      "Danh sách người xác thực",
    ),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Nhập người xác thực",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "Người xác thực đã tồn tại",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Rủi ro thấp"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage(
      "Rủi ro trung bình",
    ),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng trong 7 ngày qua",
    ),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Rủi ro cao"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "Hợp đồng đang tải và không thể xác minh vào lúc này. Vui lòng đợi một lát!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage("Mẹo an toàn"),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage("Xác minh nền"),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Vui lòng giữ khóa riêng tư hoặc cụm từ khôi phục của bạn an toàn.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "Khóa riêng tư hoặc cụm từ khôi phục của bạn là thông tin xác thực duy nhất để truy cập tài sản ví của bạn.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Vui lòng lưu giữ ở nơi an toàn (giấy, trình quản lý mật khẩu, v.v.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "Không chụp ảnh màn hình, tải lên internet hoặc chia sẻ với bất kỳ ai.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Một khi bị mất hoặc lộ, tài sản ví của bạn không thể khôi phục được.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage("Xác nhận và lưu"),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Đặt mật khẩu và mã hóa",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập mật khẩu mã hóa",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập lại mật khẩu để đảm bảo chính xác",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Chi tiết Nút đầy đủ",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("ID Nút"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS Đã kết nối"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage(
      "WS Ngắt kết nối",
    ),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS Đang kết nối lại",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("Hết hạn"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Thời gian mở khóa:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Có thể mở khóa bất kỳ lúc nào",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage(
      "Không có tin tức nào",
    ),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Quay lại (An toàn)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Tiếp tục dù sao",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Trang web này đã được xác định là có khả năng độc hại. Nó có thể đang cố gắng đánh cắp tài sản tiền điện tử hoặc khóa riêng tư của bạn.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Cảnh báo Bảo mật",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "URL đáng ngờ:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage("Thêm giao dịch"),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage(
      "Chi phí trung bình",
    ),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Giá mua (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Cơ sở chi phí"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("số lượng"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Lưu"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "Lãi lỗ chưa thực hiện",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("Thay đổi 24h"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Tất cả tài sản",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Phân bổ tài sản",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage(
      "Người tăng nhiều nhất",
    ),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage(
      "Giảm nhiều nhất",
    ),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage("Động lực 24h"),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy nội dung nào",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Khác"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("Tổng"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage(
      "danh mục đầu tư",
    ),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("Tổng giá trị"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage("Thêm kết quả"),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Mua"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "Hủy và hoàn tiền",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Chỉ đóng"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Đã đóng, chờ kết quả",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Xác nhận kết quả",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu dự đoán",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Đang tạo…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Hạn chót"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "Số tiền phải lớn hơn 0",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Số dư không đủ",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Không đủ phần",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Kết quả không hợp lệ",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "Thị trường đã được thanh toán, hành động này không được phép",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Thị trường đã đóng, không thể giao dịch",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy thị trường",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Thị trường chưa giải quyết, không thể đổi",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Chỉ người tạo thị trường này mới có thể thực hiện hành động này",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "Cần ít nhất hai kết quả hợp lệ",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập câu hỏi",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Vượt trượt giá, vui lòng thử lại",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("Không"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Kết quả"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Chọn kết quả thắng để thanh toán (tiền chi theo kết quả)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("Đang xử lý…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Đăng"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Câu hỏi dự đoán, ví dụ: Ai thắng ván này?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Đã giải quyết"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Không giới hạn (đóng thủ công)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Có"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("Đã tải"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage("Mã mời"),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Đã mời"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage("Nút khai thác"),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng (N)",
    ),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Mở khóa bằng Touch ID hoặc Face ID để tiếp tục.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu sinh trắc học khi quay lại ứng dụng",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Tự khóa khi chạy nền",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Ví đã khóa",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Mở khóa",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Bảo mật trình duyệt và DApp",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Xem và thu hồi quyền truy cập của trang web",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "DApp đã kết nối",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Bật Touch ID hoặc Face ID trước để dùng các tùy chọn này.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Trạng thái bảo vệ",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Chặn các trang lừa đảo đã biết trong trình duyệt và DApp",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Chống lừa đảo",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage("Tắt"),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Bật"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Khai thác cổ điển (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Khai thác (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Xác minh trên thiết bị di động (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Giao diện khai thác",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Chia sẻ"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Giới thiệu"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "Giới thiệu bạn bè và nhận Token N!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage(
      "Bạn nhận được tới ",
    ),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N khi người được giới thiệu bắt đầu xác minh!",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("Giới thiệu qua"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Liên kết"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("mã"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage("Lỗi lấy giá coin."),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Bằng việc tiếp tục, bạn đồng ý với ",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage(
      "Điều khoản và Điều kiện.",
    ),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Hoàn tất"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Giao dịch hoán đổi của bạn sẽ được phân phối trong thời gian ngắn. Vui lòng kiên nhẫn.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Chi phí vận hành node: Xác minh nhóm 1-49 N Node cơ bản: 50 N Node cao cấp: 100 N Node Pro: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Hết hạn"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("Chưa thanh toán"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage(
      "Đang xác nhận thanh toán",
    ),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("Chờ phân phối"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage("Tóm tắt hoán đổi"),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Số dư mới"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Bạn trả"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Ngày"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Các giao dịch hoán đổi có thể xem trên các trình duyệt chuỗi liên quan (Etherscan, BscScan, TRONSCAN và của chúng tôi).",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("Hoán đổi sang N"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Hoán đổi"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("Bạn nhận"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("Xem trước hoán đổi"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Thử lại"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage("Màu nhấn"),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Đặt lại về mặc định",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Chế độ hiển thị"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Phong cách"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage("tùy chỉnh"),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Bất kỳ ai cũng có thể tạo token, bao gồm cả việc tạo phiên bản giả của token hiện có. Luôn nghiên cứu token trước khi nhập.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Token"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("Tìm kiếm token"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage("Tên chuỗi"),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage("Ký hiệu chuỗi"),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("ID chuỗi"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("Số thập phân"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Thêm chuỗi tùy chỉnh",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0~18 đơn vị"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("Thêm token"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage("Lỗi định dạng!"),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("Nhập token"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Tất cả mạng"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage("Token tùy chỉnh"),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage("Địa chỉ token"),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("Ký hiệu token"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage(
      "Số thập phân token",
    ),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("Nhập"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "ID Chuỗi này đã được sử dụng bởi mạng khác.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Thận trọng"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Rủi ro cao"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("An toàn"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "Chưa xác nhận",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Chưa có xác nhận từ chuỗi và kết quả chưa rõ. Giao dịch vẫn đang được kiểm tra và vẫn có thể hoàn tất. Hãy kiểm tra trên trình khám phá khối trước khi gửi lại.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 không khả dụng trên chuỗi này",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Bảo mật tài khoản",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Thời gian kích hoạt",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Mạng độc hại có thể hiển thị số dư giả và ghi lại hoạt động của bạn. Chỉ thêm mạng bạn tin cậy.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ hoặc tên ENS",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Các hợp đồng này chưa được cấp quyền.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể kiểm tra quyền trên mạng này.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("Thu hồi"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra quyền sử dụng token bạn đã cấp cho các hợp đồng DEX, bộ tổng hợp và sàn NFT phổ biến.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Quyền sử dụng token",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Không giới hạn",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Phê duyệt thất bại",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Các cài đặt này chỉ ảnh hưởng đến cách hiển thị trong ví này. Ẩn không thu hồi phê duyệt hay thay đổi số dư. Cách ly còn chặn mở tài sản này từ danh sách ví. Tương tác DApp không bị chặn.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Cài đặt hiển thị tài sản",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Chỉ là lựa chọn cục bộ. Số dư và phê duyệt on-chain không thay đổi.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Tài sản đã ẩn và cần xem xét",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage(
      "Ẩn khỏi danh sách",
    ),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "Đánh dấu cần xem xét",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "Bạn đã đánh dấu cần xem xét. Nhấn giữ để xem xét hoặc khôi phục.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "Cách ly khỏi danh sách",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("Khôi phục"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Khôi phục hiển thị bình thường",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể khôi phục hiển thị tài sản.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể lưu tùy chọn hiển thị tài sản.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage("Đã ẩn"),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "Đã cách ly",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "Ví này không lưu cụm từ khôi phục.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tạo thao tác",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "Chuyển NFT hàng loạt",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Vay"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("APR vay"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Đã gửi lệnh vay",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Cần nhập calldata",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Cấu hình chuỗi không hợp lệ",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Thiếu cấu hình chuỗi gốc",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "Xóa dữ liệu trang web đã lưu trong bộ nhớ đệm của trình duyệt? Các trang web có thể yêu cầu bạn đăng nhập lại.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Xóa các tìm kiếm gần đây?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "Đóng tất cả thẻ?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage("Sao chép mẫu"),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Bắt buộc — địa chỉ EVM (0x + 40 ký tự hex)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Bắt buộc — số thập phân (vd: 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Cột"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Ví dụ"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "Tùy chọn — nhãn hoặc ghi chú",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Các dòng trống sẽ bị bỏ qua",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "Các dòng bắt đầu bằng # là chú thích và sẽ bị bỏ qua",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ trùng lặp sẽ được đánh dấu",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "Hàng tiêu đề (address,amount,memo) là tùy chọn — tự động nhận diện",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Quy tắc"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Dữ liệu"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "Xóa dấu trang này?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "Xóa bản ghi giao dịch này?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "Xóa khóa trình xác thực này khỏi thiết bị? Hãy đảm bảo bạn đã sao lưu.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập số tiền",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Xác thực thao tác ví Falcon",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu sao lưu (tối thiểu 12 ký tự)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Bản sao lưu mã hóa cần khôi phục",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Đã xác minh bản sao lưu mã hóa",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Xác nhận chữ ký ngoại tuyến"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Xác nhận giao dịch Falcon",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Sao chép kết quả",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Tạo tài khoản Falcon",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Xuất bản sao lưu đã mã hóa",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Thư viện gốc Falcon không khả dụng",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Mạng này chưa bật giao dịch Falcon-512. Có thể ký ngoại tuyến.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Chỉ dùng mạng hỗ trợ rõ ràng giao dịch Falcon-512. Kiểm tra RPC và bản sao lưu trước khi nạp tiền. Khóa Falcon cần bản sao lưu mã hóa riêng; cụm từ khôi phục EVM không thể khôi phục chúng. Nếu chưa rõ kết quả gửi, hãy tra cứu trạng thái trước khi thanh toán tiếp.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "Thao tác thất bại. Kiểm tra dữ liệu nhập, mật khẩu sao lưu và xác thực thiết bị. Nếu đã thử gửi, hãy tra cứu giao dịch trước đó trước khi thử lại.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "Chủ sở hữu ví đã thay đổi",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Tra cứu lần gửi trước",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Hãy tra cứu giao dịch đã gửi trước đó trước khi thanh toán tiếp.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Khôi phục tài khoản Falcon",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "Xem lại và gửi",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "Xem lại và ký ngoại tuyến",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "Ký và gửi",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Xác minh bản sao lưu đã lưu",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Vui lòng bật Bluetooth trong cài đặt thiết bị để kết nối ví phần cứng.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth đã tắt",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Vui lòng cấp quyền Bluetooth để tìm ví phần cứng.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Cần quyền Bluetooth",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Thiết bị Ledger",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy thiết bị",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage("Quét lại"),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Đã tìm xong",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Đang tìm thiết bị...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage("Dừng quét"),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "Không thể bắt đầu giao dịch mua",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "Phê duyệt đăng nhập bằng danh tính N42 của bạn?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Đã phê duyệt. Hãy quay lại thiết bị kia.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Liên kết"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "Liên kết ví này với danh tính N42 của bạn?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Liên kết ví",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Liên kết ví",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Đã liên kết ví. Hãy quay lại thiết bị kia.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tải yêu cầu này.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu đăng nhập",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("Yêu cầu"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage("Máy chủ"),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "Ký thất bại. Vui lòng thử lại.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("Đăng nhập"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "Loại yêu cầu này không khớp với mã đã quét.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Hãy mở khóa ví, sau đó mở lại yêu cầu này.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu này trỏ đến máy chủ không đáng tin cậy và đã bị chặn.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "Ví đang dùng đã thay đổi. Hãy mở lại yêu cầu này.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Số tiền không hợp lệ",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Cấu hình coin không hợp lệ",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Mã hash giao dịch không hợp lệ",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Biên nhận giao dịch không hợp lệ",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Cho vay"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Giới hạn"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Làm đẹp & bộ lọc",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Khôi phục ảnh gốc",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Làm sáng"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Nhấn Làm mới để tải phòng live",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Xem phòng live",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Không đủ xu. Hãy nạp thêm trước.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage(
      "Đang kết nối…",
    ),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage(
      "Chưa có phòng live",
    ),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Kết thúc live"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "Kết thúc buổi live này? Người xem sẽ bị ngắt kết nối.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Vào"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Bộ lọc"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Lạnh"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage("Đen trắng"),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage(
      "Tự nhiên",
    ),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage("Gốc"),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Rực rỡ"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("Ấm"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Quà"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Cạn ly"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Vương miện"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage(
      "Kim cương",
    ),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Tên lửa"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Hoa hồng"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Nhấn giữ để xem ảnh gốc",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("Thích"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Danh sách live"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Tắt tiếng"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Tạm dừng hình",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Cần quyền truy cập camera và micrô để phát live",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Tiếp tục hình",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép ID phòng",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Hồng hào"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Nói gì đó…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage("Tặng quà"),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Làm mịn"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage("Phát live"),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage(
      "Đang bắt đầu…",
    ),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Đổi camera",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Nạp"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage("Tắt đèn"),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage("Bật đèn"),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Hãy chuyển sang camera sau có hỗ trợ đèn",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage("Bật tiếng"),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "Video không khả dụng. Các tính năng live khác vẫn hoạt động.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "Đang chờ hình…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Vị thế mua"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Thị trường"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Phương thức"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage(
      "Số dư tối thiểu",
    ),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "Không hỗ trợ chuyển NFT",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "Không có thị trường nào",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "Không có dữ liệu xu hướng",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy tài khoản ví cho chuỗi này",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Số điện thoại"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Chọn tệp"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage("Chờ kết quả"),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "Nhận hoàn tiền",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Đã đóng"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Nhận tiền thắng",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage(
      "Công bố kết quả",
    ),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Tra cứu biên nhận thất bại",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "Tài sản này sẽ không còn hiển thị trong ví. Tài sản on-chain của bạn không bị ảnh hưởng.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Xóa tìm kiếm gần đây này?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "Không thể xác minh khối genesis của RPC. Mạng chưa được thêm.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "Chưa cấu hình URL RPC",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage("Tìm kiếm coin"),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Tìm kiếm thất bại",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Bán"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Gửi thất bại. Vui lòng thử lại.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Vị thế bán"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "Cấu hình ký của ví đã thay đổi",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "Khóa ký không khớp với địa chỉ người gửi",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ này giống với một người nhận gần đây nhưng khác.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Nguồn: lịch sử gửi trên thiết bị, vừa kiểm tra. Đây là cảnh báo tương đồng, không phải bằng chứng lừa đảo.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Kiểm tra toàn bộ địa chỉ người nhận",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Cung cấp"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("APY cung cấp"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Đã gửi lệnh cung cấp",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Token đã chọn"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Đã thêm thành công",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Đã tồn tại",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ hợp đồng token không hợp lệ",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "Cần nhập địa chỉ hợp đồng token",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Tắt"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "Thiết lập đã lưu sẽ bị xóa. Bạn cần thiết lập lại để bật lại.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "Tắt xác minh này?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy giao dịch",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Không xác định"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Cập nhật email tài khoản",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Thời gian hoạt động"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "Thông tin token trên trang web khác với thông tin trong hợp đồng. Các giá trị hiển thị được đọc từ hợp đồng.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("Trạng thái WS"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Cho vay Aave V3",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage(
      "Email tài khoản",
    ),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Việc thêm tài sản này yêu cầu phí mạng. Nhấn Thêm để tiếp tục.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Hỏi về số dư, danh mục đầu tư, phí gas",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Quay lại mã"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage(
      "Quay lại địa chỉ email",
    ),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Tạo & Lưu sao lưu",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy ví nào trong tệp sao lưu",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Tệp sao lưu của bạn được mã hóa bằng AES-256 + PBKDF2. Chỉ có mật khẩu đúng mới khôi phục được.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập mật khẩu sao lưu",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Xuất sao lưu đám mây",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tạo bản sao lưu. Vui lòng thử lại.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("Tệp sao lưu"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "Không thể truy cập tệp đã chọn",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Nhập sao lưu đám mây",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể khôi phục bản sao lưu. Vui lòng kiểm tra mật khẩu và tập tin sao lưu, rồi thử lại.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Nhập Ví",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "Không phải tệp sao lưu Ví N42Wallet hợp lệ",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "Chưa chọn tệp",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "Không có ví hợp lệ nào được chọn để sao lưu",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu sao lưu",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Đặt mật khẩu sao lưu mạnh (tối thiểu 8 ký tự)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu phải có ít nhất 8 ký tự",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Nhập lại mật khẩu sao lưu",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "Khôi phục ví của bạn từ tệp sao lưu được mã hóa lưu trữ trên iCloud Drive hoặc Google Drive.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "Không thể khôi phục bất kỳ ví nào từ tệp sao lưu này",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Nhập mật khẩu đã dùng khi tạo tệp sao lưu",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Vui lòng chọn tệp sao lưu trước",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Vui lòng chọn ít nhất một ví để sao lưu",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Chọn ví để sao lưu",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "Sao lưu Ví N42Wallet",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Tệp sao lưu này chứa khóa riêng tư / cụm từ khôi phục, mật khẩu ví và cài đặt ví. Hãy giữ an toàn tệp sao lưu và mật khẩu. Không bao giờ chia sẻ chúng với ai.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "Mua N thông qua giao thức N42",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage(
      "Dữ liệu lời gọi (hex)",
    ),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "Cần cấp quyền máy ảnh để quét mã.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage("Hủy lệnh"),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage("Thay đổi email"),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Đang kiểm tra phê duyệt...",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage(
      "Bàn phím tạm thời trống",
    ),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tải danh sách tiền tệ. Vui lòng thử lại.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Xác nhận mật khẩu",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Xác nhận cập nhật",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Thông tin hợp đồng",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage("Tạo ví"),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy dòng dữ liệu (chỉ phát hiện tiêu đề).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy dữ liệu sau khi loại bỏ phần chú thích.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage("Thẻ tùy chỉnh..."),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage("Nhãn đích"),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Hoán đổi token qua Uniswap / 1inch / Jupiter",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Đã chấp nhận mã xác minh",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Đã gửi yêu cầu mã xác minh",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tải giá gia hạn ENS. Vui lòng thử lại.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "Gia hạn ENS thất bại. Vui lòng thử lại.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage("Giá vào lệnh"),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Hết hạn trong:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage(
      "Sợ hãi & Tham lam",
    ),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể mở trình chọn tập tin. Vui lòng thử lại.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể đọc tập tin đã chọn. Vui lòng thử lại.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Tự do"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Dự báo phí Gas cho khối tiếp theo",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập địa chỉ email hợp lệ",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Vấn đề:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Đã ghép nối Keystone thành công",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage("Lệnh giới hạn"),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Giá giới hạn"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Giá thanh lý",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage(
      "Tỷ lệ sử dụng",
    ),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Ghi chú"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("Mempool"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Tin nhắn"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Ví từ cụm từ khôi phục",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Đăng nhập bằng tài khoản mạng xã hội để tạo ví MPC an toàn. Khóa riêng tư của bạn sẽ được chia thành các phần mã hóa — không cần lưu trữ Phrases Khôi phục.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "Không cần Phrases Khôi phục",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "Được hỗ trợ bởi MPC-TSS. Khóa của bạn được chia thành 3 phần mã hóa, phân bố trên thiết bị của bạn, máy chủ của chúng tôi và bản sao lưu khôi phục.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage("Địa chỉ email mới"),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "Không có địa chỉ email nào được lưu tạm trên thiết bị này",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage(
      "Chưa có tiền tệ nào",
    ),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("Không có DApp"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Không có lệnh giới hạn",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage("Không có lệnh mở"),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Không có vị thế mở",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage("Chưa có ví nào"),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("Tùy chọn"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "Hủy lệnh thất bại",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage("Lệnh đã hủy"),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Tạo lệnh thất bại",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Lệnh giới hạn đã được tạo",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("Đã thực hiện"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Đặt lệnh giới hạn",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage(
      "Đã kích hoạt",
    ),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể tải lệnh giới hạn",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Mật khẩu không khớp",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Dán liên kết kết nối",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "Đang chờ (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Token phổ biến",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Kích thước"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Ví từ khóa riêng",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Chỉ đọc"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("Mã phòng"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "Lưu thất bại. Vui lòng thử lại.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Gửi mã"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "Đang gửi yêu cầu...",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage(
      "Chọn chế độ hoán đổi",
    ),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Thẻ"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Mẫu đã sao chép",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Hợp đồng Token (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Đang tra cứu thông tin token...",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Không tìm thấy token trong danh sách — điền mã và số chữ số thập phân thủ công",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể xóa giao dịch. Vui lòng thử lại.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "Không thể lưu giao dịch. Vui lòng thử lại.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage(
      "Trạng thái không xác định",
    ),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Cập nhật"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage(
      "Cập nhật địa chỉ email",
    ),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Vấn đề xác thực",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Mã xác minh",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("Xác minh mã"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Xem dữ liệu thị trường",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("Khối lượng 24h"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("AI Ví"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Tạo hoặc nhập ví để bắt đầu",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Tải ví thất bại",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Đang tải ví...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Để sau"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "Số dư không thể làm mới",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Tổng giá trị",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Giá"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "Ví HD · Cụm từ ghi nhớ",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Chuỗi đơn · Đã nhập",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage("Ghim token"),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Giá đã lưu",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Cập nhật ngay lúc này",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Giá một phần",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Giá không khả dụng",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ người nhận",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Địa chỉ người gửi",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage("Tăng dần"),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage(
      "Giảm dần",
    ),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Chưa sắp xếp"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage(
      "Bỏ ghim token",
    ),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Mất kết nối. Vui lòng kết nối lại.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "DApp đã ngắt kết nối",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage("Ngắt tất cả"),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Ngắt kết nối khỏi tất cả DApp?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "Ngắt kết nối khỏi DApp này?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Không có kết nối hoạt động",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Quét mã QR để kết nối với DApp",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "Yêu cầu kết nối đã hết thời gian",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "Phiên đã hết hạn",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("DApp đã kết nối"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Thường bắt buộc khi gửi đến sàn giao dịch",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(Tùy chọn)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Liên kết",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage(
      "Thông báo quan trọng",
    ),
    "login_email": MessageLookupByLibrary.simpleMessage("E-mail"),
    "login_password": MessageLookupByLibrary.simpleMessage("Mật khẩu"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage(
      "Đang xác minh khối",
    ),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Tất cả"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage("Cần chú ý"),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Tự động (khuyên dùng)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage(
      "Thời gian xác minh trung bình",
    ),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "Đã tạm dừng khi chạy nền",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage("Hàm băm khối"),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Khối đã có chứng nhận",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Đã chứng nhận",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("Chọn nút"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage("Đang kết nối"),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Kết nối bị gián đoạn",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Đã sao chép hàm băm khối",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Sao chép hàm băm khối",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage("Thời gian phiên"),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Bắt đầu khai thác để xem các khối đã xác minh và chứng nhận của bạn.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Khối đầu tiên của bạn bắt đầu từ đây",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Vấn đề được báo cáo gần nhất",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage("Xác minh thất bại"),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Không có khối nào khớp với bộ lọc này.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "Trên iOS, việc xác minh tạm dừng khi chạy nền và tiếp tục khi bạn quay lại. Chỉ tính thời gian hoạt động.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage(
      "Thời gian xác minh",
    ),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Hiển thị thêm khối",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("Nút xác minh"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Kết nối với một nút để bắt đầu xác minh khối.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage("Tạm dừng khai thác"),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Tạm dừng khai thác để thay đổi nút.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage(
      "Đã tạm dừng khai thác",
    ),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "Đang chờ chứng nhận",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("Sẵn sàng khai thác"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage(
      "Gốc biên nhận",
    ),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage(
      "Khối gần đây",
    ),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Hoạt động mới quan sát được trong phiên này",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Đang kích hoạt thiết bị",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "Quá trình khai thác sẽ tự động kết nối lại.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage(
      "Đang kết nối lại",
    ),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage(
      "Phần thưởng khai thác",
    ),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "Chưa có dữ liệu phần thưởng đã xác nhận.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Nút này báo cáo việc xác minh khối và chứng nhận nhưng không cung cấp số tiền thưởng. Số khối đã xác minh không phải số dư thu nhập.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Chưa được báo cáo",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Lưu nút"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "Không thể lưu nút. Vui lòng thử lại.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage(
      "Cài đặt khai thác",
    ),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage(
      "Thiết lập khai thác",
    ),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Bên ký chứng nhận",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Bắt đầu khai thác"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Chọn một nút khác rồi thử lại.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Tỷ lệ xác minh thành công",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Thời điểm ghi nhận"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Khai thác"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "Giao dịch",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage(
      "Chưa có chứng nhận",
    ),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage(
      "Khối đã xác minh",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Tiếp theo"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Chỉnh sửa hồ sơ",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Chụp ảnh"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Vui lòng nhập địa chỉ",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Thiết bị này hạn chế hoạt động nền của ứng dụng, do đó bạn có thể bỏ lỡ tin nhắn trò chuyện và thông báo chuyển tiền khi ứng dụng ở chế độ nền hoặc đã đóng.\n\nNhấn vào \"Đi tới Cài đặt\" để cho phép hoạt động nền, sau đó bật Tự động khởi động cho ứng dụng này.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Giao hàng nền có thể bị giới hạn",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "Không nhắc lại",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage("Để sau"),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Đến Cài đặt",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Thông báo đẩy bị tắt. Bạn có thể bỏ lỡ tin nhắn trò chuyện và cảnh báo chuyển khoản.\n\nVui lòng bật thông báo cho ứng dụng này trong cài đặt hệ thống.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Thông báo bị tắt",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage("Nhập lại mật khẩu"),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Chọn mật khẩu (8~18 ký tự)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Xác nhận mật khẩu",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("Về ứng dụng"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Bảo mật"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("Giao dịch"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Ngôn ngữ"),
    "search": MessageLookupByLibrary.simpleMessage("Tìm kiếm"),
    "verification": MessageLookupByLibrary.simpleMessage("xác minh"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Nếu tôi mất cụm từ bí mật, tiền của tôi sẽ bị mất vĩnh viễn.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Nếu tôi tiết lộ hoặc chia sẻ cụm từ khôi phục cho bất kỳ ai, tiền của tôi có thể bị đánh cắp.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "Tôi có trách nhiệm giữ an toàn cụm từ khôi phục của mình.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage(
      "Cụm từ khôi phục không đúng.",
    ),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "Nhập cụm từ khôi phục cho ví bạn muốn nhập.",
    ),
  };
}
