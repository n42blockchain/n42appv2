// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a cs locale. All the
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
  String get localeName => 'cs';

  static String m0(deviceName, os) =>
      "Váš účet byl právě přihlášen na ${deviceName} (${os}). Pokud jste to nebyli vy, doporučujeme změnit heslo.";

  static String m1(price) => "Aktuální cena: \$${price}";

  static String m2(symbol) => "Upozornění na cenu · ${symbol}";

  static String m3(s) => "Znovu odeslat v ${s}s";

  static String m4(message) => "Nákup se nezdařil: ${message}";

  static String m5(productId) => "Nákup úspěšný: ${productId}";

  static String m6(productId) => "Obnoveno: ${productId}";

  static String m7(value) => "Částka větší než ${value}.";

  static String m8(value) =>
      "Peněženka již existuje, název peněženky je \"${value}\"";

  static String m9(value) => "Zadejte částku vyšší než ${value}.";

  static String m10(value) => "Duplicitní adresa na řádku ${value}";

  static String m11(value) =>
      "Nedostatečný zůstatek: celková částka by přesáhla dostupné ${value}";

  static String m12(value) => "Neplatná adresa na řádku ${value}";

  static String m13(value) => "Neplatná částka na řádku ${value}";

  static String m14(value) => "Maximální počet příjemců ${value}";

  static String m15(token) => "Chcete-li pokračovat, schvalte ${token}";

  static String m16(impact) =>
      "Vysoký dopad na cenu (${impact})! Postupujte opatrně.";

  static String m17(secs) => "Platnost nabídky vyprší za ${secs}s";

  static String m18(value) => "Získejte až ${value} % APY";

  static String m19(value) => "Automatické obnovení každých ${value} sekund";

  static String m20(address) => "Účet ${address} přidán";

  static String m21(address, network) =>
      "Chcete tento účet hardwarové peněženky sledovat?\n\nAdresa: ${address}\nSíť: ${network}";

  static String m22(app) => "Aktuální aplikace: ${app}";

  static String m23(days) => "Před ${days} dny";

  static String m24(value) => "Import účtu: ${value} se nezdařil";

  static String m25(date) => "Naposledy připojeno: ${date}";

  static String m26(app) =>
      "Ujistěte se, že aplikace ${app} je otevřená ve vašem Ledgeru";

  static String m27(name) =>
      "Opravdu chcete odstranit „${name}“ z uložených zařízení?";

  static String m28(value) => "Získat ${value} bodů";

  static String m29(amount, symbol, network) =>
      "Vyžádejte si ${amount} ${symbol} na síti ${network}";

  static String m30(value) =>
      "Odstranit vlastní síť ${value}? Zůstávající prostředky v této síti už nebudou zobrazeny. Vaše aktiva v řetězci nejsou ovlivněna.";

  static String m31(max) =>
      "Poznámka je příliš dlouhá. Nejvýše ${max} bajtů (čínský znak zabírá 3 bajty).";

  static String m32(value) => "Odhad. plyn: ~${value} jednotky";

  static String m33(reason) => "Důvod: ${reason}";

  static String m34(value) => "Rozpojení ${value}d";

  static String m35(value) => "${value} zbývajících dní";

  static String m36(value) =>
      "Vysazení trvá ${value} dní. Vaše tokeny budou během této doby uzamčeny.";

  static String m37(value) => "Nemáte dostatek \"${value}\"";

  static String m38(value) => "Nepodařilo se získat účet „${value}“.";

  static String m39(value) => "Minimální ${value} XRP pro první přenos";

  static String m40(count) => "Přidat (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: 'Byl zjištěn 1 nový token', other: 'Byly zjištěny nové tokeny ${count}')} — klepněte pro kontrolu";

  static String m42(symbol, amount) =>
      "K odeslání ${symbol} musí být v této peněžence alespoň ${amount} TON na síťové poplatky. Nevyužité TON se vrátí.";

  static String m43(value) => "Nebyl přidán žádný řetěz ${value}.";

  static String m44(value) =>
      "${value} má nedokončené transakce, zkuste to prosím znovu později.";

  static String m45(value) => "Pro ${value} nebyla nalezena žádná adresa.";

  static String m46(value) => "Nedostatečný zůstatek ${value}.";

  static String m47(value, value1) =>
      "Každý účet XRP si musí rezervovat ${value} XRP (${value1} poklesy) jako základ, který nelze utratit.";

  static String m48(value, value1) =>
      "Pro každý objekt, který účet vlastní, se do rezervy přidá ${value} XRP (${value1} klesne).";

  static String m49(value, value1) =>
      "Tento účet vlastní objekty ${value}, což znamená, že je vyhrazen další ${value1} XRP.";

  static String m50(message) =>
      "Nepodařilo se vstoupit do místnosti\n${message}";

  static String m51(value) => "Nesprávný vzor, zbývá ${value} pokusů";

  static String m52(value) => "Nesprávný vzor, zbývá ${value} pokus";

  static String m53(value) =>
      "Úspěšně jste nastavili ${value} a zahájíte ověřování pomocí N42Wallet!";

  static String m54(value) =>
      "Připojte se k mé skupině ${value} na @N42Wallet a staňte se prvním těžařem řetězce Layer 1 a získejte kryptoměny do svého telefonu!";

  static String m55(value, value1) =>
      "Opravdu chcete zamknout ${value} N do ${value1} pro spuštění uzlu?";

  static String m56(value) => "Import se nezdařil: ${value}";

  static String m57(value) =>
      "K získání odměn je nutný zůstatek v sázce alespoň ${value}.";

  static String m58(value, value1) => "${value} N každý blok ${value1} vytěžen";

  static String m59(value) => "Musí být ${value} znaků";

  static String m60(symbol) => "Částka (${symbol})";

  static String m61(amount, symbol) => "Zůstatek: ${amount} ${symbol}";

  static String m62(label) =>
      "Prohlásit „${label}“ vítězem a vypořádat? Nelze vrátit.";

  static String m63(n) => "${n} min";

  static String m64(n) => "Výsledek ${n}";

  static String m65(label, pct) => "${label} vyhrává (${pct}%)";

  static String m66(shares, avg, after) =>
      "Odh. ${shares} podílů · prům ${avg}% · poté ${after}%";

  static String m67(reason) => "Výplata selhala: ${reason}";

  static String m68(label) => "Výsledek: ${label}";

  static String m69(n) => "Prodat ${n}";

  static String m70(value) => "${value} Nedostatečný zůstatek.";

  static String m71(value) => "${value} příchozí...";

  static String m72(value) =>
      "${value} vyměněné v aplikaci budou brzy distribuovány do vaší peněženky a nelze je tímto procesem prodávat. Lze jej použít ke spuštění uzlu.";

  static String m73(value) => "Max. ${value} znaků";

  static String m74(value) => "Řetězová aplikace ${value} je již podporována!";

  static String m75(value) =>
      "Řetězová aplikace ${value} je již podporována, chcete ji přidat?";

  static String m76(value) => "Odkaz na test adresy ${value} se nezdařil!";

  static String m77(value) =>
      "RPC hlásí Chain ID ${value}, které se neshoduje s hodnotou, kterou jste zadali.";

  static String m78(address, asset) =>
      "Adresa příjemce ${address} nemá povolené aktivum ${asset} (opt-in) a nemůže ho přijmout.";

  static String m79(spender, token) =>
      "Odebrat subjektu ${spender} oprávnění utrácet vaše tokeny ${token}? Odešle se transakce se síťovým poplatkem.";

  static String m80(action) => "Schválit ${action}";

  static String m81(name) => "${name} · Nastavení zobrazení aktiva";

  static String m82(index) => "Operace #${index}: neplatná adresa nebo částka";

  static String m83(amount, count) =>
      "Na dalších adresách této peněženky je ${amount} BTC (počet adres: ${count}). Může jít o adresy pro vrácení zbytku vytvořené jinou aplikací. Tato aplikace spravuje pouze první adresu.";

  static String m84(action) => "Potvrdit ${action}";

  static String m85(key) => "Veřejný klíč: ${key}";

  static String m86(count) => "Nalezená zařízení: ${count}";

  static String m87(name) => "Filtr ${name}";

  static String m88(name, gift) => "${name} poslal(a) ${gift}";

  static String m89(reason) => "Načtení se nezdařilo: ${reason}";

  static String m90(name) => "${name} se připojil(a)";

  static String m91(count) => "Diváci: ${count}";

  static String m92(value) => "Chybí nadřazený řetězec pro ${value}";

  static String m93(time) => "Uzavírá se za ${time}";

  static String m94(shares) => "Drženo: ${shares}";

  static String m95(amount, symbol) => "Objem ${amount} ${symbol}";

  static String m96(name) => "Odebrat ${name}?";

  static String m97(host) =>
      "Internacionalizovaný název hostitele RPC: ${host}\\nTento název se může podobat jiné službě. Ověřte si samostatně název hostitele v ASCII.";

  static String m98(amount, symbol, protocol) =>
      "Stakovat ${amount} ${symbol} přes ${protocol}? Z vaší peněženky se odešle on-chain transakce.";

  static String m99(name, decimals) => "${name} · ${decimals} desetinných míst";

  static String m100(asset, contract, address) =>
      "Aktivum ${asset} (${contract}) nebylo přidáno k účtu ${address}.";

  static String m101(imported, skipped) =>
      "Peněženky importovány: ${imported}. Přeskočeno: ${skipped}.";

  static String m102(value) => "Zůstatek: ${value}";

  static String m103(value) => "Základní poplatek: ${value} Gwei";

  static String m104(value) => "Schránka se automaticky vymaže za ${value}s";

  static String m105(value) => "Řádek ${value}: chybějící pole";

  static String m106(value) => "${value} dní";

  static String m107(value) => "Připojeno k ${value}";

  static String m108(value) => "Poplatek za síť: ${value}";

  static String m109(value) => "${value} hod.";

  static String m110(value) => "Import platných příjemců (${value})";

  static String m111(quote, base) => "Limitní cena (${quote} za ${base})";

  static String m112(value) => "Limit ${value}";

  static String m113(value) => "Trhy (${value})";

  static String m114(value) => "Minimální zůstatek: ${value}";

  static String m115(value) => "Objednávky (${value})";

  static String m116(value) => "Pozice (${value})";

  static String m117(value) => "Příjemci: ${value}";

  static String m118(value) => "Token nalezen: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "Transakce: ${value}";

  static String m121(valid, issues) => "Platné: ${valid}. Chyby: ${issues}.";

  static String m122(value) => "… a ${value} dalších chyb";

  static String m123(volume, interest) => "Objem: ${volume} · OI: ${interest}";

  static String m124(value) => "Peněženka ${value}";

  static String m125(value) => "Aktualizováno před ${value}h";

  static String m126(value) => "Aktualizováno před ${value}m";

  static String m127(number) => "Blok č. ${number}";

  static String m128(index) => "Zařízení ${index}";

  static String m129(value) => "${value} ms";

  static String m130(count) => "Transakce: ${count}";

  static String m131(value) => "0~${value} znaků";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Upravit"),
    "Verification": MessageLookupByLibrary.simpleMessage("Ověření"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Informace o adrese",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Úspěšně zkopírováno"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Kopírovat adresu"),
    "descO": MessageLookupByLibrary.simpleMessage("Popis (volitelné)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Změnit heslo",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Rozumím"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Přihlášení nového zařízení",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Ověřte přes jiný server RPC.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "Odeslat podepsaný převod",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Nová výzva (5 min)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Ověřit podporu sítě",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce použito. Záznam odstraněn. Před další platbou ověřte výsledek.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Neplatný nebo vypršený důkaz či podpis",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Pouze N42 s aktivním Falcon. Na jiných sítích hrozí ztráta prostředků. Bez personal_sign, EIP-712 a permit.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage(
      "Důkaz vlastnictví adresy",
    ),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Znovu odeslat stejnou podepsanou transakci",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Podepsat výzvu",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage("Podpis ověřen"),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Ověřit důkaz adresy",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "Ověřit podepsaný převod",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Soubor"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Přidat derivační cestu",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Vymazat"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage(
      "Vymazat hledání",
    ),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Vymazat text"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Zavřít"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage(
      "Exportovat klíč",
    ),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Svítilna"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("Vpřed"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Seskupit podle kolekce",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage("Skrýt heslo"),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Nová karta"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Předchozí"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage(
      "Prohodit tokeny",
    ),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "Posunout dolů",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "Posunout nahoru",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Zobrazit heslo",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Zastavit"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage(
      "Prohodit směr",
    ),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Karty"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Uložená zůstatek · selhalo aktualizování",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Známá zůstatek",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Pouze zůstatky na hlavní síti. Chybějící nebo neúspěšné síťové dotazy se nezapočítávají jako nulový zůstatek.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Zůstatky podle sítě",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "Žádný aktivní hlavní účet pro tuto síť",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Zůstatek nebyla načtena",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage(
      "Otevřít síť",
    ),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Tento aktivum již není k dispozici v vybrané peněžence. Vraťte se do peněženky a vyberte aktivum.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Jde výše ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Pokles pod ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Upozorněte mě na cenu",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage(
      "Povolit toto upozornění",
    ),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Zadejte platnou cenu vyšší než 0",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Odebrat"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Nastavit upozornění"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Cílová cena (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage(
      "Aktualizovat upozornění",
    ),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "Tokeny lze posílat pouze v rámci stejné sítě. Odesílání z jiných sítí může vést ke ztrátě.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage(
      "Skenujte pro příjem",
    ),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Otevřete block explorer, abyste zobrazili činnost této chytrého účtu na blockchainu.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Verze, webová stránka a podpora",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se načíst historii transakcí.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Místní historie transakcí ve vašich peněženkách. Otevřete aktivum, abyste synchronizovali jeho nejnovější aktivitu.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("všechny"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Povolení výdaje pro",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Kontrakt tokenu",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage("Hromadná převod"),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Odeslat více příjemcům nebo importovat CSV",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Biometrická autentizace",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Nastavení Face ID / otisku prstu",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Spravujte relace; odpojení neodebírá schválení tokenů.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage(
      "Zobrazovaná měna",
    ),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "Hodnoty portfolia jsou nyní zobrazeny v amerických dolarech.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se načíst pozice v DeFi. Tapněte pro opakování.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "Načítání pozic v DeFi…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "Pozice v DeFi",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Jazyk rozhraní aplikace",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Exportujte šifrovanou zálohu peněženky",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Aktuální sazba finančního příspěvku",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage(
      "Sledovač poplatků za síť",
    ),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Poplatky za síť a upozornění na ceny",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage(
      "Hardwarová peněženka",
    ),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("Načíst více"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Hlavní síť"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Spravujte svou peněženku a nastavení",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Vytvářejte, importujte a spravujte peněženky",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage(
      "Odhadovaná cena",
    ),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Maximální páka",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Spravujte sítě a koncové body RPC",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage(
      "Otevřené závazky",
    ),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Cena z oráku",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Ověření a ochrana peněženky",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "Nabídka směnného kurzu se změnila nebo vypršela. Před potvrzením si prosím zkontrolujte nejnovější nabídku směnného kurzu.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("Ohodnoťte N42"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "Otevřete obchod s aplikacemi",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Uložené adresy příjemců",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("Zobrazit méně"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Testovací síť"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Vzhled a režim zobrazení",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage(
      "Objem za 24 hodin (USD)",
    ),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Správa peněženek",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Automaticky připojovat jen ověřené DApp. Podpis vždy vyžaduje potvrzení.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Vyberte, co chcete z prohlížeče odstranit",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Vymazat údaje o prohlížení",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Zkontrolovat a odebrat přístup webů",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Připojení a zabezpečení",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "Soubory v mezipaměti",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Soubory cookie a úložiště webů",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Historie vyhledávání",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Weby v prohlížeči",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage(
      "Zadejte prosím adresu URL",
    ),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage("Zadejte popis"),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Prohlížeč"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Vymažte mezipaměť prohlížeče",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "Připojte DApp automaticky",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Zavřete vše"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Hotovo"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Historie"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Vymazat celou historii",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "Vymazat celou historii prohlížení?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage(
      "Historie vymazána",
    ),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("dnes"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("včera"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("Objevte DApps"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("Populární"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("Most"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Záložky"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Nástroje"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Dosud nebyly přidány žádné záložky",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("Záložka"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Jméno"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage("Zadejte jméno"),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Popis"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "Žádné připojené DApp",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Soukromí a data",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Odebrat přístup všem připojeným webům v prohlížeči?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "Odebrat tomuto webu přístup? Pro zobrazení adresy peněženky bude muset znovu požádat o povolení.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Vyberte alespoň jednu položku ke smazání",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("souhlas"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage(
      "Zpráva byla smazána",
    ),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("Transakce"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Připojte se"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage("Dostupné sítě"),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("Znamení zprávy"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("Připojování"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Párování, čekejte prosím.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Odpojit"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Odmítnout"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage(
      "Blokováno",
    ),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage("Pozor"),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("Bezpečný"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage("Ověřeno"),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Vyberte výdajovou hlavní peněženku pro tuto síť. Peněženky jen pro sledování nemohou podepisovat výměny.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "Parametry transakce jsou neplatné nebo došlo k selhání provedení. Obnovte nabídku cen výměny a zkuste to znovu.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "Výměna byla odeslána, ale historie nemohla být aktualizována. Neposílejte ji znovu.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Poplatky za síť jsou účtovány tímto chytřím účtem.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Účet pro výdaje",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Použít chytrý účet",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("ID chatu"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Sdílejte ID chatu, aby vás přátelé našli.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage("Znovu odeslat kód"),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage(
      "Tipy pro biometrické skenování",
    ),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Naskenujte svůj otisk prstu nebo obličej pro ověření.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("Tipy"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Nastavit"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Chcete-li pokračovat, naskenujte svůj obličej nebo otisk prstu.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Návrat"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "Naskenujte QR kód aplikací Google Authenticator",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "Nebo zadejte klíč ručně:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "Zadejte 6místný ověřovací kód",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Pro potvrzení každého převodu je vyžadován Google Authenticator.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Nesprávný kód, zkuste to znovu",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator není nakonfigurován",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Propojení úspěšné",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage(
      "Vymazat datum",
    ),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Exportovat odpovídající lokální záznamy (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se exportovat historii transakcí. Zkuste to prosím znovu.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "Filtrování a export do CSV zahrnují všechny odpovídající záznamy uložené na tomto zařízení. Otevřete aktivum, abyste synchronizovali novější činnost na blockchainu.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Profil"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Novinky"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Ověření"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Pozvěte přítele"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Trhy"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("Zrušeno"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte připojení k síti a zkuste to znovu",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "Žádné produkty k dispozici",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage("Obnovit nákupy"),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage("Obnovení nákupů…"),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Zkusit znovu"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "Obchod není dostupný",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Koupit"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("Odebrání se nezdařilo!"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Limit plynu"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("Už ne"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Načítání "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Adresář"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Import peněženky"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Spravovat"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Nová adresa"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Smazat"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Uložit"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Kopírovat"),
    "g_key_12": MessageLookupByLibrary.simpleMessage(
      "Vytvořit/Importovat peněženku",
    ),
    "g_key_126": MessageLookupByLibrary.simpleMessage("téma"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("Systém"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Světlo"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Tmavý"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Seznam peněženek"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Žádná data"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Částka není platná"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Hlavní peněženka"),
    "g_key_140": MessageLookupByLibrary.simpleMessage("Transakce úspěšná"),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Nesprávné heslo"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Testovací síť"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Hlavní síť"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Jazyk systému"),
    "g_key_15": MessageLookupByLibrary.simpleMessage(
      "Nastavit jako hlavní peněženku",
    ),
    "g_key_155": MessageLookupByLibrary.simpleMessage("Adresa peněženky"),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Skenováním zkopírujte adresu",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Přidat"),
    "g_key_16": MessageLookupByLibrary.simpleMessage(
      "Vyberte Ověřit peněženku",
    ),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Symbol"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Vložit"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Vyberte Řetězec"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("Transakce se nezdařila"),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Toto je adresa mé peněženky",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Jiné"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("Úspěšně uloženo"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Úspěch"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "Opravdu chcete smazat peněženku?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Aktivní"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Nemáte oprávnění pro přístup ke kameře.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Průzkumník"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Max"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Aktiva"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("Kniha je prázdná!"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("Přehled transakcí"),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "chyba odkazu, znovu naskenujte QR kód.",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Upravit heslo"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Staré heslo"),
    "g_key_208": MessageLookupByLibrary.simpleMessage(
      "Synchronizace zůstatků...",
    ),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Soukromý klíč"),
    "g_key_21": MessageLookupByLibrary.simpleMessage("Zadejte heslo peněženky"),
    "g_key_210": MessageLookupByLibrary.simpleMessage("Chyba soukromého klíče"),
    "g_key_213": MessageLookupByLibrary.simpleMessage("Informace o trhu"),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage("Heslo se neshoduje."),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Rovnováha"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("Přidání se nezdařilo!"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Příjem"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Přenést"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("Komu"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("Naskenujte QR kód"),
    "g_key_41": MessageLookupByLibrary.simpleMessage(
      "Zadejte adresu peněženky",
    ),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Disponibilní zůstatek"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Částka"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage(
      "Na pokrytí této transakce není k dispozici dostatek finančních prostředků.",
    ),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Odeslat"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("Načtení se nezdařilo!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Peněženka"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Vytvořit"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("Od"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Potvrďte"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("Zrušit"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Všechny tokeny"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Nastavení"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Účet byl úspěšně vytvořen",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Podrobnosti o účtu",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage("Název účtu"),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Zadejte název účtu",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage("Typ účtu"),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Aktivní"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "Přidejte svou první operaci",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "Přidat operaci",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Počítám adresu...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Adresu se nepodařilo vypočítat. Zkuste to prosím znovu.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Schválit"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("Dávka"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Atomové provedení",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Provádějte více operací najednou",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Odešlete více transakcí v jedné operaci",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "Dávkové provedení se nezdařilo",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "Žádné uložené šablony",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Dávkové operace",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Ušetřete plyn",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Uložit jako šablonu",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Odesílání...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Dávka byla úspěšně odeslána",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Načíst šablonu",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Název šablony",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Zadejte název šablony",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Šablona uložena",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage("Šablony"),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Dávková transakce",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Schválení a výměna v jedné transakci – žádné další dvoufázové potvrzování",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Dávkové akce jedním kliknutím",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Sponzorujte transakce nebo plaťte poplatky s tokeny ERC-20 namísto ETH",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Plaťte plyn libovolným tokenem",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Obnovte přístup prostřednictvím důvěryhodných kontaktů, pokud ztratíte svůj soukromý klíč",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Sociální zotavení",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Modulární chytrý účet ERC-7579 s podporou transakcí bez plynu",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("podle"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("řetěz"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("ID řetězce"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Změna"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte stav",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage("Již brzy"),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Toto je kontrafaktuální adresa. Bude nasazena při vaší první transakci.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Vytvořte si chytrý účet",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "Vytvořte si svůj první chytrý účet",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Vytvořit klíč relace",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Vytvořeno"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("Vlastní"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "Účet bude nasazen automaticky při vaší první transakci",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Nasazeno"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage("Nasazování..."),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "K nasazení dojde automaticky při vaší první transakci.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Zažijte novou generaci účtů Ethereum s vylepšenými funkcemi",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Podrobnosti"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "Hybridní EOA/chytrý účet – není potřeba žádné nasazení",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("Chyba"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Odhadovaný plyn",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Spustit dávku",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage(
      "Platnost vypršela",
    ),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Platnost vyprší"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Továrna"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("ZDARMA"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Odhad plynu se nezdařil, používá se výchozí",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage(
      "Platba za plyn",
    ),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Možnosti platby za plyn",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Sponzorovaný plyn",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Bez plynu"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Bezplynové transakce a dávkové operace",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "Modulární účet s podporou pluginů od ZeroDev",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Štítek"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Poslední aktivita",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "Moje chytré účty",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Zatím žádné chytré účty",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Vašemu filtru neodpovídají žádné účty",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "Nebyly přidány žádné operace",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Žádné klíče relace",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage("Nenasazeno"),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Vytvořte si chytrý účet (zdarma, není potřeba ETH)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Financujte to – získejte jakýkoli token EVM",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Transakce bez plynu s Paymaster",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Operace"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("vlastník"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Plaťte benzín žetonem",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "Plaťte plyn svým ETH",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage("Platit pomocí"),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "Plaťte pomocí ETH",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "podporovány řetězy",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Kontrola dostupnosti...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Krytí řetězu",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "Vyberte, jak chcete platit transakční poplatky za plyn",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Odhad. náklady",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se načíst možnosti plynu",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage(
      "Zkuste to znovu",
    ),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Sponzorování poplatků za pohyb (gas) ještě není k dispozici. Prosím, platte poplatky za pohyb z vašeho zůstatku.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage(
      "Čeká na vyřízení",
    ),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("Povolení"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Adresa náhledu",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Připraveno"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Přijmout adresu",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("Zkuste to znovu"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("Odvolat"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "Opravdu chcete tento klíč relace zrušit? Autorizovaný DApp již nebude moci provádět transakce.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Zrušit klíč relace",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Místní záznam relace odvolán",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage("Odvoláno"),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Rušení klíče relace...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Účet s více podpisy s pokročilými funkcemi zabezpečení",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("uloženo"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage(
      "Vyberte Řetězec",
    ),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Vyberte Paymaster",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Vybráno"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Odesílejte tokeny pomocí svého chytrého účtu",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "Transakce se nezdařila",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 den"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 hodina"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 dní"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 dní"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "např. 100,00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Maximální částka",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Rozumím oprávněním tohoto klíče",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Komunikujte se schválenými smlouvami DApp",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se vytvořit klíč relace",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Místní záznam relace uložen",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "např. Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Název štítku / DApp",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Podrobnosti klíče relace",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Platí pro",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Vysoké riziko – důvěřujte pouze ověřeným DApps",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage(
      "Klíče relace",
    ),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Pouze místní záznamy. Oprávnění na blockchainu se nemění.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "Přístup DApp",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Plná kontrola",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Pouze odeslat",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Vysoké riziko",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Nízké riziko",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Střední riziko",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Před potvrzením zkontrolujte oprávnění",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "Vyberte Úroveň oprávnění",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Přeneste tokeny v rámci stanoveného limitu",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Základní chytrý účet s jedním vlastníkem – doporučeno pro většinu uživatelů",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Chytré účty",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Chytrá peněženka",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Limit útraty",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Sponzorováno (zdarma)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage("Chytrý účet"),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage("Celkový plyn"),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage("Transakce"),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage("Zobrazit vše"),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Adresa"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage("Zadejte jméno"),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Zadejte prosím adresu",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Vyberte prosím typ mince",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage("Upravit adresu"),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage("Úspěšně smazáno"),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Vyberte Coins"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Hledat mince"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Pokročilé funkce",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("Aktivní"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Objevit"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage(
      "Rozdělit",
    ),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage("Ukončeno"),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "Žádné ověřené kampaně nejsou k dispozici",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage(
      "Čeká na vyřízení",
    ),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Zdroje"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Otevřete Zdroje, abyste procházeli adresáře kampaní spravované poskytovateli.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Kampaně třetích stran mohou být škodlivé. Před podepsáním ověřte doménu projektu a podrobnosti transakce.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage("Airdropy"),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage(
      "Naplánováno",
    ),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("OBLÍBENÉ"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("ŽIVĚ"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Přidat příjemce",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Vysílání...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage(
      "Vymazat vše",
    ),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Potvrďte dávkový přenos",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Pokračujte"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "Formát CSV: adresa, částka, štítek",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("Hotovo"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Odhad plynu...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "Dávkový přenos podporuje pouze řetězce EVM",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage(
      "Exportovat CSV",
    ),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Nápověda k dávkovému přenosu",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage(
      "Importovat CSV",
    ),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "Poznámka je volitelná",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Použijte Multicall3 pro nižší poplatky za plyn",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "Žádné podporované tokeny",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage("Příjemci"),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Vyberte Token",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Odešlete tokeny na více adres v jedné transakci",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage(
      "Podepisování...",
    ),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Přejetím doleva odeberete příjemce",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage("Dávkový přenos"),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Celková částka",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "Adresa Block Exploreru (volitelné)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Řetěz není podporován",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage(
      "Nejlevnější",
    ),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Obdržíte (odhadem)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage(
      "Nejrychlejší",
    ),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage(
      "Získejte cenovou nabídku",
    ),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Historie mostu",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "Nejsou k dispozici žádné trasy",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage(
      "Doporučeno",
    ),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("Obnovit"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Trasa"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Vyhledávací řetězec...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("Vyberte"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Vyberte Token",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage("Skluz"),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Dokončeno",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "Probíhá",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "Čeká na vyřízení",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Most"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Most se nezdařil",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "Transakce čeká na vyřízení",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Most úspěšný",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Zamčeno do",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Před odesláním zpětného odkupu ověřte, že doba uzamčení vypršela.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC stále zamčené",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage(
      "Uplatněte vBTC",
    ),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Odemčeno – připraveno k uplatnění",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Chápu rizika a chci pokračovat",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Pokračujte ke sázce",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Jak to funguje",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC bude uzamčen, dokud nevyprší časový zámek. Dokončete proces vytyčování v níže uvedeném rozhraní.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "Vaše BTC budou uzamčeny po celou dobu sázek. Předčasný výběr není možný.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "Zámek je vynucený bitcoinovým OP_CHECKLOCKTIMEVERIFY (CLTV) a nelze jej obejít.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Riziko inteligentní smlouvy: i když je protokol auditován, není zcela bez rizika.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Minimální vklad: 0,001 BTC. Minimální doba uzamčení: 0,125 dne (~3 hodiny).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Varování před riziky",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "Váš BTC je uzamčen na 2-z-2 multisig adrese s časovým zámkem (CLTV), zabezpečený vaším klíčem a klíčem kanystru N42.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "Uzamkněte své BTC",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Po potvrzení na řetězci je vBTC vyražen do vaší peněženky v poměru 1:1.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "Vytvořit vBTC",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Držte vBTC, abyste získali odměny za sázky. vBTC je také použitelný v protokolech DeFi.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Získejte odměny",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Když uplyne doba uzamčení, vypalte své vBTC, abyste získali své původní BTC zpět.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Uplatnit po odemknutí",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "Vlastní úschova BTC",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Rozumím"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. Vyberte token s podporou NFT",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. Přejděte na kartu NFT",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Vyberte NFT, který chcete vypálit",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. Klepněte na tlačítko \"Vypálit\".",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("kroky:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Chcete-li vypálit NFT, přejděte na stránku s podrobnostmi o NFT a klepněte na tlačítko „Vypálit“.",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Běžné sítě (kliknutím vyplnit)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Tento řetězec zatím nepodporuje převody, zůstaňte naladěni",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Všechna aktiva jsou nižší než 1 USD",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Ostatní aktiva",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Klepnutím zobrazíte vše",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("Nedávné"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage("Účet"),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Tato stránka žádá o zobrazení vaší adresy peněženky a navrhuje transakce. Nemůže přesouvat prostředky bez vašeho schválení.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Připojit peněženku",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Toto zařízení je pravděpodobně rootované nebo má jailbreak. Používání peněženky na zařízení s narušeným zabezpečením zvyšuje riziko krádeže klíčů a neoprávněného přístupu. Postupujte opatrně.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Upozornění na bezpečnost zařízení",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "Schváleno! Pokračujte klepnutím na Vyměnit.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Přesná částka",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Neomezené",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Neomezené schvalování: router může tento token utratit kdykoli. Standardní postup, ale nese riziko, pokud je smlouva ohrožena.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage("Schvalování…"),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage(
      "Nejlepší trasa",
    ),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "Nejlepší zdroj",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("řetěz"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Potvrďte Swap",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage(
      "Odhad plynu",
    ),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "Historie DEX",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "Min. Přijato",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("Žádné žetony"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné tokeny",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Cenový graf",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage("Vliv ceny"),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Nabídka se nezdařila",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "Služba nabídky směnného kurzu je dočasně nedostupná. Zkuste to prosím později.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Vyhledávací symbol / jméno / adresa",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("Vyberte"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Maximální skluz",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Potvrzeno",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se",
    ),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "Čeká na vyřízení",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage("Citováno"),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Vyměňte"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Výměna byla úspěšně odeslána",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "Služba tokenů je nedostupná. Zobrazuje se omezený offline seznam.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Výměna blokována: adresa routera není rozpoznána. Pro vaši bezpečnost byla tato transakce zrušena.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Vy platíte"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("Přijímáte"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Aktivní produkty",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage("Dávka"),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage("Nejlepší APY"),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Spálit"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("Koupit N"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "Koupit N s protokolem N42",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Najděte ověřené kampaně třetích stran",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Křížový převod",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Denní body na blockchainu",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("Výměna DEX"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("plyn"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Začněte vytyčovat",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "Načítání APY...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("Těžba"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage("Vydělávejte více"),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Nativní Solana vytyčování",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Žádné aktivní pozice",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Získejte odměny účastí na těžbě uzlů",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage(
      "Perpetuální futures",
    ),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Rychlé nástroje",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage(
      "Doporučeno",
    ),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Vyberte Typ výměny",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Vložit",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "Získávejte denní výnos na USDC / USDT / DAI",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "V současnosti nejsou k dispozici žádné trhy s stabilními mincemi",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Výdělek z stabilních mincí",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "Vsaďte ETH s Lidem",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Vyměňte"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("Vydělávejte"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Celkový výdělek",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage("Zobrazit vše"),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Vyřešená adresa byla aktualizována",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("Pokročilé"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage(
      "Roční poplatek",
    ),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("K dispozici"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage(
      "Základní cena",
    ),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Kontrola dostupnosti...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("Zavázat se"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "Závazek se nezdařil",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "Závazek registrace vypršel. Spusťte prosím proces registrace znovu.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage(
      "Zavazování...",
    ),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Potvrďte obnovení",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Potvrdit a odeslat",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Potvrďte rozlišení ENS",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Adresa zkopírována",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Aktuální expirace",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage(
      "zbývající dny",
    ),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "Zaregistrujte a spravujte svá .eth doménová jména",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "Zjištěn název ENS",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage(
      "Platnost vypršela",
    ),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage(
      "Platnost vyprší",
    ),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Prodloužit registrační období",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("Nepodařilo se"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Dokončování registrace",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "Začněte s ENS",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "Získejte své jméno .eth",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Neplatná adresa (musí být 0x + 40 hexadecimálních znaků)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Neplatný název ENS",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage("je nyní vaše!"),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Během registrace mějte aplikaci otevřenou",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Spravujte svou identitu Web3",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Minimálně 3 znaky",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage("Moje domény"),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("Název ENS"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage(
      "Nová platnost",
    ),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Adresa nového vlastníka",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Zatím žádné domény",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("vlastník"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Čekejte prosím",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Prémiové jméno",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Rozdělení cen",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Primární"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Primární název byl úspěšně nastaven",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "Zpracovává se...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "Zaregistrujte ENS",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage(
      "Zaregistrujte se",
    ),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "Vaše decentralizovaná identita na Ethereu",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "Registrace se nezdařila",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Zaregistrujte se nyní",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Registrace...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Informace o registraci",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Registrační období",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Povolit připomenutí vypršení platnosti",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "Informujte 30, 7 a 1 den před vypršením platnosti",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Obnovit"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Prodlužte si registraci domény",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Obnova úspěšná",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Adresa vyřešena",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "Řešení ENS...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Hledat"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Najděte dostupná jména .eth",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Vyhledejte jméno .eth",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Zadejte název ENS pro vyhledávání",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Vyhledávání a registrace",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage(
      "Hledat ENS",
    ),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "Nelze odeslat na vlastní adresu",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Ethereum Name Service",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Nastavit jako primární",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Standardní název",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Spusťte registraci",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("Krok 1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("Krok 2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("Krok 3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Vytvořte subdoménu",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Subdoména vytvořena",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Smazat subdoménu",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Tato subdoména bude trvale smazána.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Subdoména smazána",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Zatím žádné subdomény",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Používejte pouze písmena, čísla a pomlčky",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Štítek subdomény",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "např. blog, pošta, aplikace",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Adresa vlastníka",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Chcete-li použít aktuální peněženku, ponechte prázdné",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("Subdomény"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("Úspěch!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage("Návrhy"),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Textové záznamy",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage("manažer ENS"),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("Celkem"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Přenést"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Převést vlastnictví na jinou adresu",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Přenos byl úspěšný",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "Přenos je nevratný. Ujistěte se, že adresa nového vlastníka je správná.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Zkuste jiné jméno",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "Registrace ENS je dvoufázový proces",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "Není k dispozici",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("Počkejte"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "Čekací doba zabraňuje útokům zepředu",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Čekací doba brání předběhnutí",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("čekání..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Než budete pokračovat, ověřte vyřešenou adresu. Názvy ENS mohou být převedeny nebo změněny jejich vlastníkem.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("rok"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("let"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "Vaše identita",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "Chyba analýzy dat odpovědi!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Chyba Dio"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "Chyba syntaxe požadavku",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "Neoprávněný, přihlaste se prosím",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage("Přístup odepřen"),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("Chyba požadavku"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage(
      "Časový limit požadavku vypršel",
    ),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage("Nenormální server"),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Služba není implementována",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("Chyba brány"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "Služba není k dispozici",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage(
      "Časový limit brány",
    ),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "Verze HTTP není podporována",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "Požadavek se nezdařil, kód chyby:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "Systém je zaneprázdněn, zkuste to znovu později",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "Frekvence požadavků je příliš vysoká",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage(
      "Dekódování se nezdařilo",
    ),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "Transakce je již v řetězci",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "Chyba konfigurace certifikátu!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "Chyba konfigurace stavového kódu!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage("Neznámá chyba!"),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "Vypršel časový limit síťového připojení, zkontrolujte nastavení sítě!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "Server je abnormální. Zkuste to znovu později!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "Požadavek byl zrušen, požádejte prosím znovu!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage(
      "Export úložiště klíčů",
    ),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage(
      "Tipy pro zálohování",
    ),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "K uložení použijte nástroj pro správu hesel.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Zkopírováno"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      "Kopírování zrušeno",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      "Identifikační peněženka",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "Zašifrovaný soubor soukromého klíče.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      "Způsob importu",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "Soubor úložiště klíčů",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Zadejte informace o úložišti klíčů.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Exportovat soukromý klíč",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Získání úložiště klíčů a hesla poskytne držiteli plnou kontrolu nad aktivy peněženky.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Pečlivě zaznamenejte a uložte na bezpečném místě. Uchovávání více fyzických kopií je nejbezpečnější způsob ukládání.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Pokud se váš soukromý klíč ztratí, nelze jej získat. Fyzicky jej zálohujte a bezpečně uložte.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Uložit offline",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "Neukládejte do žádné poštovní schránky, poznámkového bloku, síťového disku nebo chatovacího softwaru, který není bezpečný.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "Neposílejte jej přes síť",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Nikdy jej neposílejte síťovými nástroji. Pokud jej získají hackeři, ztrátu nelze napravit.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "K uložení použijte nástroje",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Chápu, že kdokoli, kdo získá tento soubor a heslo, má plnou kontrolu nad mými prostředky – ztráta je trvalá a nenahraditelná",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Pro potvrzení exportu zadejte heslo peněženky",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Chcete-li zobrazit soukromý klíč, zadejte heslo peněženky",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Filtr"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage(
      "Upozornění na plyn",
    ),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Upozornit, když je nahoře",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Upozornit, když je níže",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Uložit"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Práh (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage(
      "Základní poplatek",
    ),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("Vlastní"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Rychle"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Ceny plynu se mění v závislosti na poptávce sítě. Nižší plyn = pomalejší potvrzení, vyšší plyn = rychlejší potvrzení.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage(
      "Maximální poplatek",
    ),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage(
      "Síť je zaneprázdněná",
    ),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage(
      "Síť je nečinná",
    ),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Síť je normální",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage(
      "Cenový trend",
    ),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Přednostní poplatek",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Ceny plynu v reálném čase",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage(
      "Nastavení plynu",
    ),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Pomalu"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Standardní"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage(
      "Sledování plynu",
    ),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Účet již importován",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Přidat"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage("Přidat účet"),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Adresa zkopírována",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Před připojením se ujistěte, že je zařízení odemčeno a že je povoleno Bluetooth.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte aplikaci",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Připojte nové zařízení",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Připojit Keystone (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Připojit Ledger (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Připojit Trezor (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Připojeno"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage(
      "Připojování...",
    ),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("Odpojit"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Vraťte se zpět"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Připojit Keystone",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "Naskenujte tento QR kód svým zařízením Keystone a podepište transakci",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage(
          "Namiřte fotoaparát na QR kód zobrazený na vašem zařízení Keystone",
        ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Naskenovat podpis Keystone"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Naskenujte QR kód ze svého zařízení Keystone a importujte účty",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Klepnutím naskenujete odezvu Keystone",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("Načíst více"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Načítání účtů...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "Pokud budete vyzváni, potvrďte na svém zařízení",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné účty",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "Momentálně není otevřená žádná aplikace",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Zařízení není připojeno",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "Nepřipojeno",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Odebrat"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Odebrat zařízení",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Uložená zařízení",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Podporovaná zařízení",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("dnes"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "Připojení k Trezoru se nezdařilo. Ujistěte se, že je USB připojeno.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Připojit Trezor",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor se úspěšně připojil",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Připojování k Trezoru...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Připojte své zařízení Trezor pomocí kabelu USB a odemkněte jej",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Zobrazit účty",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Účty peněženky",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("včera"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Aktuální měnová peněženka již existuje.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "Úložiště klíčů nelze přečíst",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage("Úložiště klíčů"),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Přihlaste se"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Odhlásit se"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "Opravdu chcete aplikaci ukončit?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Dostupné body",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Dnes přihlášen",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Přihlásit se",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage(
      "Hotovo",
    ),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "Přihlášení selhalo",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Přihlášení potvrzeno na N42",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Kopírovat"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Denní přihlášení",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Žebříček je prázdný",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Historie"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Sdílet váš odkazový kód",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Pozvat přátele",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Žebříček",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Žádná historie bodů",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Zatím žádné odkazy. Sdílejte svůj kód, abyste začali.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "Žádné odměny nejsou k dispozici",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "Žádné úkoly nejsou k dispozici",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Žádná aktivní peněženka",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Body mimo blockchain",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage("Odkazy"),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage("Odměny"),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Úkoly"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Body"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Celkem získáno",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Služba není k dispozici",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Použito"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Cvrlikání"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Prohlížeč"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("telegram"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Nesoulad"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("Youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("Tržní kapitalizace"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("Objem obchodování"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Celková nabídka"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("V oběhu"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("O"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("více"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Odkazy"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("webové stránky"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Správa řetězců",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage(
      "K dispozici",
    ),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Vyžaduje vytyčování",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Zadejte počáteční frázi",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("Podpis"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Nejprve zadejte zprávu",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage(
      "Podpis selhal",
    ),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "Zadejte zprávu k podepsání",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("Podpis"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage(
      "Podpis zprávy",
    ),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "Podpis zprávy je pro tuto řetězec zatím nepodporován",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Podepisujte pouze zprávy, kterým plně důvěřujete. Zákeřná zpráva může být použita k autorizaci akcí ve vašem jménu.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("Celkem"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Jméno"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Zpět"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("Transakce odeslána"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Neplatná adresa peněženky",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Rovnováha"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Tato akce je nevratná. NFT bude odeslán na adresu pro vypalování.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("Vypálit NFT"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Kolekce"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("Smlouva"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage("Popis"),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "Načtení NFT se nezdařilo. Klepnutím to zkuste znovu.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("všechny"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("Video"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("Podlaha"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("Galerie NFT"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage("Skrýt spam"),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage("Nápis #"),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné NFT",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "Není k dispozici žádný odkaz na průzkumníka",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "Přehrávání videa není podporováno",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("Ordinální"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "Pořadové převody zatím nejsou podporovány",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("množství"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Hledejte podle jména nebo sbírky",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("Odeslat NFT"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Solana NFT převody se blíží",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage("ID tokenu"),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("Typ"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("Ostatní"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Hesla se neshodují",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Pouze pro čtení tržních dat. Umístění objednávek není v této verzi podporováno.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Vyberte z galerie telefonů",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("Veřejný klíč"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Požadavek na platbu",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage(
      "Odstranit síť",
    ),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Resetovat"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Zkusit znovu"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "Token nebo řetězec požadavku na platbu není v této peněžence",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Použijte Pozor",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Kontrola zabezpečení smlouvy...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Zjištěno vysoké riziko",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Smlouva ověřena jako bezpečná",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage(
      "Poznámka / Poznámka",
    ),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Poznámka / Poznámka (volitelné)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage("Sdílejte QR kód"),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage("Sdílejte odkaz"),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Metoda sdílení",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Odhadované změny zůstatku",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "Transakce se pravděpodobně nezdaří",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "Simulace transakce…",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "Simulace transakce proběhla úspěšně",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Simulace není pro tuto síť dostupná",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Povídání"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("Aktivní"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Aktivní pozice",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Částka"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Částka ke zrušení",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage("Prům. APY"),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "Transakce byla vytvořena, ale odesílání přes peněženku pro tuto síť ještě není podporováno.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("Komise"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Odhad. Denní odměna",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Odhad. Roční odměna",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Přejděte na Swap",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Likvidní staking",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("Tekutý"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Váš tekutý token lze obchodovat přímo na DEX. Použijte Swap k výměně zpět za nativní aktivum.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Minimální sázka",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "Žádné aktivní pozice ke zrušení sázky",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage("Žádný zámek"),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Zatím žádné sázkové pozice",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné validátory",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Adresa peněženky není k dispozici",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Celkový přehled sázek",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Moje pozice",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("Protokoly"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Odměny"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Hledat validátory...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Vyberte validátor",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Vyberte pozici, kterou chcete vysadit",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Vyberte Validátor",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage(
      "Seřadit podle",
    ),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("kůl"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("Vsazeno"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Začněte vytyčovat",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Transakce na vytyčování odeslána",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("Vytyčování"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "Transakce byla úspěšně připravena",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage("Rozpojení"),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage("Odsadit"),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Aktualizace...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage("Validátor"),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage("Obdržíte"),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Dokončeno"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Cena plynu"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("Max poplatek za plyn"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage(
      "Maximální poplatek za plyn",
    ),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("Čeká na vyřízení"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Selhání"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Pokračujte"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage("Heslo peněženky"),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage(
      "Špatné heslo k peněžence",
    ),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Zadejte heslo peněženky",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage(
      "Sazba poplatku za plyn",
    ),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "Poslední bloková průměrná sazba poplatku za plyn",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("Přenést ven"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "Zadejte celé číslo větší než 0.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se získat data",
    ),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte účet s adresou příjemce",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Najít"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Žádný účet"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("Přenést dovnitř"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Neplatná adresa"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Ověření účtu proběhlo úspěšně",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Použitý plyn"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("plyn"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage("Přidat"),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Token přidán",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Zrušte výběr všech",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné nové tokeny",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "Ignorovat",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Vyberte vše",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Objevené tokeny",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Tato adresa patří kontraktu peněženky Jetton. Odeslané tokeny nelze získat zpět. Zadejte adresu peněženky TON příjemce.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage("Historie transakcí"),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage("Detail transakce"),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Prohlédněte si prosím účtenky transakce v historii",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Částku utratit"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Získejte částku"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Datum zahájení",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Časové období",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage(
      "Datum ukončení",
    ),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage("Směr"),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Vašemu filtru neodpovídají žádné transakce",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage(
      "Najděte nejnovější verzi",
    ),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("Aktualizujte okamžitě"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage("Nalezena nová verze"),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage("Již nejnovější verze"),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Zobrazit výchozí frázi",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Nyní zkuste zadat svou počáteční frázi znovu.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("Importovat účet"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Vytvořit účet"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage("Vše je hotovo!"),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Nyní si můžete naplno užívat svou peněženku.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Začněte"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage("Zatím přeskočte"),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Zálohování počáteční fráze můžete prozatím přeskočit a v případě potřeby to kdykoli opakovat v Nastavení.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage("Vytvořte přímo"),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage(
      "úspěšně vytvořena",
    ),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Pokud chcete zkontrolovat podrobnosti o své peněžence nebo exportovat úložiště klíčů, můžete přejít na Postranní panel > Spravovat peněženku ",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Exportovat úložiště klíčů",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Zabezpečte svou peněženku zálohováním",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Úložiště klíčů je úložiště bezpečnostních certifikátů a souvisejících soukromých klíčů.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Krok 1: Přejděte na Spravovat peněženku.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Krok 2: Vyberte adresu peněženky.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Krok 3: Stiskněte Exportovat úložiště klíčů.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Přejděte na Spravovat peněženku",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage(
      "Zpět na domovskou stránku",
    ),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage(
      "Přidat Peněženku",
    ),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Vytvořte peněženku pomocí počáteční fráze.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage(
      "Zadejte název peněženky",
    ),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "Nezazálohovali jste si počáteční frázi peněženky!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("Zálohujte nyní"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage(
      "Nastavte heslo k Peněžence",
    ),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage(
      "Záložní peněženka",
    ),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Zaznamenejte si prosím následující počáteční frázi",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Začněte"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "Zařízení připojená k internetu mohou odhalit vaše informace. Doporučujeme, abyste si zapsali počáteční frázi a bezpečně ji uložili.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Varování: Nikomu neprozrazujte svou počáteční frázi. N42Wallet vás o tyto informace nikdy nepožádá. Buďte prosím velmi opatrní a ukládejte jej offline bezpečně. Pokud je vaše počáteční fráze odhalena, můžete ztratit všechna svá aktiva a nebudete je moci obnovit.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Varování: Výchozí fráze je jediný způsob, jak obnovit aktiva vaší peněženky.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage("Další krok"),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Kliknutím zobrazíte počáteční frázi",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Ujistěte se, že v okolí nejsou žádní další lidé nebo kamery",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Potvrďte výchozí frázi",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage(
      "Informace o peněžence",
    ),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage("Název peněženky"),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "Nejprve si prosím zálohujte počáteční frázi peněženky!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte výchozí frázi",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Nyní zadejte počáteční frázi.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("Nastavit frázi"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Ujistěte se prosím, že jste si zapsali výchozí frázi a bezpečně ji uložili. Budete jej potřebovat k importu nebo obnovení vaší kryptoměnové peněženky.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage(
      "Úprava peněženky",
    ),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Čas"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Výsledek"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage("Hash transakce"),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Přidat"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Cesta"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Blokovat"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Hodnota"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Nikdy"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Zrychlit"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Poznámka"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "Aktuální token nebyl přidán.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Zadejte počáteční frázi se slovy oddělenými mezerami",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage(
      "Importovat peněženku",
    ),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "Aktuální zůstatek tokenů je nedostatečný.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("Chyba podpisu"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage(
      "Spravovat Peněženku",
    ),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Bude odeslána náhradní transakce se stejným nonce a přibližně o 20 % vyšším poplatkem za gas. Má účinek pouze tehdy, pokud původní transakce stále čeká na potvrzení.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Odeslána transakce nahrazující původní",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage("Zrychlit"),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Zadejte adresu Ethereum (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "Peněženka pouze pro sledování nemůže odesílat ani podepisovat transakce",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage(
      "Sledovaná peněženka",
    ),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Sledujte jakoukoli adresu EVM bez soukromého klíče",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Rezervováno"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Základní rezerva"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("Přírůstková rezerva"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Počet vlastněných objektů",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Jak vypočítat celkovou rezervovanou částku",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Celková rezerva = základní rezerva + (počet vlastněných objektů × přírůstková rezerva)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage("Živý přenos skončil"),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Sledovat"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Funkce sledování již brzy",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID a Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Vzorové heslo"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage(
      "Nastavit vzorové heslo",
    ),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Nakreslete svůj vzor",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage("Potvrďte svůj vzor"),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage(
      "Nakreslete aktuální vzor",
    ),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Resetovat vzorové heslo",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Příliš mnoho neúspěšných pokusů, zkuste to znovu",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage(
      "Přidat heslo k Peněžence?",
    ),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage("Ověření převodu"),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Vyžadovat biometrické ověření (Face ID / otisk prstu) pro potvrzení každého převodu peněz z peněženky.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Vzorové heslo není nastaveno",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Pro potvrzení každého převodu je vyžadováno vzorové ověření.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Povedlo se"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Nepodařilo se"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "Biometrické rozpoznávání není povoleno",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "Přidat biometrické ověření?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("30D změna"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("Změna 7D"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("ATH"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage("Hloubka trhu"),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Zatím žádný seznam sledovaných",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("Vysoká 24H"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Skóre likvidity",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("Nízká 24H"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Novinky"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Žádná data grafu",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage(
      "Žádné výsledky",
    ),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Hodnost"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Hledat"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Hledat mince...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Trendy"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "Seznam sledovaných",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage(
      "Přestat čekat",
    ),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Můžete znovu odesílat. Předchozí transakce se stále kontroluje.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Čekat dál",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Předchozí převod z této adresy nebyl potvrzen a jeho výsledek zatím nelze určit, proto jsou nové převody zablokovány. Pokud na něj přestanete čekat, zůstane v historii jako čekající a bude se dál kontrolovat. Upozornění: stále může být na blockchainu dokončen, takže opětovným odesláním můžete zaplatit dvakrát. Nejprve předchozí transakci zkontrolujte v průzkumníku bloků.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Stav předchozí transakce není znám",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "Skóre nečinnosti validátoru je vysoké. Zkontrolujte stav svého uzlu, abyste se vyhnuli penalizacím.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("Odemknout N?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Ověřovací aktivita v cloudu",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage("Nastavení ověření"),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Hudba pro ověření pozadí",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Výchozí"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Ztlumit"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Když je povoleno ověření na pozadí, hudba bude hrát na pozadí. Pokud se hudba zastaví, zastaví se i ověřování.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Vaše úroveň"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "Nastavení vyžaduje malé množství plynu.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "Úspěšně jste se připojili ke skupinovému uzlu na N42Wallet. Sdílejte odkaz a pozvěte přátele, aktivujte Node a začněte s ověřováním!",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Sdílejte s přáteli",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Pokračujte"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "Právě jsem nastavil uzel na @N42Wallet a zahájil ověřování na mobilních zařízeních! Pojď a přidej se ke mně. Decentralizovaná budoucnost je mobilní!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("Minerální"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("Uzel"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Síť"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Přepínání mezi testnetem a mainnetem pro cloud mining.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "Odkup je možný po 768 s.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Žádosti před tím nebudou vyřízeny.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Domů"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage("Dnešní odměna"),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Prosím, považujte níže uvedená data za důležitý klíč. Doporučujeme jej okamžitě zkopírovat a zazálohovat na důvěryhodné místo.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("Kopírovat data"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Neaktivní"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage(
      "Import byl úspěšný",
    ),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "Šifrovaná data nemohou být prázdná!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "Heslo nesmí být prázdné!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Dešifrování se nezdařilo. Zkontrolujte prosím, zda je heslo správné!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "Nepodporovaný formát šifrovaných dat!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage("Včerejší odměny"),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage("Šifrovaná data"),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage(
      "Importovat soubory",
    ),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Zadejte prosím šifrovaná data.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage("Import..."),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Potvrzení"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "Vykoupení nějakou dobu trvá, chvíli prosím počkejte!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "Odměna se hromadí denně a je odeslána do vaší peněženky N, až když dosáhne ~0,5 N.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage("Celkové odměny"),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Vytěžená hodnota"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage("Detail úkolu"),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Shrnutí"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Činnosti"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Celková vytěžená hodnota",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("Ověření od"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage("Počítání zisku"),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage("Ověřená hodnota"),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage("Vyberte Plány"),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Doba odemknutí: Lze kdykoli odemknout",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Maximální odměna ročně",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage("Distribuce odměn"),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage("Denní limit"),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Rychlost"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage("Ověřovací plány"),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Vyberte způsob platby",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage("Platební metody"),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("Plaťte pomocí N"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage(
      "Zůstatek v Peněžence",
    ),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "Nemáte dostatek N pro tuto transakci",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "Opravdu chcete přeskočit?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "Dokud si nevyberete 1 z plánů, nezískáte žádné ověřovací odměny.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Zakázáno"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("Odměna"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Zobrazit více"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage("Stav ověření"),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("K odemknutí"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Přeskočit"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("Posledních 7 dní"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage(
      "Akumulované odměny",
    ),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Zamkněte N a začněte ověřovat odměny.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage("Přijaté odměny"),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Pokročilé"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Vstup"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("Pokročilý"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("PLNÝ UZEL"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("MINUTY/DEN"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("Pokročilý uzel"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Vstupní uzel"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Pro uzel"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 bloků/den ~ 70 minut",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("Datum odemknutí"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 bloků/den ~ 15 minut",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "128 sekund na kontrolu",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "Testovací řetězec se upgraduje a bloky nelze dočasně ověřit.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Nedokončení úkolů po čtyři po sobě jdoucí dny bude mít za následek žádný výdělek a riziko penalizace.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage("Skóre rizika"),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("Uplatnit"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Nejprve prosím uložte pár veřejného a soukromého klíče ověřovatele.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Exportovat"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Dnešní čas ověření",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Nedostatek prostředků na převod.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage(
      "Seznam validátorů",
    ),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Validátor importu",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "Validátor již existuje",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Nízké riziko"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage("Mírně riziko"),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage("7denní odměny"),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Vysoké riziko"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "Smlouva se načítá a v tuto chvíli ji nelze ověřit. Počkejte prosím chvíli!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage(
      "Bezpečnostní tipy",
    ),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage("Ověření pozadí"),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Uchovávejte prosím svůj soukromý klíč nebo mnemotechnickou frázi v bezpečí.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "Váš soukromý klíč nebo mnemotechnická fráze je jediným pověřením pro přístup k aktivům vaší peněženky.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Uschovejte jej prosím na bezpečném místě (papír, správce hesel atd.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "Nepořizujte snímky obrazovky, nenahrávejte je na internet ani je s nikým nesdílejte.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Jakmile dojde ke ztrátě nebo kompromitaci, nelze aktiva vaší peněženky obnovit.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage(
      "Potvrďte a uložte",
    ),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Nastavte heslo a zašifrujte",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Zadejte heslo pro šifrování",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Zadejte prosím své heslo znovu, abyste se ujistili, že je správné",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Úplný detail uzlu",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("ID uzlu"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS připojeno"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage("WS odpojeno"),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS se znovu připojuje",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage(
      "Vypršení platnosti",
    ),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Období odemknutí:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Kdykoli odemknutelný",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage(
      "Nejsou k dispozici žádné novinky",
    ),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Přejít zpět (bezpečné)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Přesto pokračujte",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Tento web byl identifikován jako potenciálně škodlivý. Možná se pokouší ukrást vaše kryptografické prostředky nebo soukromé klíče.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Bezpečnostní varování",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "Podezřelá adresa URL:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage("Přidat obchod"),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage("Průměrná cena"),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Kupní cena (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Základ nákladů"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("množství"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Uložit"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "Nerealizované P&L",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("Změna 24h"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Všechny holdingy",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Alokace aktiv",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage(
      "Nejlepší zisky",
    ),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage(
      "Nejlepší poražení",
    ),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage("24h stěhováci"),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "Nebyla nalezena žádná aktiva",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Ostatní"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("Celkem"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("Portfolio"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage(
      "Celková hodnota",
    ),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage(
      "Přidat výsledek",
    ),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Koupit"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "Zrušit a vrátit",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Pouze uzavřít"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Uzavřeno, čeká na vyhodnocení",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Potvrdit vyhodnocení",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Spustit predikci",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Vytváření…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Termín"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "Částka musí být větší než 0",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Nedostatečný zůstatek",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Nedostatek podílů",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Neplatný výsledek",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "Trh již byl uzavřen, akce není povolena",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Trh uzavřen, obchodování nedostupné",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Trh nenalezen",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Trh nevyhodnocen, nelze vyplatit",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Tuto akci může provést pouze vlastník trhu, který ji vytvořil",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "Alespoň dva platné výsledky",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Zadejte otázku",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Překročen skluz, zkuste znovu",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("Ne"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Výsledky"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Vyberte vítězný výsledek k vypořádání (prostředky dle výsledku)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("Zpracování…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Zveřejnit"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Otázka predikce, např.: Kdo vyhraje toto kolo?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Vyhodnoceno"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Bez limitu (ruční uzavření)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Ano"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("Staženo"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage(
      "Kód pozvánky",
    ),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Pozvaný"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage("Těžební uzly"),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("Odměna (N)"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Pokračujte odemknutím přes Touch ID nebo Face ID.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Při návratu do aplikace vyžadovat biometrické ověření",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Automaticky zamknout na pozadí",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Peněženka je zamčená",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Odemknout",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Zabezpečení prohlížeče a DApp",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Zkontrolovat a odebrat přístup webů",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "Připojené DApp",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Tyto volby zpřístupníte zapnutím Touch ID nebo Face ID.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Stav ochrany",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Blokovat známé phishingové weby v prohlížeči a DApp",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Ochrana proti phishingu",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage("Vypnuto"),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Zapnuto"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Klasická těžba (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Těžba (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Mobilní ověřování (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Těžební rozhraní",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Sdílejte"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Doporučení"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "Doporučte přátelům a získejte N tokenů!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage("Vstáváš až "),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N, když vaše doporučení zahájí ověřování!",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("Odkazovat přes"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Odkaz"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("kód"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage(
      "Získejte chybu ceny mince.",
    ),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Pokračováním souhlasíte s následujícím ",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage("Smluvní podmínky."),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Dokončit"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Váš swap bude brzy distribuován. Buďte prosím trpěliví.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Náklady na provoz uzlu: Ověření skupiny 1-49 N Základní uzel: 50 N Prémiový uzel: 100 N Pro uzel: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Vyprší"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("Nezaplaceno"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage("Potvrzení platby"),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("K distribuci"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage("Swap Shrnutí"),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Nová rovnováha"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Vy platíte"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Datum"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Swapy lze prohlížet na příslušných průzkumnících řetězců (Etherscan, BscScan, TRONSCAN a naše vlastní).",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("Vyměnit na N"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Vyměňte"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("dostaneš"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("Náhled Swap"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Zkuste to znovu"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage(
      "Barva zvýraznění",
    ),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Obnovit výchozí",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Vzhled"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Styl"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage("Vlastní"),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Každý může vytvořit token, včetně vytváření falešných verzí existujících tokenů. Před importem tokenu vždy prozkoumejte.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Tokeny"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage(
      "Token vyhledávání",
    ),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage("Název řetězce"),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage("Symbol řetězu"),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("ID řetězce"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("Desetinné"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Přidejte vlastní řetěz",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("Celé číslo 0–18"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("Přidat tokeny"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage("Chyba formátu!"),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("Import tokenů"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Všechny sítě"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage("Vlastní token"),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage("Adresa tokenu"),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("Symbol tokenu"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage(
      "Token v desítkové soustavě",
    ),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("Importovat"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "Toto Chain ID je již použito jinou sítí.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Pozor"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Vysoké riziko"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("Bezpečný"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "Nepotvrzeno",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Blockchain transakci zatím nepotvrdil a výsledek není znám. Stále se kontroluje a ještě může být dokončena. Před opětovným odesláním ji zkontrolujte v průzkumníku bloků.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 není v tomto řetězci k dispozici",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Zabezpečení účtu",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Čas aktivace",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Škodlivá síť může zobrazovat falešné zůstatky a zaznamenávat vaši aktivitu. Přidávejte pouze důvěryhodné sítě.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Adresa nebo název ENS",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Tyto kontrakty nemají žádná oprávnění.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "Oprávnění v této síti se nepodařilo ověřit.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("Odvolat"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Kontroluje oprávnění k vašim tokenům pro běžné kontrakty decentralizovaných burz, agregátorů a tržišť NFT.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Oprávnění k tokenům",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Neomezené",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Schválení se nezdařilo",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Tato nastavení ovlivňují pouze zobrazení v této peněžence. Skrytí neruší schválení ani nemění zůstatky. Karanténa navíc zakáže otevření tohoto aktiva ze seznamu peněženky. Interakce s DApp nejsou blokovány.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Nastavení zobrazení aktiv",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Pouze místní volby. Zůstatky a schválení na blockchainu se nemění.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Skrytá a označená aktiva",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage(
      "Skrýt ze seznamu",
    ),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "Označit ke kontrole",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "Označili jste ke kontrole. Dlouhým stisknutím zkontrolujete nebo obnovíte.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "Dát do karantény",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("Obnovit"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Obnovit běžné zobrazení",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "Zobrazení aktiva se nepodařilo obnovit.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "Nastavení zobrazení aktiva se nepodařilo uložit.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage("Skryto"),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "V karanténě",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "Pro tuto peněženku není uložena žádná fráze pro obnovení.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "Sestavení operací se nezdařilo",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "Hromadný převod NFT",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Půjčit si"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("APR půjčky"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Půjčka odeslána",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Calldata jsou povinná",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Neplatná konfigurace řetězce",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Chybí konfigurace nadřazeného řetězce",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "Vymazat data webů uložená v mezipaměti prohlížeče? Weby vás mohou požádat o nové přihlášení.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Vymazat nedávná hledání?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "Zavřít všechny karty?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage(
      "Kopírovat šablonu",
    ),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Povinné — adresa EVM (0x + 40 hex znaků)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Povinné — desetinné číslo (např. 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Sloupce"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Příklad"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "Volitelné — štítek nebo poznámka",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Prázdné řádky jsou ignorovány",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "Řádky začínající znakem # jsou komentáře a budou ignorovány",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Duplicitní adresy budou označeny",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "Řádek záhlaví (address,amount,memo) je volitelný — rozpozná se automaticky",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Pravidla"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Údaje"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "Smazat tuto záložku?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "Smazat tento záznam obchodu?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "Smazat tento klíč validátoru z tohoto zařízení? Ujistěte se, že máte zálohu.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Zadejte částku",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Autorizovat operaci peněženky Falcon",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Heslo zálohy (alespoň 12 znaků)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Šifrovaná záloha k obnovení",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Šifrovaná záloha ověřena",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Potvrdit offline podpis"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Potvrdit transakci Falcon",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Kopírovat výsledek",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Vytvořit účet Falcon",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Exportovat šifrovanou zálohu",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Nativní knihovna Falcon není k dispozici",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Tato síť nemá povolené transakce Falcon-512. Je k dispozici offline podepisování.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Používejte pouze síť, která výslovně podporuje transakce Falcon-512. Před vložením prostředků ověřte RPC a zálohu. Klíče Falcon vyžadují samostatnou šifrovanou zálohu; vaše obnovovací fráze EVM je obnovit nedokáže. Pokud je odeslání nejisté, před další platbou ověřte jeho stav.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "Operace se nezdařila. Zkontrolujte zadané údaje, heslo zálohy a ověření zařízení. Pokud došlo k pokusu o odeslání, před opakováním ověřte stav předchozího odeslání.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "Vlastník peněženky se změnil",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Ověřit předchozí odeslání",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Před další platbou ověřte stav předchozího odeslání.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Obnovit účet Falcon",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "Zkontrolovat a odeslat",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "Zkontrolovat a podepsat offline",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "Podepsat a odeslat",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Ověřit uloženou zálohu",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Pro připojení hardwarové peněženky zapněte Bluetooth v nastavení zařízení.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth je vypnutý",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Pro vyhledání hardwarových peněženek povolte přístup k Bluetooth.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Je vyžadováno oprávnění Bluetooth",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Zařízení Ledger",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "Nenalezena žádná zařízení",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage("Hledat znovu"),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Hledání dokončeno",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Hledání zařízení...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage(
      "Zastavit hledání",
    ),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "Nákup nelze zahájit",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "Schválit přihlášení pomocí vaší identity N42?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Schváleno. Vraťte se na druhé zařízení.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Propojit"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "Propojit tuto peněženku s vaší identitou N42?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Propojení peněženky",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Propojit peněženku",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Peněženka propojena. Vraťte se na druhé zařízení.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "Tento požadavek se nepodařilo načíst.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Žádost o přihlášení",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("Požadavek"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage(
      "Adresa serveru",
    ),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "Podepsání se nezdařilo. Zkuste to znovu.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("Přihlášení"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "Typ tohoto požadavku neodpovídá naskenovanému kódu.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Odemkněte peněženku a poté tento požadavek otevřete znovu.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Tento požadavek směřuje na nedůvěryhodný server a byl zablokován.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "Aktivní peněženka se změnila. Otevřete tento požadavek znovu.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Neplatná částka",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Neplatná konfigurace mince",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Neplatný hash transakce",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Neplatné potvrzení transakce",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Půjčky"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Limitní"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Zkrášlení a filtry",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Obnovit originál",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Rozjasnit"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Klepnutím na Obnovit načtete živé místnosti",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Procházet živé místnosti",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Nedostatek mincí. Nejprve si dobijte.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage(
      "Připojování…",
    ),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage(
      "Žádné živé místnosti",
    ),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Ukončit vysílání"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "Ukončit toto živé vysílání? Diváci budou odpojeni.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Vstoupit"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Filtr"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Chladný"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage("Černobílý"),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage(
      "Přirozený",
    ),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage(
      "Původní",
    ),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Živý"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("Teplý"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Dárek"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Na zdraví"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Koruna"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("Diamant"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Raketa"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Růže"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Podržením zobrazíte originál",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("To se mi líbí"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Živá vysílání"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Ztlumit"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Pozastavit video",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Pro živé vysílání je potřeba přístup ke kameře a mikrofonu",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Obnovit video",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "ID místnosti zkopírováno",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Růžový nádech"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Napište něco…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage(
      "Poslat dárek",
    ),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Vyhlazení"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage(
      "Zahájit vysílání",
    ),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage("Spouštění…"),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Přepnout kameru",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Dobít"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage(
      "Vypnout svítilnu",
    ),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage(
      "Zapnout svítilnu",
    ),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Přepněte na zadní kameru, která podporuje svítilnu",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage(
      "Zrušit ztlumení",
    ),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "Video není k dispozici. Ostatní funkce vysílání fungují dál.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "Čekání na video…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Dlouhá pozice"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Tržní"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Metoda"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage(
      "Minimální zůstatek",
    ),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "Převod NFT není podporován",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "Nejsou k dispozici žádné trhy",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "Žádná data o trendech",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "Pro tento řetězec nebyl nalezen žádný účet peněženky",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Telefon"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Vybrat soubor"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage(
      "Čeká na výsledek",
    ),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "Vyzvednout refundaci",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Uzavřeno"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Vyplatit výhru",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("Vyhodnotit"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Vyhledání potvrzení se nezdařilo",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "V této peněžence se již nebude zobrazovat. Vaše aktiva na blockchainu nejsou ovlivněna.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Odstranit toto nedávné hledání?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "Genesis blok RPC nelze ověřit. Síť nebyla přidána.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "URL RPC není nastavena",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage("Hledat minci"),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Hledání se nezdařilo",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Prodat"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Odeslání se nezdařilo. Zkuste to znovu.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Krátká pozice"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "Konfigurace podepisování peněženky se změnila",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "Podpisový klíč neodpovídá adrese odesílatele",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Tato adresa se podobá nedávnému příjemci, ale je odlišná.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Zdroj: místní historie odeslání, zkontrolováno nyní. Jde o upozornění na podobnost, nikoli o důkaz podvodu.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Zkontrolujte celou adresu příjemce",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Vložit"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("APY vkladu"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Vklad odeslán",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Vybraný token"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Úspěšně přidáno",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Již existuje",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Neplatná adresa kontraktu tokenu",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "Adresa kontraktu tokenu je povinná",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Vypnout"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "Uložené nastavení bude odstraněno. Pro opětovné zapnutí jej budete muset nastavit znovu.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "Vypnout toto ověření?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "Transakce nebyla nalezena",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Neznámé"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Změnit e-mail účtu",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Dostupnost"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "Údaje o tokenu na webu se liší od údajů v kontraktu. Zobrazené hodnoty pocházejí z kontraktu.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("Stav WS"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Půjčování Aave V3",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage("E-mail účtu"),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Přidání tohoto aktivum vyžaduje poplatek za síť. Tapněte na Přidat pro pokračování.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Zeptejte se na zůstatek, portfolia, poplatky za síť",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Zpět na kód"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage("Zpět na e-mail"),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Vytvořit a uložit zálohu",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "V souboru zálohy nebyly nalezeny žádné peněženky",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Vaše záloha je šifrována pomocí AES-256 + PBKDF2. Pouze správné heslo umožní její obnovení.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Zadejte heslo pro zálohu",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Export zálohy do cloudu",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se vytvořit zálohu. Zkuste to znovu.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("Soubor zálohy"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "Nelze přistoupit k vybranému souboru",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Importovat zálohu z cloudu",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se obnovit zálohu. Zkontrolujte heslo a soubor zálohy, pak zkuste znovu.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Importovat peněženky",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "Nejde o platný soubor zálohy peněženky N42Wallet",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "Žádný soubor nebyl vybrán",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "Nebyla vybrána žádná platná peněženka k zálohování",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Heslo k záloze",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Nastavte silné heslo pro zálohu (minimálně 8 znaků)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "Heslo musí mít alespoň 8 znaků",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Zopakujte heslo pro zálohu",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "Obnovte své peněženky z šifrovaného záložního souboru uloženého na iCloud Drive nebo Google Drive.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "Z této zálohy nelze obnovit žádné peněženky",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Zadejte heslo použité při vytváření zálohy",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Nejprve vyberte soubor zálohy",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Vyberte alespoň jednu peněženku k zálohování",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Vyberte peněženky k zálohování",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "Záloha peněženky N42Wallet",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Tato záloha obsahuje vaše privátní klíče / fráze, hesla peněženky a nastavení peněženky. Uchovávejte soubor zálohy a heslo v bezpečí. Nikdy je nesdílejte s nikým.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "Koupě N prostřednictvím protokolu N42",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage(
      "Data volání (hex)",
    ),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "Pro skenování kódu je vyžadováno oprávnění ke kameře.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage(
      "Zrušit objednávku",
    ),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage("Změnit e-mail"),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Kontrola schválení…",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage(
      "Schránka je prázdná",
    ),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Načtení mincí selhalo. Zkuste to prosím znovu.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Potvrďte heslo",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Potvrdit aktualizaci",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Informace o kontraktu",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage(
      "Vytvořit peněženku",
    ),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "Nebyly nalezeny žádné řádky dat (zjištěn pouze hlavička).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "Po odstranění komentářů nebyly nalezeny žádné údaje.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage(
      "Vlastní štítek...",
    ),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage(
      "Značka příjemce",
    ),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Výměna tokenů prostřednictvím Uniswap / 1inch / Jupiter",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Ověřovací kód byl přijat",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Požadavek na ověřovací kód byl odeslán",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se načíst ceny obnovení ENS. Zkuste to znovu.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "Obnovení ENS selhalo. Zkuste to znovu.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage("Cena vstupu"),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Vyprší za:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("Strach a žádost"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "Nelze otevřít výběr souboru. Zkuste to znovu.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "Nelze načíst vybraný soubor. Zkuste to znovu.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Volný"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Odhad ceny poplatku za blok",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Zadejte platnou e-mailovou adresu",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Problémy:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Keystone úspěšně přidán",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Objednávky s omezením",
    ),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Cena omezení"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Cena likvidace",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage("Využití"),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Poznámka"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage(
      "Fond nepotvrzených transakcí",
    ),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Zpráva"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Peněženka s frází",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Přihlaste se pomocí svého sociálního účtu, abyste vytvořili bezpečnou peněženku MPC. Vaše soukromý klíč je rozdělen na šifrované části — nemusíte se bát ztráty záložní fráze.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "Není potřeba záložní fráze",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "Používá MPC-TSS. Váš klíč je rozdělen na 3 šifrované části umístěné na vašem zařízení, na našich servery a na záložním záložním kopii.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage(
      "Nová e-mailová adresa",
    ),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "Na tomto zařízení není uložena žádná e-mailová adresa",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage("Zatím žádné mince"),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("Žádné DApp"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Žádné objednávky s omezením",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage(
      "Žádné otevřené objednávky",
    ),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Žádné otevřené pozice",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Zatím žádná peněženka",
    ),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("Volitelné"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "Zrušení selhalo",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage(
      "Objednávka zrušena",
    ),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Vytvoření objednávky selhalo",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Objednávka s omezením vytvořena",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("Provedeno"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Vytvořit objednávku s omezením",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("Spuštěno"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se načíst objednávky s omezením",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Hesla se neshodují",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Vložte odkaz na připojení",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "Čeká (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Populární mince",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Velikost"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Peněženka s privátním klíčem",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Pouze pro čtení"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("ID místnosti"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "Uložení selhalo. Zkuste to prosím znovu.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Odeslat kód"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "Odesílání požadavku...",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage(
      "Vybrat režim směny",
    ),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Štítky"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Šablona zkopírována",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Smlouva tokenu (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Vyhledávání informací o tokenu…",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Token nebyl nalezen v seznamu — vyplňte značku a počet desetinných míst ručně",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se smazat obchod. Zkuste to znovu.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "Nepodařilo se uložit obchod. Zkuste to znovu.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage("Neznámý stav"),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Aktualizovat"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage(
      "Aktualizovat e-mail",
    ),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Problémy s ověřením",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Kód ověření",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("Ověřit kód"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Zobrazit data trhu",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("Objem 24h"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("Peněženka AI"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Vytvořte nebo importujte peněženku, abyste mohli začít",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Načtení peněženky selhalo",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Načítání peněženky...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Později"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "Zůstatek se nepodařilo aktualizovat",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Celková hodnota",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Cena"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "Peněženka HD · Mnemonika",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Jeden řetězec · Importováno",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage(
      "Připnout token",
    ),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Uložené ceny",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Aktualizováno právě teď",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Částečné ceny",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Ceny nejsou k dispozici",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Adresa příjemce",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Adresa odesílatele",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage(
      "Vzestupně",
    ),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage(
      "Sestupně",
    ),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Bez řazení"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage(
      "Odepnout token",
    ),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Spojení ztraceno. Připojte se znovu.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "DApp se odpojil",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage("Odpojit vše"),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Odpojit se od všech DApps?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "Odpojit se od této DApp?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Žádná aktivní připojení",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Naskenujte QR kód a připojte se k DApp",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "Vypršel časový limit požadavku na připojení",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "Platnost relace vypršela",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("Připojené DApps"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Obvykle vyžadováno při odeslání na burzu",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(Volitelné)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Odkaz",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage(
      "Důležité upozornění",
    ),
    "login_email": MessageLookupByLibrary.simpleMessage("E-mail"),
    "login_password": MessageLookupByLibrary.simpleMessage("Heslo"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage("Ověřování bloků"),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Všechny"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage(
      "Vyžaduje pozornost",
    ),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Automaticky (doporučeno)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage(
      "Průměrná doba ověření",
    ),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "Pozastaveno na pozadí",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage("Hash bloku"),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Bloky s certifikátem",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Certifikováno",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("Vybrat uzel"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage("Připojování"),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Spojení přerušeno",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Hash bloku zkopírován",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Kopírovat hash bloku",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage("Doba relace"),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Spusťte těžbu a zobrazte si ověřené bloky a certifikáty.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Zde se objeví váš první blok",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Poslední nahlášený problém",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage("Ověření selhalo"),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Filtru neodpovídají žádné bloky.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "V iOS se ověřování na pozadí pozastaví a po návratu se obnoví. Počítá se pouze aktivní čas.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage("Doba ověření"),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Zobrazit další bloky",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("Ověřovací uzel"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Připojte se k uzlu a začněte ověřovat bloky.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage("Pozastavit těžbu"),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Před změnou uzlu pozastavte těžbu.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage("Těžba pozastavena"),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "Čeká na certifikát",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("Připraveno k těžbě"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage(
      "Kořen potvrzení",
    ),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage(
      "Poslední bloky",
    ),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Poslední pozorovaná aktivita v této relaci",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Aktivace zařízení",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "Těžba automaticky obnoví připojení.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage(
      "Opětovné připojování",
    ),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage("Odměny za těžbu"),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "Nejsou k dispozici potvrzené údaje o odměnách.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Tento uzel hlásí ověřování bloků a certifikáty, ale neposkytuje částky odměn. Počet ověřených bloků není zůstatkem výdělků.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Údaje nejsou k dispozici",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Uložit uzel"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "Uzel se nepodařilo uložit. Zkuste to znovu.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage("Nastavení těžby"),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("Nastavit těžbu"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Podepisující certifikátu",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Spustit těžbu"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Vyberte jiný uzel a zkuste to znovu.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Úspěšná ověření",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Čas záznamu"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Těžba"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "Transakce",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage(
      "Bez certifikátu",
    ),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage("Ověřené bloky"),
    "next": MessageLookupByLibrary.simpleMessage("Další"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Upravit profil",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Fotografie"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Zadejte adresu",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Toto zařízení omezuje aplikace na pozadí. Pokud je aplikace na pozadí nebo zavřená, nemusíte obdržet zprávy z chatu a upozornění na převody.\n\nKlepněte na „Přejít do nastavení“, povolte činnost na pozadí a poté pro tuto aplikaci zapněte automatické spouštění.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Doručování na pozadí může být omezeno",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "Nepřipomínat",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage(
      "Později",
    ),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Přejít do nastavení",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Nabízená oznámení jsou zakázána. Můžete přijít o zprávy v chatu a upozornění na převody.\n\nPovolte oznámení pro tuto aplikaci v nastavení systému.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Oznámení jsou zakázána",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage(
      "Znovu zadejte heslo",
    ),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Vyberte heslo (8~18 znaků)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Potvrďte heslo",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("O aplikaci"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Bezpečnost"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("Transakce"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Jazyk"),
    "search": MessageLookupByLibrary.simpleMessage("Hledat"),
    "verification": MessageLookupByLibrary.simpleMessage("ověření"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Pokud ztratím svou tajnou frázi, mé prostředky budou navždy ztraceny.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Pokud někomu prozradím nebo sdílím svou počáteční frázi, mé prostředky mohou být ukradeny.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "Je mou odpovědností udržet svou počáteční frázi v bezpečí.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage(
      "Fráze semena je nesprávná.",
    ),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "Zadejte počáteční frázi pro peněženku, kterou chcete importovat.",
    ),
  };
}
