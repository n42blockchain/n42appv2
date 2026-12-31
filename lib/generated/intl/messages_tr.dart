// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a tr locale. All the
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
  String get localeName => 'tr';

  static String m0(deviceName, os) =>
      "Hesabınıza ${deviceName} (${os}) üzerinden giriş yapıldı. Bu siz değilseniz, şifrenizi değiştirmenizi öneririz.";

  static String m1(price) => "Güncel fiyat: \$${price}";

  static String m2(symbol) => "Fiyat Uyarısı · ${symbol}";

  static String m3(s) => "${s}\'larda yeniden gönder";

  static String m4(message) => "Satın alma başarısız: ${message}";

  static String m5(productId) => "Satın alma başarılı: ${productId}";

  static String m6(productId) => "Geri yüklendi: ${productId}";

  static String m7(value) => "${value} değerinden büyük miktar.";

  static String m8(value) => "Bu cüzdan zaten mevcut, cüzdan adı \"${value}\"";

  static String m9(value) => "${value} değerinden fazla bir miktar girin.";

  static String m10(value) => "${value}. satırda yinelenen adres";

  static String m11(value) =>
      "Yetersiz bakiye: toplam tutar kullanılabilir ${value}\'yu aşacaktır";

  static String m12(value) => "${value}. satırda geçersiz adres";

  static String m13(value) => "${value}. satırda geçersiz miktar";

  static String m14(value) => "Maksimum ${value} alıcı";

  static String m15(token) => "Devam etmek için ${token}\'yu onaylayın";

  static String m16(impact) =>
      "Yüksek fiyat etkisi (${impact})! Dikkatli ilerleyin.";

  static String m17(secs) => "Teklifin süresi ${secs}s içinde doluyor";

  static String m18(value) => "APY% ${value}\'ya kadar kazanın";

  static String m19(value) => "Her ${value} saniyede bir otomatik yenile";

  static String m20(address) => "Hesap ${address} eklendi";

  static String m21(address, network) =>
      "Bu donanım cüzdanı hesabını takip etmek istiyor musunuz?\n\nAdres: ${address}\nAğ: ${network}";

  static String m22(app) => "Mevcut uygulama: ${app}";

  static String m23(days) => "${days} gün önce";

  static String m24(value) => "Hesap içe aktarılamadı: ${value}";

  static String m25(date) => "Son bağlantı: ${date}";

  static String m26(app) =>
      "Ledger\'ınızda ${app} uygulamasının açık olduğundan emin olun";

  static String m27(name) =>
      "\"${name}\" dosyasını kayıtlı cihazlardan kaldırmak istediğinizden emin misiniz?";

  static String m28(value) => "${value} puan kazan";

  static String m29(amount, symbol, network) =>
      "${network} üzerinde ${amount} ${symbol} talep et";

  static String m30(value) =>
      "Özel ağ ${value} kaldırılsın mı? Bu ağdaki bakiyeler artık gösterilmeyecek. Zincir üzerindeki varlıklarınız etkilenmez.";

  static String m31(max) =>
      "Not çok uzun. En fazla ${max} bayt kullanılabilir (bir Çince karakter 3 bayttır).";

  static String m32(value) => "Tahmini gaz: ~${value} birimleri";

  static String m33(reason) => "Sebep: ${reason}";

  static String m34(value) => "${value}d bağı çözüldü";

  static String m35(value) => "${value} gün kaldı";

  static String m36(value) =>
      "Stake kaldırmak ${value} gün sürer. Bu süre zarfında jetonlarınız kilitlenecektir.";

  static String m37(value) => "Yeterli \"${value}\" bakiyeniz yok";

  static String m38(value) => "\"${value}\" hesabı alınamadı";

  static String m39(value) => "İlk transfer için minimum ${value} XRP";

  static String m40(count) => "Ekle (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: '1 yeni jeton algılandı', other: '${count} yeni tokenlar tespit edildi')} — incelemek için dokunun";

  static String m42(symbol, amount) =>
      "${symbol} göndermek için bu cüzdanda ağ ücretlerini karşılayacak en az ${amount} TON olmalıdır. Kullanılmayan TON iade edilir.";

  static String m43(value) => "${value} zinciri eklenmedi.";

  static String m44(value) =>
      "${value} için tamamlanmamış işlemler var, lütfen daha sonra tekrar deneyin.";

  static String m45(value) => "${value} için adres bulunamadı.";

  static String m46(value) => "${value} bakiyesi yetersiz.";

  static String m47(value, value1) =>
      "Her XRP hesabı, harcanamayan temel olarak ${value} XRP (${value1} damla) ayırmalıdır.";

  static String m48(value, value1) =>
      "Hesabın sahip olduğu her nesne için ${value} XRP (${value1} damla) rezerve eklenir.";

  static String m49(value, value1) =>
      "Bu hesap ${value} nesneye sahip, yani ek ${value1} XRP ayrılmış.";

  static String m50(message) => "Odaya girilemedi\n${message}";

  static String m51(value) => "Yanlış desen, ${value} deneme kaldı";

  static String m52(value) => "Yanlış desen, ${value} deneme kaldı";

  static String m53(value) =>
      "Başarıyla bir ${value} kurdunuz ve N42Wallet ile doğrulamaya başlayacaksınız!";

  static String m54(value) =>
      "@N42Wallet\'ta ${value} grubuma katılarak bir Layer 1 zincirinin erken madencisi olun ve telefonunuzda kripto kazanın!";

  static String m55(value, value1) =>
      "${value1} tarihine kadar bir düğüm çalıştırmak için ${value} N\'yi kilitlemek istediğinizden emin misiniz?";

  static String m56(value) => "İçe aktarma başarısız:${value}";

  static String m57(value) =>
      "Ödül kazanmak için en az ${value} staking bakiyesi gereklidir.";

  static String m58(value, value1) =>
      "Her ${value1} blok kazıldığında ${value} N";

  static String m59(value) => "${value} karakter olmalı";

  static String m60(symbol) => "Tutar (${symbol})";

  static String m61(amount, symbol) => "Bakiye: ${amount} ${symbol}";

  static String m62(label) =>
      "“${label}” kazanan ilan edilip ödensin mi? Geri alınamaz.";

  static String m63(n) => "${n} dk";

  static String m64(n) => "Sonuç ${n}";

  static String m65(label, pct) => "${label} kazanır (${pct}%)";

  static String m66(shares, avg, after) =>
      "Tahmini ${shares} pay · ort ${avg}% · sonra ${after}%";

  static String m67(reason) => "Kullanım başarısız: ${reason}";

  static String m68(label) => "Sonuç: ${label}";

  static String m69(n) => "Sat ${n}";

  static String m70(value) => "${value} Yetersiz Bakiye.";

  static String m71(value) => "${value} geliyor...";

  static String m72(value) =>
      "Uygulama içinde takas edilen ${value}, kısa süre içinde cüzdanınıza dağıtılacak ve bu işlemle satılamaz. Düğüm çalıştırmak için kullanılabilir.";

  static String m73(value) => "Maksimum ${value} karakter";

  static String m74(value) =>
      "${value} zinciri uygulama tarafından zaten destekleniyor!";

  static String m75(value) =>
      "${value} zinciri uygulama tarafından zaten destekleniyor, eklemek istiyor musunuz?";

  static String m76(value) => "${value} adres test bağlantısı başarısız!";

  static String m77(value) =>
      "RPC, girdiğiniz değerle eşleşmeyen ${value} Chain ID değerini bildiriyor.";

  static String m78(address, asset) =>
      "Alıcı adresi ${address}, ${asset} varlığına katılım (opt-in) sağlamadığı için bunu alamaz.";

  static String m79(spender, token) =>
      "${spender} için ${token} harcama izni kaldırılsın mı? Bir işlem gönderilir ve ağ ücreti ödenir.";

  static String m80(action) => "${action} için onay ver";

  static String m81(name) => "${name} · Varlık görünüm ayarları";

  static String m82(index) => "İşlem #${index}: geçersiz adres veya tutar";

  static String m83(amount, count) =>
      "Bu cüzdanın diğer ${count} adresinde ${amount} BTC var. Bunlar başka bir uygulamanın oluşturduğu para üstü adresleri olabilir. Bu uygulama yalnızca ilk adresi yönetir.";

  static String m84(action) => "${action} işlemini onayla";

  static String m85(key) => "Açık anahtar: ${key}";

  static String m86(count) => "${count} cihaz bulundu";

  static String m87(name) => "${name} filtresi";

  static String m88(name, gift) => "${name}, ${gift} gönderdi";

  static String m89(reason) => "Yüklenemedi: ${reason}";

  static String m90(name) => "${name} katıldı";

  static String m91(count) => "${count} izleyici";

  static String m92(value) => "${value} için üst zincir eksik";

  static String m93(time) => "${time} içinde kapanıyor";

  static String m94(shares) => "Elde: ${shares}";

  static String m95(amount, symbol) => "Hacim ${amount} ${symbol}";

  static String m96(name) => "${name} kaldırılsın mı?";

  static String m97(host) =>
      "Uluslararasılaştırılmış RPC ana makine adı: ${host}\\nBu ad başka bir hizmete benzeyebilir. ASCII ana makine adını ayrıca doğrulayın.";

  static String m98(amount, symbol, protocol) =>
      "${amount} ${symbol}, ${protocol} ile stake edilsin mi? Bu işlem cüzdanınızdan zincir üstü bir işlem gönderir.";

  static String m99(name, decimals) => "${name} · ${decimals} ondalık basamak";

  static String m100(asset, contract, address) =>
      "Varlık ${asset} (${contract}), hesap ${address} ekleme yapılmadı.";

  static String m101(imported, skipped) =>
      "Cüzdanlar içe aktarıldı: ${imported}. Atlananlar: ${skipped}.";

  static String m102(value) => "Bakiye: ${value}";

  static String m103(value) => "Temel Ücret: ${value} Gwei";

  static String m104(value) =>
      "${value} saniye içinde panoya otomatik temizlenir";

  static String m105(value) => "${value} satırında eksik alanlar var";

  static String m106(value) => "${value}g";

  static String m107(value) => "${value} cihazına bağlandı";

  static String m108(value) => "Gas: ${value}";

  static String m109(value) => "${value}sa";

  static String m110(value) => "Geçerli alıcılar içe aktarıldı (${value})";

  static String m111(quote, base) => "Limit Fiyatı (${quote} başına ${base})";

  static String m112(value) => "Limit ${value}";

  static String m113(value) => "Piyasalar (${value})";

  static String m114(value) => "Minimum bakiye: ${value}";

  static String m115(value) => "Siparişler (${value})";

  static String m116(value) => "Pozisyonlar (${value})";

  static String m117(value) => "Alıcılar: ${value}";

  static String m118(value) => "Token bulundu: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "İşlem: ${value}";

  static String m121(valid, issues) =>
      "Geçerli: ${valid}. Sorunlar: ${issues}.";

  static String m122(value) => "… ve ${value} daha fazla sorun";

  static String m123(volume, interest) => "Hacim: ${volume} · OI: ${interest}";

  static String m124(value) => "Cüzdan ${value}";

  static String m125(value) => "${value} saat önce güncellendi";

  static String m126(value) => "${value} dakika önce güncellendi";

  static String m127(number) => "Blok #${number}";

  static String m128(index) => "Cihaz ${index}";

  static String m129(value) => "${value} ms";

  static String m130(count) => "${count} işlem";

  static String m131(value) => "0~${value} karakter";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Düzenle"),
    "Verification": MessageLookupByLibrary.simpleMessage("Doğrulama"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Adres Bilgisi",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Başarıyla kopyalandı"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Adresi Kopyala"),
    "descO": MessageLookupByLibrary.simpleMessage("Açıklama(İsteğe bağlı)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Şifre Değiştir",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Anladım"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Yeni Cihaz Girişi",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Farklı bir RPC sunucusuyla doğrulayın.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "İmzalı transferi yayınla",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Yeni sınama (5 dk)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Ağ desteğini kontrol et",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce kullanıldı. Kayıt silindi. Yeniden ödemeden önce kontrol edin.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Kanıt veya imza geçersiz ya da süresi dolmuş",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Yalnızca Falcon etkin N42 kullanın. Diğer ağlarda fonlar kaybolabilir. personal_sign, EIP-712 ve permit desteklenmez.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage(
      "Adres sahipliği kanıtı",
    ),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Aynı imzalı işlemi tekrar gönder",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Sınamayı imzala",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage("İmza doğrulandı"),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Adres kanıtını doğrula",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "İmzalı transferi doğrula",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Dosya"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Türetme yolu ekle",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Temizle"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage(
      "Aramayı temizle",
    ),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Metni temizle"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Kapat"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage(
      "Anahtarı dışa aktar",
    ),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Fener"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("İleri"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Koleksiyona göre grupla",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage(
      "Şifreyi gizle",
    ),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Yeni sekme"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Önceki"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage(
      "Tokenların yerini değiştir",
    ),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "En alta kaydır",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "En üste kaydır",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Şifreyi göster",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Durdur"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage(
      "Yönü değiştir",
    ),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Sekmeler"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Kaydedilmiş bakiye · yenileme başarısız oldu",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Bilinen bakiye",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Sadece ana ağ bakiyeleri. Eksik veya başarısız ağ sorguları sıfır olarak sayılmaz.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Ağa göre bakiyeler",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "Bu ağ için etkin ana ağ hesabı yok",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Bakiye yüklenemedi",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage("Ağı aç"),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Bu varlık seçilen cüzdan için artık mevcut değil. Varlık seçmek için cüzdana dönün.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Yukarıya Çıkıyor ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Aşağıya Düşer ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Fiyat geldiğinde beni uyar",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage(
      "Bu uyarıyı etkinleştir",
    ),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Lütfen 0\'dan büyük geçerli bir fiyat girin",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Kaldır"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Uyarı Ayarla"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Hedef fiyat (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage("Uyarıyı Güncelle"),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "Tokenlar yalnızca aynı ağ içinde gönderilebilir. Diğer ağlardan gönderim kayba neden olabilir.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage(
      "Almak için tarayın",
    ),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Bu akıllı hesabın zincir üzerindeki etkinliğini görüntülemek için blok keşif aracını açın.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Sürüm, web sitesi ve destek",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "İşlem geçmişi yüklenemedi.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Cüzdanlarınızda yer alan yerel işlem geçmişi. En son etkinliği senkronize etmek için bir varlık açın.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("Hepsi"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Harcama izni için",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Token sözleşmesi",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage("Toplu transfer"),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Birden fazla alıcıya gönderin veya CSV içeri aktarın",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Biyometrik kimlik doğrulama",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Yüz Tanıma / Parmak İzi Ayarları",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Oturumları yönetin; bağlantıyı kesmek token onaylarını iptal etmez.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage(
      "Görüntüleme kuru",
    ),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "Portföy değerleri şu anda ABD Doları cinsinden gösterilmektedir.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "DeFi pozisyonları yüklenemedi. Tekrar denemek için dokunun.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "DeFi pozisyonları yükleniyor…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "DeFi pozisyonları",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Uygulama görüntü dili",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Şifrelenmiş bir cüzdan yedeklemesi dışa aktarın",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Mevcut fonlama oranı",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage("Gas izleyici"),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Ağ ücretleri ve fiyat uyarıları",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage("Donanım cüzdanı"),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage(
      "Daha fazla yükle",
    ),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Ana ağ"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Cüzdanınız ve tercihlerinizin yönetimi",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Cüzdan oluşturun, içeri aktarın ve yönetin",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage("İşaret fiyatı"),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Maksimum kaldıraç",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Ağları ve RPC uç noktalarını yönetin",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage("Açık faiz"),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Orakül fiyatı",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Kimlik doğrulama ve cüzdan koruma",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "Takas fiyatı teklifi değişti veya süresi doldu. Onaylamadan önce en son takas fiyatı teklifini kontrol edin.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("N42’i Değerlendirin"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "Uygulama mağazasını açın",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Kaydedilmiş alıcı adresleri",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("Daha az göster"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Test ağı"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Görünüm ve görüntü modu",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage(
      "24 saat hacmi (USD)",
    ),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Cüzdan yönetimi",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Yalnızca doğrulanmış DApp’lere otomatik bağlan. Her imza için onay iste.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıdan silinecek verileri seçin",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Tarama verilerini temizle",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Site erişimlerini incele ve kaldır",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Bağlantılar ve güvenlik",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "Önbellekteki dosyalar",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Çerezler ve site depolama alanı",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Arama geçmişi",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıdaki siteler",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage("Lütfen URL girin"),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage("Açıklama girin"),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Tarayıcı"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı Önbelleğini Temizle",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "DApp\'e otomatik bağlan",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Tümünü kapat"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Tamam"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Geçmiş"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Tüm Geçmişi Temizle",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "Tüm tarama geçmişi silinsin mi?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage(
      "Geçmiş temizlendi",
    ),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("Bugün"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("Dün"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage(
      "DApp\'ları Keşfet",
    ),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("Popüler"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("Köprü"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Yer İmleri"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Araçlar"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Henüz yer imi eklenmedi",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("Yer İmi"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Ad"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage("Lütfen ad girin"),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL\'si"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Açıklama"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "Bağlı DApp yok",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Gizlilik ve veriler",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıdaki tüm bağlı sitelerin erişimi kaldırılsın mı?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu sitenin erişimi kaldırılsın mı? Cüzdan adresinizi görmek için yeniden izin istemesi gerekir.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Temizlemek için en az bir öğe seçin",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("Kabul Et"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage("Mesaj silindi"),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("İşlemler"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Bağlan"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilir Ağlar",
    ),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("Mesaj imzalama"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("Bağlanıyor"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Eşleştiriliyor, lütfen bekleyin.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Bağlantıyı Kes"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Reddet"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage(
      "Engellendi",
    ),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage("Dikkat"),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("Güvenli"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage(
      "Doğrulandı",
    ),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Bu ağ için harcama yapabilir ana anahtar cüzdanı seçin. İzleme sadece hesaplar takas imzalamaya izin vermez.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "İşlem parametreleri geçersiz veya yürütme başarısız oldu. Takas fiyatı teklifini yenile ve tekrar dene.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "Değişim gönderildi, ancak geçmişi güncellenemedi. Tekrar göndermeyin.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Ağ ücretleri bu akıllı hesap tarafından ödenir.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Harcama hesabı",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Akıllı hesap kullan",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("Sohbet kimliği"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlarınızın sizi bulabilmesi için sohbet kimliğinizi paylaşın.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage(
      "Kodu yeniden gönder",
    ),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage(
      "Biyometrik Tarama İpuçları",
    ),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Kimlik doğrulama için parmak izinizi veya yüzünüzü tarayın.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("İpuçları"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Ayarla"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Devam etmek için yüzünüzü veya parmak izinizi tarayın.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Geri"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "QR kodunu Google Authenticator uygulamasıyla tarayın",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "Veya anahtarı manuel girin:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "6 haneli doğrulama kodunu girin",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Her transferi onaylamak için Google Authenticator gereklidir.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Yanlış kod, lütfen tekrar deneyin",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator yapılandırılmamış",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Bağlama başarılı",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage(
      "Tarihleri temizle",
    ),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Yerel kayıtları içeren tüm eşleşen kayıtları dışa aktar (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "İşlem geçmişi dışa aktarılamadı. Lütfen tekrar deneyin.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "Filtreler ve CSV dışa aktarma, bu cihazda kaydedilen tüm eşleşen kayıtları içerir. Daha yeni blok zinciri etkinliğini senkronize etmek için varlığı açın.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Profil"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Haberler"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Doğrulama"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Arkadaş davet et"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Piyasalar"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("İptal edildi"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Ağ bağlantınızı kontrol edin ve yeniden deneyin",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilir ürün yok",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage(
      "Satın Alımları Geri Yükle",
    ),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage(
      "Satın alımlar geri yükleniyor…",
    ),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Yeniden dene"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "Mağaza kullanılamıyor",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Satın Al"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("Kaldırma başarısız!"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Gas limiti"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("Daha fazla yok"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Yükleniyor "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Adres Defteri"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Cüzdan içe aktar"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Yönet"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Yeni adres"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Sil"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Kaydet"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Kopyala"),
    "g_key_12": MessageLookupByLibrary.simpleMessage(
      "Cüzdan oluştur/içe aktar",
    ),
    "g_key_126": MessageLookupByLibrary.simpleMessage("Tema"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("Sistem"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Açık"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Koyu"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Cüzdan Listesi"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Veri yok"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Geçersiz miktar"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Ana Cüzdan"),
    "g_key_140": MessageLookupByLibrary.simpleMessage("İşlem başarılı"),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Yanlış şifre"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Test ağı"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Ana ağ"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Sistem dili"),
    "g_key_15": MessageLookupByLibrary.simpleMessage(
      "Ana Cüzdan Olarak Ayarla",
    ),
    "g_key_155": MessageLookupByLibrary.simpleMessage("Cüzdan adresi"),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Adresi kopyalamak için tarayın",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Ekle"),
    "g_key_16": MessageLookupByLibrary.simpleMessage("Doğrulama Cüzdanı Seç"),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Sembol"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Yapıştır"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Zincir Seç"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("İşlem başarısız"),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Bu benim cüzdan adresim",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Diğer"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("Başarıyla kaydedildi"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Başarılı"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "Cüzdanı silmek istediğinizden emin misiniz?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Aktif"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Kameraya erişim izni yok.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Gezgin"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Maksimum"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Varlıklar"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("Defter boş!"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("İşlem Özeti"),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "Bağlantı hatası, QR kodunu tekrar tarayın.",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Şifre Düzenle"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Eski Şifre"),
    "g_key_208": MessageLookupByLibrary.simpleMessage(
      "Bakiyeler senkronize ediliyor...",
    ),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Özel Anahtar"),
    "g_key_21": MessageLookupByLibrary.simpleMessage("Cüzdan şifresini girin"),
    "g_key_210": MessageLookupByLibrary.simpleMessage("Özel anahtar hatası"),
    "g_key_213": MessageLookupByLibrary.simpleMessage("Piyasa Bilgisi"),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage("Şifreler eşleşmiyor."),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Bakiye"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("Ekleme başarısız!"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Al"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Aktarım"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("Alıcı"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("QR kodu tara"),
    "g_key_41": MessageLookupByLibrary.simpleMessage("Cüzdan adresi girin"),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Kullanılabilir Bakiye"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Miktar"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage(
      "Bu işlemi karşılamak için yeterli bakiye yok.",
    ),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Gönder"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("Yükleme başarısız!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Cüzdan"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Oluştur"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("Gönderen"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Onayla"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("İptal"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Tüm tokenlar"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Ayarlar"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Hesap Başarıyla Oluşturuldu",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Hesap Detayları",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage("Hesap Adı"),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Hesap adını girin",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage("Hesap Türü"),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Aktif"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "İlk işleminizi ekleyin",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "İşlem Ekle",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Adres hesaplanıyor...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Adres hesaplanamadı. Lütfen tekrar deneyin.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Onayla"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("Toplu"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Atomik Yürütme",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Birden fazla işlemi aynı anda yürütün",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Tek bir işlemde birden fazla işlem gönderin",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "Toplu yürütme başarısız oldu",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "Kaydedilmiş şablon yok",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Toplu İşlemler",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Gazdan Tasarruf Edin",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Şablon olarak kaydet",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Gönderiliyor...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Toplu başarıyla gönderildi",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Şablonu Yükle",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Şablon Adı",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Şablon adını girin",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Şablon kaydedildi",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage(
      "Şablonlar",
    ),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Toplu İşlem",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Tek bir işlemde onaylayın ve değiştirin; artık iki adımlı onaya gerek yok",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Tek Tıklamayla Toplu İşlemler",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "İşlemlere sponsor olun veya ücretleri ETH yerine ERC-20 tokenlarıyla ödeyin",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Gazı Herhangi Bir Jetonla Ödeyin",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Özel anahtarınızı kaybederseniz güvenilir kişiler aracılığıyla erişimi kurtarın",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Sosyal Kurtarma",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Gassız işlem desteğiyle modüler ERC-7579 akıllı hesabı",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("tarafından"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("Zincir"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("Zincir Kimliği"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Değiştir"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Durumu Kontrol Et",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage("Yakında"),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Bu gerçek olmayan bir adres. İlk işleminizde dağıtılacaktır.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Akıllı Hesap Oluştur",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "İlk akıllı hesabınızı oluşturun",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Oturum Anahtarı Oluştur",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Oluşturuldu"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("Özel"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "Hesap ilk işleminizde otomatik olarak dağıtılacaktır",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Dağıtıldı"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage(
      "Dağıtılıyor...",
    ),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "Dağıtım ilk işleminizle birlikte otomatik olarak gerçekleşecektir.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Gelişmiş özelliklerle yeni nesil Ethereum hesaplarını deneyimleyin",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Ayrıntılar"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "Hibrit EOA/Akıllı Hesap - Dağıtıma gerek yok",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("Hata"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Tahmini Gaz",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Toplu İşlemi Yürüt",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("Süresi dolmuş"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Süresi doluyor"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Fabrika"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("ÜCRETSİZ"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Varsayılan kullanılarak gaz tahmini başarısız oldu",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage("Gaz Ödemesi"),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Gaz Ödeme Seçenekleri",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Gaz Sponsorlu",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Gazsız"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Gazsız işlemler ve toplu işlemler",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "ZeroDev\'in eklenti desteğine sahip modüler hesap",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Etiket"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Son Etkinlik",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "Akıllı Hesaplarım",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Henüz akıllı hesap yok",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Filtrenizle eşleşen hesap yok",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "Hiçbir işlem eklenmedi",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Oturum anahtarı yok",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage(
      "Dağıtılmadı",
    ),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Akıllı hesap oluşturun (ücretsiz, ETH\'ye gerek yok)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Fonlayın — herhangi bir EVM jetonunu alın",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Paymaster ile gazsız işlem yapın",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Operasyonlar"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("Sahip"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Jetonla gaz ödeyin",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "ETH\'nizle benzin ödeyin",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage("Şununla öde:"),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "ETH ile öde",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "zincir destekleniyor",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilirlik kontrol ediliyor...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Zincir Kapsamı",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "İşlem gaz ücretleri için nasıl ödeme yapmak istediğinizi seçin",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Tahmini maliyet",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Gaz seçenekleri yüklenemedi",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage(
      "Tekrar dene",
    ),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Gas sponsorluğu henüz kullanılamıyor. Lütfen gas ücretini hesap bakiyenizden ödeyin.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("Beklemede"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("İzin"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Önizleme Adresi",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Hazır"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Adres Al",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("Yeniden dene"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("İptal et"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu oturum anahtarını iptal etmek istediğinizden emin misiniz? Yetkili DApp artık işlem gerçekleştiremeyecek.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Oturum Anahtarını İptal Et",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Yerel oturum kaydı iptal edildi",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage(
      "İptal edildi",
    ),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Oturum anahtarı iptal ediliyor...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Gelişmiş güvenlik özelliklerine sahip çoklu imzalı hesap",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("kaydedildi"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage("Zincir Seç"),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Paymaster\'ı seçin",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Seçildi"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Akıllı hesabınızı kullanarak jeton gönderin",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "İşlem başarısız",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 Gün"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 Saat"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 Gün"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 Gün"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "örn. 100,00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Maks. Tutar",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Bu anahtarın yetkilerini anlıyorum",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Onaylanan DApp sözleşmeleriyle etkileşim",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Oturum anahtarı oluşturulamadı",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Yerel oturum kaydı kaydedildi",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "örn. Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Etiket / DApp Adı",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Oturum Anahtarı Ayrıntıları",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Geçerlilik Süresi",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Yüksek risk — yalnızca güvenilir DApp\'ler",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage(
      "Oturum Anahtarları",
    ),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Yalnızca yerel kayıtlar. Zincir üzerindeki izinler değişmez.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "DApp Erişimi",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Tam Kontrol",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Yalnızca Gönder",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Yüksek Risk",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Düşük Risk",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Orta Risk",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Onaylamadan önce yetkileri inceleyin",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "İzin Seviyesi Seç",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Belirlenen limit dahilinde token transfer et",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Tek sahibi olan temel akıllı hesap - çoğu kullanıcı için önerilir",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Akıllı Hesaplar",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Akıllı Cüzdan",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Harcama Limiti",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Sponsorlu (Ücretsiz)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage("Akıllı Hesap"),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage("Toplam Gaz"),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage("İşlemler"),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage(
      "Tümünü Görüntüle",
    ),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Adres"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage(
      "Lütfen bir ad girin",
    ),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Lütfen adres girin",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Lütfen bir coin türü seçin",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage("Adresi düzenle"),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage(
      "Başarıyla silindi",
    ),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Coin Seç"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Coin ara"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Gelişmiş Özellikler",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("Aktif"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Keşfet"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage("Dağıt"),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage(
      "Sonlandırıldı",
    ),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "Doğrulanmış kampanya bulunamadı",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("Beklemede"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Kaynaklar"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Kurumlar tarafından yönetilen kampanya dizinlerini görüntülemek için Kaynaklar’ı aç.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Üçüncü taraf kampanyaları zararlı olabilir. İmzalamadan önce proje alan adını ve işlem detaylarını doğrula.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage(
      "Hediye Dağıtımı",
    ),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage(
      "Yakında olacak",
    ),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("POPÜLER"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("CANLI"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Alıcı Ekle",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Yayınlanıyor...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage(
      "Tümünü Temizle",
    ),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Toplu Aktarımı Onayla",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Devam et"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "CSV Formatı: adres,miktar,etiket",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("Bitti"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Gaz Tahmini...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "Toplu aktarım yalnızca EVM zincirlerini destekler",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage(
      "CSV Dışa Aktar",
    ),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Toplu Aktarım Yardımı",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage(
      "CSV İçe Aktar",
    ),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "Not isteğe bağlıdır",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Daha düşük gaz ücretleri için Çoklu Arama3\'ü kullanın",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "Desteklenen jeton yok",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage("Alıcılar"),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Jeton Seç",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Tek bir işlemde tokenleri birden fazla adrese gönderin",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage(
      "İmzalanıyor...",
    ),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Bir alıcıyı kaldırmak için sola kaydırın",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage("Toplu Transfer"),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Toplam Miktar",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "Blok gezgini URL adresi (isteğe bağlı)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Zincir desteklenmiyor",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage("En Ucuz"),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Alacağınız (tahmini)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage("En Hızlı"),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage("Fiyat Al"),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Köprü Geçmişi",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "Rota bulunamadı",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage(
      "Önerilen",
    ),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("Yenile"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Rota"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Zincir ara...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("Seç"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Token Seç",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage("Kayma"),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Tamamlandı",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "Başarısız",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "Devam Ediyor",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "Beklemede",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Köprü"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Köprü Başarısız",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "İşlem Beklemede",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Köprü Başarılı",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Şu tarihe kadar kilitlendi:",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Teklifinizi göndermeden önce kilit süresinin dolduğunu doğrulayın.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC hala kilitli",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage(
      "vBTC\'yi kullanın",
    ),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Kilitli değil — kullanılmaya hazır",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Riskleri anlıyorum ve devam etmek istiyorum",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Stake etmeye devam et",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Nasıl Çalışır?",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC, zaman kilidi sona erene kadar kilitlenecektir. Staking işlemini aşağıdaki arayüzde tamamlayın.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "BTC\'niz staking döneminin tamamı boyunca kilitlenecektir. Erken çekilme mümkün değildir.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "Kilit, Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) tarafından uygulanır ve atlanamaz.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Akıllı sözleşme riski: Denetlenmiş olmasına rağmen hiçbir protokol tamamen risksiz değildir.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Minimum bahis miktarı: 0,001 BTC. Minimum kilitlenme süresi: 0,125 gün (~3 saat).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Risk Uyarısı",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "BTC\'niz, anahtarınız ve N42 kutu anahtarıyla güvence altına alınan, zaman kilidine (CLTV) sahip 2/2 çoklu imzalı bir adreste kilitlenir.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "BTC\'nizi Kilitleyin",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Zincir içi onayın ardından vBTC, cüzdanınıza 1:1 oranında basılır.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "Nane vBTC",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Staking ödülleri kazanmak için vBTC\'yi tutun. vBTC, DeFi protokollerinde de kullanılabilir.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Ödüller Kazanın",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Kilitlenme süresi sona erdiğinde orijinal BTC\'nizi geri almak için vBTC\'nizi yakın.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Kilidini Açtıktan Sonra Kullan",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "BTC Kendi Kendine Saklama Stakingi",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Anladım"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. NFT destekli bir token seçin",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. NFT sekmesine gidin",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Yakmak istediğiniz NFT\'yi seçin",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. \"Yak\" düğmesine dokunun",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("Adımlar:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Bir NFT yakmak için lütfen NFT ayrıntıları sayfasına gidin ve \"Yak\" düğmesine dokunun.",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Popüler ağlar (doldurmak için dokunun)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Bu zincir henüz aktarımları desteklemiyor, bizi izlemeye devam edin",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Tüm varlıklar 1 doların altında",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Diğer varlıklar",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Tümünü göstermek için dokunun",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("Son"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage("Hesap"),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Bu site cüzdan adresinizi görüntülemek ve işlem önermek için izin istiyor. Onayınız olmadan para taşıyamaz.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Cüzdanı bağla",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Bu cihaz kök (root) veya jailbreak edilmiş görünüyor. Zarar görmüş bir cihazda cüzdan kullanmak anahtar çalınma ve yetkisiz erişim riskini artırır. Dikkatli olun.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Cihaz Güvenliği Uyarısı",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "Onaylandı! Devam etmek için Değiştir\'e dokunun.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Tam Miktar",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Sınırsız",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Sınırsız onay: yönlendirici bu tokenı istediği zaman harcayabilir. Standart uygulama, ancak kontrat ele geçirilirse risk taşır.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage("Onaylanıyor…"),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage("En İyi Rota"),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "En İyi Kaynak",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("Zincir"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Swap\'ı Onayla",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage(
      "Gas Tahmini",
    ),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "DEX Geçmişi",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "Min. Alındı",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("Token yok"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "Token bulunamadı",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Fiyat Grafiği",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage(
      "Fiyat Etkisi",
    ),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Fiyat teklifi başarısız",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "takas fiyat teklif hizmeti geçici olarak kullanılamıyor. Lütfen daha sonra tekrar deneyin.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Sembol / isim / adres ara",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("Seç"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Maksimum Kayma",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Onaylandı",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage(
      "Başarısız",
    ),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "Beklemede",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage(
      "Teklif Verildi",
    ),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Takas Et"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Swap başarıyla gönderildi",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "Token hizmeti kullanılamıyor. Sınırlı çevrimdışı liste gösteriliyor.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Takas engellendi: yönlendirici adresi tanınmıyor. Güvenliğiniz için bu işlem iptal edildi.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Ödediğiniz"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("Aldığınız"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Aktif Ürünler",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage("Toplu Transfer"),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage(
      "En İyi Yıllık Getiri Oranı (APY)",
    ),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Yak"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("N Satın Al"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "N42 protokolü ile N satın al",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Doğrulanmış üçüncü taraf kampanyalarını bul",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Çapraz zincir transferi",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Günlük zincir üzerindeki puanlar",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("DEX Takas"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("Gaz"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Staking\'e Başla",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "APY yükleniyor...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("Madencilik"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage(
      "Daha Fazla Kazanın",
    ),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Yerli Solana stake etme",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Aktif pozisyon yok",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Düğüm madenciliğine katılarak ödül kazanın",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage(
      "Süresiz vadeli işlemler",
    ),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Hızlı Araçlar",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage("Önerilen"),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Takas Türü Seçin",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Yatır",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "USDC / USDT / DAI üzerinde günlük getiri kazanın",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "Şu an stabil para birimi piyasası bulunmuyor",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Stabil Para Birimi Kazan",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "ETH\'yi Lido ile Stake Edin",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Takas"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("Kazan"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Toplam Kazanç",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage(
      "Tümünü Görüntüle",
    ),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Çözümlenen adres güncellendi",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("Gelişmiş"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage(
      "Yıllık Ücret",
    ),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("Mevcut"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("Taban Fiyat"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilirlik kontrol ediliyor...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("Taahhüt"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "Kaydetme başarısız oldu",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "Kayıt taahhüdünün süresi doldu. Lütfen kayıt işlemini yeniden başlatın.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage(
      "Taahhüt ediliyor...",
    ),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Yenilemeyi Onayla",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Onayla ve Gönder",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "ENS Çözünürlüğünü Onaylayın",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Adres kopyalandı",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Mevcut Sona Erme",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage("kalan günler"),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      ".eth alan adlarınızı kaydedin ve yönetin",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "ENS Adı Algılandı",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("Süresi dolmuş"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("Süresi doluyor"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Kayıt Süresini Uzat",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("Başarısız"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Kayıt sonlandırılıyor",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "ENS\'yi kullanmaya başlayın",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      ".eth adınızı alın",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Geçersiz adres (0x + 40 onaltılık karakter olmalıdır)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Geçersiz ENS adı",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage("artık senin!"),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Lütfen kayıt sırasında uygulamayı açık tutun",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Web3 kimliğinizi yönetin",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Minimum 3 karakter",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage("Alanlarım"),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("ENS Adı"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage(
      "Yeni Sona Erme Tarihi",
    ),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Yeni Sahibin Adresi",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Henüz alan adı yok",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("Sahip"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Lütfen bekleyin",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Premium Adı",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Fiyat Dağılımı",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Birincil"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Birincil ad başarıyla ayarlandı",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "İşleniyor...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "ENS\'yi kaydedin",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("Kayıt ol"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "Ethereum\'daki merkezi olmayan kimliğiniz",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "Kayıt başarısız oldu",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Şimdi Kayıt Ol",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Kaydediliyor...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Kayıt Bilgileri",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Kayıt Dönemi",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Süre sonu hatırlatıcısını etkinleştir",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "Süresi dolmadan 30, 7 ve 1 gün önce bildir",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Yenile"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Alan adı kaydınızı uzatın",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Yenileme başarılı",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Çözümlenen Adres",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "ENS\'yi çözüyor...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Ara"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilir .eth adlarını bulun",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Bir .eth adı arayın",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Aramak için bir ENS adı girin",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Ara ve Kayıt Ol",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage(
      "ENS\'de ara",
    ),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "Kendi adresinize gönderemezsiniz",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Ethereum İsim Hizmeti",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Birincil olarak ayarla",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Standart Ad",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Kaydı Başlat",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("1. Adım"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("2. Adım"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("3. Adım"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Alt Alan Adı Oluştur",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Alt alan adı oluşturuldu",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Alt Alanı Sil",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu alt alan adı kalıcı olarak silinecek.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Alt alan silindi",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Henüz alt alan adı yok",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Yalnızca harf, sayı ve kısa çizgi kullanın",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Alt alan etiketi",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "örneğin blog, posta, uygulama",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Sahip adresi",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Mevcut cüzdanı kullanmak için boş bırakın",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("Alt alanlar"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("Başarı!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage("Öneriler"),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Metin Kayıtları",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage("ENS Müdürü"),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("Toplam"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Aktarım"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Sahipliği başka bir adrese aktarma",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Aktarım başarılı",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "Aktarımın geri dönüşü yoktur. Yeni sahibin adresinin doğru olduğundan emin olun.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Başka bir ad dene",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "ENS kaydı iki adımlı bir süreçtir",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "Kullanılamıyor",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("Bekle"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "Bekleme süresi önden çalışan saldırıları önler",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Bekleme süresi önden çalışmayı engeller",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("Bekleniyor..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Devam etmeden önce lütfen çözümlenen adresi doğrulayın. ENS adları sahipleri tarafından devredilebilir veya değiştirilebilir.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("yıl"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("yıllar"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "Kimliğiniz",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "Yanıt verisi ayrıştırma hatası!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Dio Hatası"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "İstek sözdizimi hatası",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "Yetkisiz, lütfen giriş yapın",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage("Erişim reddedildi"),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("İstek hatası"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage(
      "İstek zaman aşımına uğradı",
    ),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage("Sunucu anormal"),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Hizmet uygulanmadı",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("Ağ geçidi hatası"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "Hizmet kullanılamıyor",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage(
      "Ağ geçidi zaman aşımı",
    ),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "HTTP sürümü desteklenmiyor",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "İstek başarısız, hata kodu:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "Sistem meşgul, lütfen daha sonra tekrar deneyin",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "İstek sıklığı çok yüksek",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage("Çözme başarısız"),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "İşlem zaten zincirde",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "Sertifika yapılandırma hatası!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "Durum kodu yapılandırma hatası!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage("Bilinmeyen hata!"),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "Ağ bağlantısı zaman aşımına uğradı, lütfen ağ ayarlarını kontrol edin!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "Sunucu anormal. Lütfen daha sonra tekrar deneyin!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "İstek iptal edildi, lütfen tekrar deneyin!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage(
      "Keystore Dışa Aktar",
    ),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage(
      "Yedekleme İpuçları",
    ),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "Saklamak için şifre yönetim aracı kullanın.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Kopyalandı"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      "Kopyalama iptal edildi",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      "Kimlik cüzdanı",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "Şifreli özel anahtar dosyası.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      "İçe aktarma yöntemi",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "Keystore dosyası",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Lütfen Keystore bilgisini girin.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Özel Anahtarı Dışa Aktar",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Keystore ve şifrenin elde edilmesi, sahibine cüzdan varlıkları üzerinde tam kontrol sağlar.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Dikkatlice kaydedin ve güvenli bir yerde saklayın. Birden fazla fiziksel kopya tutmak en güvenli saklama yöntemidir.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Özel anahtarınız kaybolursa, geri alınamaz. Fiziksel olarak yedekleyin ve güvenli bir şekilde saklayın.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Çevrimdışı kaydet",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "Güvenli olmayan herhangi bir e-posta, not defteri, ağ sürücüsü veya sohbet yazılımına kaydetmeyin.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "Ağ üzerinden göndermeyin",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Ağ araçlarıyla asla göndermeyin. Bilgisayar korsanları ele geçirirse kayıp geri alınamaz.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "Kaydetmek için araçlar kullanın",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Bu dosyayı ve şifreyi alan herkesin fonlarım üzerinde tam kontrole sahip olduğunu anlıyorum — kayıp kalıcı ve geri alınamaz",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Dışa aktarmayı onaylamak için cüzdan şifresini girin",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Özel anahtarı görüntülemek için cüzdan şifresini girin",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Filtre"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Gaz Uyarısı"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Yukarıda olduğunda uyarı",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Aşağıda olduğunda uyarı ver",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Kaydet"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Eşik (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("Temel Ücret"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("Özel"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Hızlı"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Gaz fiyatları şebeke talebine bağlı olarak dalgalanmaktadır. Daha düşük gaz = daha yavaş onay, daha yüksek gaz = daha hızlı onay.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage("Maksimum Ücret"),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage("Ağ yoğun"),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage("Ağ boş"),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Ağ normal",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage(
      "Fiyat Eğilimi",
    ),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Öncelik Ücreti",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Gerçek Zamanlı Gaz Fiyatları",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage("Gas Ayarları"),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Yavaş"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Standart"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage(
      "Gaz Takip Cihazı",
    ),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Hesap zaten içe aktarıldı",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Ekle"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage("Hesap Ekle"),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Adres kopyalandı",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Bağlanmadan önce cihazınızın kilidinin açık olduğundan ve Bluetooth\'un etkinleştirildiğinden emin olun.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Uygulamayı Kontrol Et",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Yeni Cihaz Bağla",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Keystone\'u bağlayın (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Ledger\'ı bağlayın (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Trezor\'u bağlayın (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Bağlı"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage(
      "Bağlanıyor...",
    ),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage(
      "Bağlantıyı kes",
    ),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Geri"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Keystone\'u bağlayın",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "İşlemi imzalamak için bu QR kodunu Keystone cihazınızla tarayın",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage(
          "Kameranızı Keystone cihazınızda görüntülenen QR koduna doğrultun",
        ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Keystone İmzasını Tara"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Hesapları içe aktarmak için Keystone cihazınızdan QR kodunu tarayın",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Keystone yanıtını taramak için dokunun",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage(
      "Daha fazla yükle",
    ),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Hesaplar yükleniyor...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "İstenirse cihazınızda onaylayın",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "Hesap bulunamadı",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "Şu anda hiçbir uygulama açık değil",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Cihaz bağlı değil",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "Bağlı Değil",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Kaldır"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Cihazı Kaldır",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Kayıtlı Cihazlar",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Desteklenen Cihazlar",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("Bugün"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "Trezor\'a bağlanılamadı. USB\'nin bağlı olduğundan emin olun.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Trezor\'u bağlayın",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor başarıyla bağlandı",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Trezor\'a bağlanılıyor...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Trez cihazınızı USB kablosuyla bağlayın ve kilidini açın",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Hesapları Görüntüle",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Cüzdan Hesapları",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("Dün"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Mevcut para birimi cüzdanı zaten var.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "Keystore okunamadı",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage("Anahtar deposu"),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Giriş Yap"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Çıkış Yap"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "Uygulamadan çıkmak istediğinizden emin misiniz?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilir Puanlar",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Bugün giriş yapıldı",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Giriş Yap",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage("Bitti"),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "Giriş başarısız",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Giriş N42\'de onaylandı",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Kopyala"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Günlük Giriş",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Sıralama tablosu boş",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Geçmiş"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Referans kodunu paylaş",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Dostlarını davet et",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Sıralama Tablosu",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Puan geçmişi yok",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Henüz davet yok. Başlamak için kodunu paylaş.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "Mevcut ödül yok",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "Mevcut görev yok",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Etkin cüzdan yok",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Zincir dışı puanlar",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage("İlanlar"),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage("Ödüller"),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Görevler"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Puanlar"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Toplam Kazanılan",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Hizmet kullanılamıyor",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Kullanıldı"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("heyecan"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Tarayıcı"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("Telgraf"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Anlaşmazlık"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("Piyasa Değeri"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("İşlem Hacmi"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Toplam Arz"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("Dolaşımda"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("Hakkında"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("Daha Fazla"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Bağlantılar"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("Web sitesi"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Zincirleri Yönet",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage("Mevcut"),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Bahis gerektirir",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Lütfen kurtarma ifadesini girin",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("İmzala"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Lütfen önce bir mesaj girin",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage(
      "İmzalama başarısız oldu",
    ),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "İmzalanacak mesajı girin",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("İmza"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage("İmza İste"),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "Bu zincir için mesaj imzalama henüz desteklenmiyor",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Sadece tamamen güveneceğiniz mesajları imzalayın. Kötü amaçlı bir mesaj, sizin adınıza hareketler yapmak için kullanılabilir.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("Toplam"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Ad"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Geri"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("İşlem gönderildi"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Geçersiz cüzdan adresi",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Bakiye"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu eylem geri döndürülemez. NFT yakma adresine gönderilecektir.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("NFT\'yi yak"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Koleksiyon"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("Sözleşme"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage("Açıklama"),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "NFT\'ler yüklenemedi. Yeniden denemek için dokunun.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("Hepsi"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("video"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("Kat"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("NFT Galerisi"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage("Spam gizle"),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage("Yazı #"),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "Hiçbir NFT bulunamadı",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "Gezgin bağlantısı yok",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "Video oynatma desteklenmiyor",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("Sıra Sayıları"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "Sıra sayısı aktarımları henüz desteklenmiyor",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("miktar"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Ada veya koleksiyona göre arayın",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("NFT\'yi gönder"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Solana NFT transferleri yakında geliyor",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage("Jeton Kimliği"),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("Tür"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage(
      "Diğerleri",
    ),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Şifreler eşleşmiyor",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Piyasa verileri yalnızca görüntülenebilir. Bu sürümde emir vermek desteklenmiyor.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Telefon galerisinden seç",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("Genel Anahtar"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Ödeme talebi",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage("Ağı kaldır"),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Sıfırla"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Yeniden dene"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "Ödeme talebi token\'ı veya zinciri bu cüzdan içinde bulunmuyor",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Dikkatli Kullanın",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Sözleşme güvenliği kontrol ediliyor...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Yüksek Risk Tespit Edildi",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Sözleşme Onaylı Kasa",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage("Not / Not"),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Not / Not (isteğe bağlı)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage(
      "QR kodunu paylaş",
    ),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage("Bağlantı paylaş"),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Paylaşım yöntemi",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Tahmini bakiye değişiklikleri",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "İşlem muhtemelen başarısız olacak",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "İşlem simüle ediliyor…",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "İşlem simülasyonu geçti",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Simülasyon bu ağ için kullanılamıyor",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Sohbet"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("Aktif"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Aktif Pozisyonlar",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Tutar"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Çekilecek Tutar",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage("Ort. APY"),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "İşlem oluşturuldu, ancak bu zincirde cüzdan içinden yayınlama henüz desteklenmiyor.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("Komisyon"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Tahmini Günlük Ödül",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Tahmini Yıllık Ödül",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Takas\'a git",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Sıvı Staking",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("Sıvı"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Likit tokenınız doğrudan DEX\'te işlem görebilir. Bunu yerel varlığa geri dönüştürmek için Takas\'ı kullanın.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Minimum Bahis",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "Kaldırılacak aktif pozisyon yok",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage("Kilit yok"),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Henüz stake pozisyonu yok",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı bulunamadı",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Cüzdan adresi mevcut değil",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Toplam Staking\'e Genel Bakış",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Pozisyonlarım",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage(
      "Protokoller",
    ),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Ödüller"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcıları arayın...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Bir doğrulayıcı seçin",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Bahsi kaldırılacak bir pozisyon seçin",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı Seç",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage("Sırala"),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("Stake Et"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("Bahis"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Staking\'i başlat",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Staking işlemi gönderildi",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("Stake etme"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "İşlem başarıyla hazırlandı",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage(
      "Kilidi Açılıyor",
    ),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage("Stake Çıkar"),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Güncelleniyor...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı",
    ),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage(
      "Alacaksın",
    ),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Tamamlandı"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Gas fiyatı"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("Maksimum gas ücreti"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage(
      "Gas başına maksimum ücret",
    ),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("Beklemede"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Başarısız"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Devam"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage("Cüzdan şifresi"),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage("Yanlış cüzdan şifresi"),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Lütfen cüzdan şifresini girin",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage("Gas Ücret Oranı"),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "En son blok Gas Ücret Oranı ortalaması",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("Giden transfer"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "0\'dan büyük tam sayı girin.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage("Veri alınamadı"),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Alıcı adres hesabını kontrol et",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Bul"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Hesap yok"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("Gelen transfer"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Geçersiz adres"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Hesap doğrulaması başarılı",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Kullanılan Gas"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("Gaz"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage("Ekle"),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Jeton eklendi",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Tümünün seçimini kaldır",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "Yeni jeton bulunamadı",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "Yoksay",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Tümünü seç",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Keşfedilen Tokenlar",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Bu adres bir Jetton cüzdan sözleşmesine aittir. Bu adrese gönderilen tokenlar geri alınamaz. Alıcının TON cüzdan adresini girin.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage("İşlem geçmişi"),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage("İşlem Detayı"),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Lütfen işlem makbuzlarını geçmişte görüntüleyin",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Harcanan miktar"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Alınan miktar"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Başlangıç Tarihi",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Tarih Aralığı",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage(
      "Bitiş Tarihi",
    ),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage("Yön"),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Filtrenizle eşleşen işlem yok",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage("En son sürüm bulundu"),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("Hemen güncelle"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage("Yeni sürüm bulundu"),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage(
      "Zaten en son sürümdasınız",
    ),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Kurtarma İfadesini Görüntüle",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Şimdi kurtarma ifadenizi tekrar yazmayı deneyin.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("Hesap İçe Aktar"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Hesap Oluştur"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage("Hazırsınız!"),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Artık cüzdanınızın keyfini tam olarak çıkarabilirsiniz.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Başla"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage("Şimdilik atla"),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Şimdilik kurtarma ifadesini yedeklemeyi atlayabilir ve gerektiğinde Ayarlar\'da tekrar yapabilirsiniz.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage(
      "Doğrudan oluştur",
    ),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage(
      "başarıyla oluşturuldu",
    ),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Cüzdan detaylarınızı kontrol etmek veya keystore dışa aktarmak istiyorsanız, Kenar Çubuğu > Cüzdanı Yönet bölümüne gidebilirsiniz",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Keystore\'umu dışa aktar",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Cüzdanınızı yedekleyerek güvence altına alın",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Keystore, güvenlik sertifikaları ve ilişkili özel anahtarların deposudur.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Adım 1: Cüzdanı Yönet\'e gidin.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Adım 2: Cüzdan Adresi seçin.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Adım 3: Keystore Dışa Aktar\'a basın.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Cüzdanı Yönet\'e Git",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage("Ana sayfaya dön"),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage("Cüzdan Ekle"),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifadesi kullanarak cüzdan oluşturun.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage(
      "Cüzdan adı girin",
    ),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "Cüzdan kurtarma ifadenizi yedeklemediniz!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("Şimdi Yedekle"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage(
      "Cüzdan Şifresi Belirle",
    ),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage("Cüzdanı Yedekle"),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Lütfen aşağıdaki kurtarma ifadesini kaydedin",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Başla"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "İnternete bağlı cihazlar bilgilerinizi açığa çıkarabilir. Kurtarma ifadesini yazmanızı ve güvenli bir şekilde saklamanızı öneririz.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Uyarı: Kurtarma ifadenizi kimseye açıklamayın. N42Wallet asla bu bilgiyi istemez. Lütfen son derece dikkatli olun ve çevrimdışı güvenli bir şekilde saklayın. Kurtarma ifadeniz açığa çıkarsa, tüm varlıklarınızı kaybedebilir ve kurtaramayabilirsiniz.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Uyarı: Kurtarma ifadesi, cüzdan varlıklarınızı kurtarmanın tek yoludur.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage("Sonraki adım"),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifadesini görüntülemek için tıklayın",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Lütfen etrafınızda başka kişi veya kamera olmadığından emin olun",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Kurtarma İfadesini Onayla",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage("Cüzdan Bilgisi"),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage("Cüzdan adı"),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "Lütfen önce cüzdan kurtarma ifadenizi yedekleyin!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Kurtarma İfadesini Kontrol Et",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Şimdi kurtarma ifadenizi girin.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("İfade Ayarla"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Lütfen kurtarma ifadenizi kaydettiğinizden ve güvenli bir şekilde sakladığınızdan emin olun. Kripto para cüzdanınızı içe aktarmak veya kurtarmak için buna ihtiyacınız olacak.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage("Cüzdan düzenle"),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Zaman"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Sonuç"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage("İşlem hash\'i"),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Ekle"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Yol"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Blok"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Değer"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("bir kez"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Hızlandır"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Not"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "Mevcut token eklenmedi.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifadenizi boşluklarla ayrılmış kelimelerle girin",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage(
      "Cüzdan İçe Aktar",
    ),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "Mevcut token bakiyesi yetersiz.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("İmzalama hatası"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage(
      "Cüzdanı Yönet",
    ),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Aynı nonce ve yaklaşık %20 daha yüksek gaz ücretiyle bir değiştirme işlemi yayınlanacaktır. Bu yalnızca orijinal işlem hâlâ bekliyorken geçerli olur.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Değiştirme işlemi gönderildi",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage(
      "Hızlandır",
    ),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Ethereum adresini girin (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "Yalnızca izleme cüzdanı işlem gönderemez veya imzalayamaz",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage("Cüzdanı İzle"),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Herhangi bir EVM adresini özel anahtar olmadan takip edin",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Ayrılmış"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Temel Rezerv"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("Artımlı Rezerv"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Sahip Olunan Nesne Sayısı",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Toplam ayrılmış miktar nasıl hesaplanır",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Toplam Rezerv = Temel Rezerv + (Sahip Olunan Nesne Sayısı × Artımlı Rezerv)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage(
      "Canlı yayın sona erdi",
    ),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Takip et"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Takip özelliği yakında",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID ve Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Desen şifresi"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage(
      "Desen şifresi ayarla",
    ),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Desen şablonunuzu çizin",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage(
      "Desen şablonunuzu onaylayın",
    ),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage("Mevcut deseni çizin"),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Desen şifresini sıfırla",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Çok fazla başarısız deneme, lütfen tekrar deneyin",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage(
      "Cüzdan Şifresi Eklensin mi?",
    ),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage(
      "Transfer doğrulaması",
    ),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Her cüzdan transferini onaylamak için biyometrik doğrulama (Face ID / parmak izi) iste.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Desen şifresi ayarlanmamış",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Her transferi onaylamak için desen kimlik doğrulaması gereklidir.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Başarılı"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Başarısız"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "Biyometrik tanıma etkin değil",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "Biyometrik doğrulama eklensin mi?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("30D Değişimi"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("7D Değişimi"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("ATH"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage("Pazar Derinliği"),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Henüz izleme listesi yok",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("Yüksek 24 saat"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Likidite Skoru",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("Düşük 24 saat"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Haberler"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Grafik verisi yok",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage("Sonuç yok"),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Sıra"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Ara"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Paraları ara...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Trend olan"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "İzleme listesi",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage(
      "Beklemeyi bırak",
    ),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Yeniden gönderebilirsiniz. Önceki işlem kontrol edilmeye devam ediyor.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Beklemeye devam et",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Bu adresten yapılan önceki bir transfer henüz onaylanmadı ve sonucu henüz belirlenemiyor, bu nedenle yeni transferler engellendi. Beklemeyi bırakırsanız işlem geçmişinizde beklemede olarak kalır ve kontrol edilmeye devam eder. Uyarı: İşlem hâlâ zincirde tamamlanabilir; yeniden gönderirseniz iki kez ödeme yapabilirsiniz. Önce önceki işlemi bir blok gezgininde kontrol edin.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Önceki işlemin durumu bilinmiyor",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı hareketsizlik puanı yüksek. Ceza almamak için node durumunuzu kontrol edin.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("N kilidini aç?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Bulut Doğrulama Etkinliği",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage(
      "Doğrulama Ayarları",
    ),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Arka Plan Doğrulama Müziği",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Varsayılan"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Sessiz"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Arka planda doğrulama etkinleştirildiğinde müzik arka planda çalacaktır. Müzik durursa doğrulama da durur.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Seviyeniz"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "Kurulum gas için küçük bir miktar gerektirir.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "N42Wallet\'ta bir Grup Düğüme başarıyla katıldınız. Arkadaşları davet etmek, Düğümü etkinleştirmek ve doğrulamaya başlamak için bağlantıyı paylaşın!",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlarla paylaş",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Devam"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "@N42Wallet\'ta bir düğüm kurdum ve mobil cihazlarda doğrulamaya başladım! Gel bana katıl. Merkeziyetsiz gelecek mobilde!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("Maden"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("Düğüm"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Ağ"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Bulut madenciliği için test ağı ve ana ağ arasında geçiş yapın.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "768 saniye sonra kullanım mümkün.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Bundan önce yapılan istekler işlenmeyecektir.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Ana Sayfa"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage("Bugünün ödülü"),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Lütfen aşağıdaki verileri önemli bir anahtar olarak değerlendirin. Hemen güvenilir bir konuma kopyalayıp yedeklemenizi öneririz.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("Veriyi Kopyala"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Aktif Değil"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage(
      "İçe aktarma başarılı",
    ),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "Şifreli veri boş olamaz!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "Şifre boş olamaz!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Şifre çözme başarısız. Lütfen şifrenin doğru olup olmadığını kontrol edin!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "Desteklenmeyen şifreli veri biçimi!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage("Dünkü Ödüller"),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage("Şifreli veri"),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage(
      "Dosyaları içe aktar",
    ),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Lütfen şifreli veri girin.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage(
      "İçe aktarılıyor...",
    ),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Onay"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "Kullanım biraz zaman alır, lütfen bekleyin!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "Ödül her gün birikir ve yalnızca ~0.5 N\'ye ulaştığında N cüzdanınıza gönderilir.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage("Toplam Ödüller"),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Kazılan Değer"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage("Görev ayrıntısı"),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Özet"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Faaliyetler"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Çıkarılan Toplam Değer",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("Doğrulama Tarihi"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage("Kâr sayısı"),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage(
      "Doğrulanmış Değer",
    ),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage("Plan Seç"),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Kilit Açma Süresi: Her zaman kilidi açılabilir",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Yıllık Maksimum Ödül",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage("Ödül Dağıtımı"),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage("Günlük Limit"),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Hız"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage(
      "Doğrulama Planları",
    ),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Ödeme yöntemini seçin",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage("Ödeme Yöntemleri"),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("N ile öde"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage("Cüzdan Bakiyesi"),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "Bu işlem için yeterli N bakiyeniz yok",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "Atlamak istediğinizden emin misiniz?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "Planlardan birini seçene kadar herhangi bir doğrulama ödülü almayacaksınız.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Devre Dışı"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("Ödül"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Daha fazla gör"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage("Doğrulama Durumu"),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage(
      "Kilidini açmak için",
    ),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Atla"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("Son 7 Gün"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage("Birikmiş Ödüller"),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Doğrulama ödüllerini başlatmak için N kilitleyin.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage("Alınan Ödüller"),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Gelişmiş"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Giriş"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("Profesyonel"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("TAM DÜĞÜM"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("DAKİKA/GÜN"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("Gelişmiş Düğüm"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Giriş Düğümü"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Pro Düğüm"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 blok/gün~70 dakika",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("Kilit Açma Tarihi"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 blok/gün~15 dakika",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "Kontrol başına 128 saniye",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "Test zinciri güncelleniyor ve bloklar geçici olarak doğrulanamıyor.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Dört gün üst üste görevleri tamamlamamak kazanç kaybına ve ceza riskine neden olur.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage("Risk Puanı"),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("Kullan"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Lütfen önce doğrulayıcının açık ve özel anahtar çiftini kaydedin.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Dışa Aktar"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Bugünün Doğrulama Zamanı",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Transfer için yetersiz bakiye.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı Listesi",
    ),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı içe aktar",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "Doğrulayıcı zaten mevcut",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Düşük Risk"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage("Orta Risk"),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage(
      "Son 7 günün ödülleri",
    ),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Yüksek Risk"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "Sözleşme yükleniyor ve şu anda doğrulama yapılamıyor. Lütfen bir süre bekleyin!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage(
      "Güvenlik İpuçları",
    ),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage(
      "Arka Plan Doğrulaması",
    ),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Lütfen özel anahtarınızı veya kurtarma ifadenizi güvende tutun.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "Özel anahtarınız veya kurtarma ifadeniz, cüzdan varlıklarınıza erişmek için tek kimlik bilgisidir.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Lütfen güvenli bir yerde saklayın (kağıt, şifre yöneticisi vb.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "Ekran görüntüsü almayın, internete yüklemeyin veya kimseyle paylaşmayın.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Kaybolur veya ele geçirilirse, cüzdan varlıklarınız kurtarılamaz.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage("Onayla ve kaydet"),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Şifre belirle ve şifrele",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Lütfen şifreleme şifresini girin",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Doğruluğundan emin olmak için lütfen şifrenizi tekrar girin",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Tam Düğüm Detayı",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("Düğüm ID"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS Bağlı"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage(
      "WS Bağlantı Kesildi",
    ),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS Yeniden Bağlanıyor",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("Bitiş tarihi"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Kilit Açma Süresi:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Her zaman kilidi açılabilir",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage("Haber yok"),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Geri Dön (Güvenli)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Yine de Devam Et",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Bu web sitesi potansiyel olarak kötü niyetli olarak tanımlanmıştır. Kripto varlıklarınızı veya özel anahtarlarınızı çalmaya çalışıyor olabilir.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Güvenlik Uyarısı",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "Şüpheli URL:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage("Ticaret Ekle"),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage("Ortalama Maliyet"),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Alış Fiyatı (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Maliyet Esası"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("miktar"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Kaydet"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "Gerçekleşmemiş kar ve zarar",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("24 Saat Değişim"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Tüm Varlıklar",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Varlık Tahsisi",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage(
      "En Çok Kazananlar",
    ),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage(
      "En Büyük Kayıplar",
    ),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage(
      "24 saat Nakliyeciler",
    ),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "Hiçbir öğe bulunamadı",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Diğerleri"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("Toplam"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("Portföy"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("Toplam Değer"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage("Sonuç ekle"),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Al"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "İptal et ve iade et",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Sadece kapat"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Kapandı, sonuç bekleniyor",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Sonucu onayla",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Tahmini Başlat",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Oluşturuluyor…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Son tarih"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "Tutar 0\'dan büyük olmalı",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Yetersiz bakiye",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Yetersiz pay",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Geçersiz sonuç",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "Piyasa zaten sonuçlandırıldı, bu işlem izin verilmiyor",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Piyasa kapalı, işlem yapılamaz",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Piyasa bulunamadı",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Piyasa sonuçlanmadı, kullanılamaz",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Bu işlemi yalnızca bu piyasayı yaratan sunucu yapabilir",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "En az iki geçerli sonuç",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Lütfen bir soru girin",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Kayma aşıldı, tekrar deneyin",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("Hayır"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Sonuçlar"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Ödemek için kazanan sonucu seçin (fonlar sonuca göre)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("İşleniyor…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Yayınla"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Tahmin sorusu, örn.: Bu turu kim kazanır?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Sonuçlandı"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Sınırsız (elle kapat)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Evet"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("İndirildi"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage(
      "Davet kodu",
    ),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Davet Edildi"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage(
      "Madencilik Düğümleri",
    ),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("Ödül (N)"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Devam etmek için Touch ID veya Face ID ile kilidi açın.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Uygulamaya dönerken biyometrik doğrulama iste",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Arka planda otomatik kilitle",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Cüzdan kilitli",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Kilidi aç",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Tarayıcı ve DApp güvenliği",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Site erişimlerini incele ve kaldır",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "Bağlı DApp’ler",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Bu seçenekler için önce Touch ID veya Face ID’yi etkinleştirin.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Koruma durumu",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Tarayıcıda ve DApp’lerde bilinen kimlik avı sitelerini engelle",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Kimlik avına karşı koruma",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage("Kapalı"),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Açık"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Klasik Madencilik (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Madencilik (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Mobil doğrulama (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Madencilik Arayüzü",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Paylaş"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Davet"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "Arkadaşlarınızı davet edin ve N Token kazanın!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage(
      "Davetiniz doğrulamaya başladığında ",
    ),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N\'ye kadar kazanırsınız!",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage(
      "Şununla davet et",
    ),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Bağlantı"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("kod"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage(
      "Coin fiyatı alınamadı.",
    ),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Devam ederek aşağıdakileri kabul etmiş olursunuz ",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage(
      "Şartlar ve Koşullar.",
    ),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Bitir"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Takasınız kısa süre içinde dağıtılacaktır. Lütfen sabırlı olun.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Düğüm çalıştırma maliyetleri: Grup Doğrulaması 1-49 N Temel Düğüm: 50 N Premium Düğüm: 100 N Pro Düğüm: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Süresi doldu"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("Ödenmedi"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage("Ödeme onaylanıyor"),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("Dağıtılacak"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage("Takas Özeti"),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Yeni Bakiye"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Ödediğiniz"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Tarih"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Takaslar ilgili zincir gezginlerinde (Etherscan, BscScan, TRONSCAN ve kendi gezginimiz) görüntülenebilir.",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("N\'ye Takas Et"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Takas"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("Aldığınız"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("Takas Önizlemesi"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Tekrar dene"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage("Vurgu Rengi"),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Varsayılana sıfırla",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Görünüm"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Stil"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage("Özel"),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Herkes mevcut tokenlerin sahte sürümleri dahil token oluşturabilir. İçe aktarmadan önce her zaman bir tokeni araştırın.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Tokenlar"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("Token Ara"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage("Zincir Adı"),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage("Zincir sembolü"),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("Zincir ID"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("Ondalık"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Özel zincir ekle",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0~18 birim"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("Token Ekle"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage("Biçim Hatası!"),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("Token içe aktar"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Tüm ağlar"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage("Özel Token"),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage("Token adresi"),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("Token sembolü"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage("Token ondalık"),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("İçe Aktar"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "Bu Chain ID başka bir ağ tarafından zaten kullanılıyor.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Dikkat"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Yüksek Risk"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("Güvenli"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "Onaylanmadı",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Zincirden henüz onay yok ve sonuç bilinmiyor. Kontrol edilmeye devam ediyor ve hâlâ tamamlanabilir. Yeniden göndermeden önce bir blok gezgininde kontrol edin.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 bu zincirde kullanılamıyor",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Hesap Güvenliği",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Etkinleştirme Zamanı",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Kötü amaçlı bir ağ yanlış bakiye gösterebilir ve etkinliğinizi kaydedebilir. Yalnızca güvendiğiniz ağları ekleyin.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Adres veya ENS adı",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Bu sözleşmelere verilmiş izin yok.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "Bu ağdaki izinler denetlenemedi.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("İptal et"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Tokenlarınız için yaygın DEX, toplayıcı ve NFT pazarı sözleşmelerine verilen izinleri denetler.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Token harcama izinleri",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Sınırsız",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Onay başarısız oldu",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Bu ayarlar yalnızca bu cüzdandaki görünümü etkiler. Gizlemek onayları iptal etmez veya bakiyeleri değiştirmez. Karantina ayrıca bu varlığın cüzdan listesinden açılmasını engeller. DApp etkileşimleri engellenmez.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Varlık görünüm ayarları",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Yalnızca yerel tercihler. Zincir üstü bakiyeler ve onaylar değişmez.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Gizlenen ve incelenen varlıklar",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage("Listeden gizle"),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "İncelenecek olarak işaretle",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "İncelenmek üzere sizin tarafınızdan işaretlendi. İncelemek veya geri yüklemek için uzun basın.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "Listeden karantinaya al",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("Geri yükle"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Normal görünüme döndür",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "Varlık görünümü geri yüklenemedi.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "Varlık görünüm tercihi kaydedilemedi.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage("Gizli"),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "Karantinada",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "Bu cüzdan için kayıtlı bir kurtarma ifadesi yok.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "İşlemler oluşturulamadı",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "Toplu NFT Transferi",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Borç al"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("Borçlanma APR"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Borçlanma işlemi gönderildi",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Calldata gerekli",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Geçersiz zincir yapılandırması",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Üst zincir yapılandırması eksik",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "Tarayıcının önbelleğe alınmış site verileri temizlensin mi? Siteler yeniden giriş yapmanızı isteyebilir.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Son aramalar temizlensin mi?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "Tüm sekmeler kapatılsın mı?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage(
      "Şablonu kopyala",
    ),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Zorunlu — EVM adresi (0x + 40 onaltılık karakter)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Zorunlu — ondalık sayı (ör. 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Sütunlar"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Örnek"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "İsteğe bağlı — etiket veya not",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Boş satırlar yok sayılır",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "# ile başlayan satırlar yorumdur ve yok sayılır",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Yinelenen adresler işaretlenir",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "Başlık satırı (address,amount,memo) isteğe bağlıdır — otomatik algılanır",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Kurallar"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Veri"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu yer imi silinsin mi?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu işlem kaydı silinsin mi?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu doğrulayıcı anahtarı bu cihazdan silinsin mi? Yedeğiniz olduğundan emin olun.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Lütfen bir tutar girin",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Falcon cüzdan işlemini yetkilendir",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Yedek parolası (en az 12 karakter)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Geri yüklenecek şifreli yedek",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Şifreli yedek doğrulandı",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Çevrimdışı imzayı onayla"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Falcon işlemini onayla",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Sonucu kopyala",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Falcon hesabı oluştur",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Şifreli yedeği dışa aktar",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Falcon yerel kitaplığı kullanılamıyor",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Bu ağda Falcon-512 işlemleri etkin değil. Çevrimdışı imzalama kullanılabilir.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Yalnızca Falcon-512 işlemlerini açıkça destekleyen bir ağ kullanın. Para yatırmadan önce RPC\'yi ve yedeği doğrulayın. Falcon anahtarları ayrı bir şifreli yedek gerektirir; EVM kurtarma ifadeniz bunları geri yükleyemez. Gönderim belirsizse, yeni bir ödemeden önce durumunu sorgulayın.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "İşlem başarısız oldu. Girdileri, yedek parolasını ve cihaz kimlik doğrulamasını kontrol edin. Gönderim denendiyse, yeniden denemeden önce önceki gönderimi sorgulayın.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "Cüzdan sahibi değişti",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Önceki gönderimi sorgula",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Yeni bir ödemeden önce önceki gönderimi sorgulayın.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Falcon hesabını geri yükle",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "İncele ve gönder",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "İncele ve çevrimdışı imzala",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "İmzala ve gönder",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Kayıtlı yedeği doğrula",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Donanım cüzdanınıza bağlanmak için cihaz ayarlarından Bluetooth\'u açın.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth kapalı",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Donanım cüzdanlarını taramak için Bluetooth izni verin.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth izni gerekli",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Ledger cihazı",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "Cihaz bulunamadı",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage("Tekrar tara"),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Arama tamamlandı",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Cihazlar aranıyor...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage(
      "Taramayı durdur",
    ),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "Satın alma başlatılamadı",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "N42 kimliğinizle girişi onaylıyor musunuz?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Onaylandı. Diğer cihaza dönün.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Bağla"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "Bu cüzdan N42 kimliğinize bağlansın mı?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Cüzdan bağlama",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Cüzdanı Bağla",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Cüzdan bağlandı. Diğer cihaza dönün.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "Bu istek yüklenemedi.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Giriş İsteği",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("İstek"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage("Sunucu"),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "İmzalama başarısız. Lütfen tekrar deneyin.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("Giriş"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "Bu istek türü taranan kodla eşleşmiyor.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Cüzdanınızın kilidini açın, ardından bu isteği yeniden açın.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Bu istek güvenilmeyen bir sunucuya yönlendiriyor ve engellendi.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "Etkin cüzdan değişti. Bu isteği yeniden açın.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Geçersiz tutar",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Geçersiz coin yapılandırması",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Geçersiz işlem hash\'i",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Geçersiz işlem makbuzu",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Borç verme"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Limitli"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Güzellik ve filtreler",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Orijinale sıfırla",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Aydınlat"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Canlı odaları yüklemek için Yenile\'ye dokunun",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Canlı odalara göz at",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Yeterli jeton yok. Önce yükleme yapın.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage(
      "Bağlanıyor…",
    ),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage("Canlı oda yok"),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Yayını bitir"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu canlı yayın bitirilsin mi? İzleyicilerin bağlantısı kesilecek.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Gir"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Filtre"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Soğuk"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage(
      "Siyah beyaz",
    ),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage("Doğal"),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage(
      "Orijinal",
    ),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Canlı"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("Sıcak"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Hediye"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Şerefe"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Taç"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("Elmas"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Roket"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Gül"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Orijinali görmek için basılı tutun",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("Beğen"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Canlı yayınlar"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Sesi kapat"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Videoyu duraklat",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Canlı yayın için kamera ve mikrofon erişimi gerekli",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Videoyu sürdür",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "Oda kimliği kopyalandı",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Pembelik"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Bir şey söyle…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage(
      "Hediye gönder",
    ),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Pürüzsüzleştir"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage("Yayına başla"),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage(
      "Başlatılıyor…",
    ),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Kamerayı değiştir",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Yükle"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage(
      "Feneri kapat",
    ),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage("Feneri aç"),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Feneri destekleyen bir arka kameraya geçin",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage("Sesi aç"),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "Video kullanılamıyor. Diğer canlı yayın özellikleri çalışmaya devam ediyor.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "Video bekleniyor…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Uzun"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Piyasa"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Yöntem"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage("Minimum bakiye"),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "NFT transferi desteklenmiyor",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "Kullanılabilir piyasa yok",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "Trend verisi yok",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "Bu zincir için cüzdan hesabı bulunamadı",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Telefon"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Dosya seç"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage(
      "Sonuç bekleniyor",
    ),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "İadeyi al",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Kapandı"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Kazancı al",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("Sonuçlandır"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Makbuz sorgulanamadı",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "Artık bu cüzdanda gösterilmeyecek. Zincir üzerindeki varlıklarınız etkilenmez.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Bu son arama silinsin mi?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "RPC genesis bloğu doğrulanamıyor. Ağ eklenmedi.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "RPC URL\'si yapılandırılmadı",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage("Coin ara"),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Arama başarısız oldu",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Sat"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Gönderilemedi. Lütfen tekrar deneyin.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Kısa"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "Cüzdan imzalama yapılandırması değişti",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "İmzalama anahtarı gönderen adresiyle eşleşmiyor",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Bu adres yakın zamandaki bir alıcıya benziyor ancak farklı.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Kaynak: yerel gönderim geçmişi, az önce kontrol edildi. Bu bir benzerlik uyarısıdır, dolandırıcılık kanıtı değildir.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Alıcı adresinin tamamını kontrol edin",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Yatır"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("Yatırma APY"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Yatırma işlemi gönderildi",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Seçili token"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Başarıyla eklendi",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Zaten mevcut",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Geçersiz token sözleşme adresi",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "Token sözleşme adresi gerekli",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Kapat"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "Kayıtlı kurulumu silinecek. Yeniden açmak için tekrar kurmanız gerekecek.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "Bu doğrulama kapatılsın mı?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "İşlem bulunamadı",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Bilinmiyor"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Hesap e-postasını güncelle",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Çalışma süresi"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "Sitedeki token bilgileri sözleşmedekilerden farklı. Gösterilen değerler sözleşmeden okundu.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("WS durumu"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Aave V3 Kredi Verme",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage(
      "Hesap e-posta adresi",
    ),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Bu varlığı eklemek bir ağ ücreti gerektirir. Devam etmek için Ekle\'ye dokunun.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Bakiye, portföy, gas hakkında soru sorun",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Kodu geri al"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage(
      "E-postaya geri dön",
    ),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Yedek Oluştur ve Kaydet",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "Yedek dosyasında cüzdan bulunamadı",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Yedek dosyanız AES-256 + PBKDF2 ile şifrelendi. Sadece doğru şifreyle kurtarılabilir.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Lütfen yedek şifresini girin",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Bulut Yedeklemesini İhracat Et",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "Yedek oluşturulamadı. Lütfen tekrar deneyin.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("Yedek Dosyası"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "Seçilen dosyaya erişilemiyor",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Bulut Yedeklemesini İçe Aktar",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "Yedek geri yüklenemedi. Şifre ve yedek dosyasını kontrol edip tekrar deneyin.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Cüzdanları İçe Aktar",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "Geçerli bir N42Wallet yedek dosyası değil",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "Dosya seçilmedi",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "Yedekleme için geçerli cüzdan seçilmedi",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Yedek Şifresi",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Güçlü bir yedek şifresi belirleyin (en az 8 karakter)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "Şifre en az 8 karakter olmalıdır",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Yedek şifresini tekrar girin",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "iCloud Drive veya Google Drive’da saklanan şifrelenmiş bir yedekten cüzdanlarınızı kurtarın.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "Bu yedekten cüzdan kurtarılamadı",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Yedek oluşturulurken kullanılan şifreyi girin",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Lütfen önce bir yedek dosyası seçin",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Yedeklemek için en az bir cüzdan seçin",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Yedeklemek İçin Cüzdanları Seçin",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "N42Wallet Yedekleme",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Bu yedek, özel anahtarlarınızı / anımsatıcı kelimelerinizi, cüzdan şifrenizi ve cüzdan ayarlarınızı içerir. Yedek dosyasını ve şifreyi güvenli bir yerde saklayın. Kimseyle asla paylaşmayın.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "N42 protokolüyle N satın alın",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage(
      "Çağrı verisi (hex)",
    ),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "Bir kodu taramak için kamera izni gereklidir.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage(
      "Siparişi İptal Et",
    ),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage(
      "E-posta Değiştir",
    ),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Onay kontrol ediliyor…",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage("Pano boş"),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Coinler yüklenemedi. Lütfen tekrar deneyin.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Şifreyi Onayla",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Güncellemeyi Onayla",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Sözleşme Bilgisi",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage(
      "Cüzdan Oluştur",
    ),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "Veri satırı bulunamadı (sadece başlık tespit edildi).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "Yorumlar kaldırıldıktan sonra veri bulunamadı.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage("Özel etiket..."),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage(
      "Hedef Etiketi",
    ),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Uniswap / 1inch / Jupiter üzerinden tokenları değiştirin",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Doğrulama kodu kabul edildi",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Doğrulama kodu isteği gönderildi",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "ENS yenileme fiyatları yüklenemedi. Lütfen tekrar deneyin.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "ENS yenileme başarısız oldu. Lütfen tekrar deneyin.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage("Giriş Fiyatı"),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Süresi doldu:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("Korku & Açlık"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "Dosya seçici açılamadı. Lütfen tekrar deneyin.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "Seçilen dosya okunamadı. Lütfen tekrar deneyin.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Serbest"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Bir sonraki Blok Gas Tahmini",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Geçerli bir e-posta adresi girin",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Sorunlar:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Keystone başarıyla eşleştirildi",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Limit Siparişleri",
    ),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Limit Fiyatı"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Sıvılama Fiyatı",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage(
      "Kullanım oranı",
    ),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Not"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("İşlem havuzu"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Mesaj"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Anlamlı kelime cüzdanı",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Güvenli bir MPC cüzdanı oluşturmak için sosyal hesabınızla giriş yapın. Özel anahtarınız, şifrelenmiş parçalara ayrıldı — kaybedilebilecek bir kurtarma cümlesi yok.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "Kurtarma Cümlesi Gerekmiyor",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "MPC-TSS teknolojisiyle destekleniyor. Anahtarınız, cihazınız, sunucularımız ve bir kurtarma yedeklemesi olmak üzere üç şifrelenmiş parçaya ayrılır.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage(
      "Yeni e-posta adresi",
    ),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "Bu cihazda önbelleğe alınmış e-posta yok",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage("Henüz coin yok"),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("DApp yok"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Limit siparişi yok",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage("Açık sipariş yok"),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Açık pozisyon yok",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage("Henüz Cüzdan Yok"),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("İsteğe Bağlı"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "İptal başarısız oldu",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage(
      "Sipariş iptal edildi",
    ),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Sipariş oluşturulamadı",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Limit siparişi oluşturuldu",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage(
      "Gerçekleştirildi",
    ),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Limit Siparişi Ver",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("Tetiklendi"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "Limit siparişleri yüklenemedi",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Şifreler eşleşmiyor",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Bağlantı bağlantısını yapıştırın",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "Bekleniyor (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Popüler Tokenler",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Büyüklük"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Özel anahtar cüzdanı",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Sadece Okunabilir"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("OdA Kimliği"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "Kaydetme başarısız. Lütfen tekrar deneyin.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Kodu gönder"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "İstek gönderiliyor...",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage("Swap Modu Seç"),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Etiketler"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Şablon kopyalandı",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Token Sözleşmesi (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Token bilgisi aranıyor…",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Token listesinde bulunamadı — simge ve ondalık değerleri manuel olarak doldurun",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "İşlem silinemedi. Lütfen tekrar deneyin.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "İşlem kaydedilemedi. Lütfen tekrar deneyin.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage(
      "Bilinmeyen durum",
    ),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Güncelle"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage(
      "E-postayı güncelle",
    ),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Doğrulama Sorunları",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Doğrulama kodu",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("Kodu doğrula"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Piyasa Verilerini Görüntüle",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("24 saat hacmi"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("Cüzdan AI"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Başlamak için bir cüzdan oluşturun veya içeri aktarın",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Cüzdan yüklenemedi",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Cüzdan yükleniyor...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Sonra"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "Bakiye yenilenemedi",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Toplam Değer",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Fiyat"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "HD Cüzdan · Anımsatıcı",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Tek Zincir · İçe aktarıldı",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage("Token sabitle"),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Kaydedilmiş fiyatlar",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Şimdi güncellendi",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Kısmi fiyatlar",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Fiyatlar mevcut değil",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Alıcı adresi",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Gönderen adresi",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage("Artan"),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage("Azalan"),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Sıralanmamış"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage(
      "Token sabitini kaldır",
    ),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Bağlantı kesildi. Lütfen yeniden bağlanın.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "DApp bağlantıyı kesti",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage("Tümünü kes"),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Tüm DApp bağlantılarını kes?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "Bu DApp bağlantısını kes?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Aktif bağlantı yok",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Bir DApp\'e bağlanmak için QR kodu tarayın",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "Bağlantı isteği zaman aşımına uğradı",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "Oturum süresi doldu",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("Bağlı DApp\'ler"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Borsaya gönderirken genellikle gereklidir",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(İsteğe bağlı)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Bağla",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage("Önemli Bildirim"),
    "login_email": MessageLookupByLibrary.simpleMessage("E-posta"),
    "login_password": MessageLookupByLibrary.simpleMessage("Şifre"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage(
      "Bloklar doğrulanıyor",
    ),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Tümü"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage(
      "İlgilenilmesi gerekiyor",
    ),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Otomatik (önerilen)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage(
      "Ortalama doğrulama",
    ),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "Arka planda duraklatıldı",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage("Blok özeti"),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Sertifikalı bloklar",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Sertifikalı",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("Düğüm seç"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage("Bağlanıyor"),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Bağlantı kesildi",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Blok özeti kopyalandı",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Blok özetini kopyala",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage("Oturum süresi"),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Doğrulanan bloklarınızı ve sertifikalarınızı görmek için madenciliği başlatın.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "İlk bloğunuz burada görünecek",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Son bildirilen sorun",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage(
      "Doğrulama başarısız",
    ),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Bu filtreye uyan blok yok.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "iOS\'te doğrulama arka planda duraklatılır ve geri döndüğünüzde devam eder. Yalnızca etkin süre sayılır.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage("Doğrulama süresi"),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Daha fazla blok göster",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("Doğrulama düğümü"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Blokları doğrulamaya başlamak için bir düğüme bağlanın.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage(
      "Madenciliği duraklat",
    ),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Düğümü değiştirmek için madenciliği duraklatın.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage(
      "Madencilik duraklatıldı",
    ),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "Sertifika bekleniyor",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("Madenciliğe hazır"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage("Makbuz kökü"),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage("Son bloklar"),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Bu oturumda son gözlemlenen etkinlikler",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Cihaz etkinleştiriliyor",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "Madencilik otomatik olarak yeniden bağlanacak.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage(
      "Yeniden bağlanıyor",
    ),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage(
      "Madencilik ödülleri",
    ),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "Doğrulanmış ödül verisi yok.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Bu düğüm blok doğrulamalarını ve sertifikaları bildirir, ancak ödül tutarlarını sağlamaz. Doğrulanan blok sayısı kazanç bakiyesi değildir.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Bildirilmedi",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Düğümü kaydet"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "Düğüm kaydedilemedi. Tekrar deneyin.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage(
      "Madencilik ayarları",
    ),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("Madenciliği ayarla"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Sertifikayı imzalayanlar",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Madenciliği başlat"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Başka bir düğüm seçip tekrar deneyin.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Doğrulama başarısı",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Kayıt zamanı"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Madencilik"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "İşlemler",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage("Sertifikasız"),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage(
      "Doğrulanan bloklar",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Sonraki"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Profili Düzenle",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Fotoğraf"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Lütfen Adres Girin",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Bu cihaz arka planda çalışan uygulamaları kısıtlar. Uygulama arka plandayken veya kapalıyken sohbet mesajlarını ve transfer bildirimlerini kaçırabilirsiniz.\n\nArka plan etkinliğine izin vermek için “Ayarlara Git”e dokunun, ardından bu uygulama için otomatik başlatmayı etkinleştirin.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Arka Plan Teslimatı Kısıtlanabilir",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "Bir daha hatırlatma",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage("Sonra"),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Ayarlara Git",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Anlık bildirimler devre dışı. Sohbet mesajlarını ve transfer uyarılarını kaçırabilirsiniz.\n\nLütfen sistem ayarlarından bu uygulama için bildirimleri etkinleştirin.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Bildirimler devre dışı",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage(
      "Şifreyi Tekrar Girin",
    ),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Şifre seçin (8~18 karakter)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Şifreyi Onayla",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("Uygulama Hakkında"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Güvenlik"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("İşlem"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Dil"),
    "search": MessageLookupByLibrary.simpleMessage("Ara"),
    "verification": MessageLookupByLibrary.simpleMessage("doğrulama"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Gizli ifademi kaybedersem, varlıklarım sonsuza kadar kaybolur.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifademi birine açıklar veya paylaşırsam, varlıklarım çalınabilir.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifademi güvende tutmak benim sorumluluğumdur.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage(
      "Kurtarma ifadesi yanlış.",
    ),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "İçe aktarmak istediğiniz cüzdanın kurtarma ifadesini girin.",
    ),
  };
}
