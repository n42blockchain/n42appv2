// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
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
  String get localeName => 'de';

  static String m0(deviceName, os) =>
      "Ihr Konto wurde gerade auf ${deviceName} (${os}) angemeldet. Wenn Sie das nicht waren, empfehlen wir Ihnen, Ihr Passwort zu ändern.";

  static String m1(price) => "Aktueller Preis: \$${price}";

  static String m2(symbol) => "Preisalarm · ${symbol}";

  static String m3(s) => "In ${s}s erneut senden";

  static String m4(message) => "Kauf fehlgeschlagen: ${message}";

  static String m5(productId) => "Kauf erfolgreich: ${productId}";

  static String m6(productId) => "Wiederhergestellt: ${productId}";

  static String m7(value) => "Betrag groesser als ${value}.";

  static String m8(value) =>
      "Das Wallet existiert bereits, der Wallet-Name ist \"${value}\"";

  static String m9(value) =>
      "Geben Sie einen Betrag groesser als ${value} ein.";

  static String m10(value) => "Doppelte Adresse in Zeile ${value}";

  static String m11(value) =>
      "Unzureichender Saldo: Der Gesamtbetrag würde den verfügbaren Betrag übersteigen ${value}";

  static String m12(value) => "Ungültige Adresse in Zeile ${value}";

  static String m13(value) => "Ungültiger Betrag in Zeile ${value}";

  static String m14(value) => "Maximal ${value} Empfänger";

  static String m15(token) => "Genehmigen Sie ${token}, um fortzufahren";

  static String m16(impact) =>
      "Hohe Preisauswirkungen (${impact})! Gehen Sie vorsichtig vor.";

  static String m17(secs) => "Das Angebot läuft in ${secs}s ab";

  static String m18(value) => "Verdienen Sie bis zu ${value} % APY";

  static String m19(value) =>
      "Automatische Aktualisierung alle ${value} Sekunden";

  static String m20(address) => "Konto ${address} hinzugefügt";

  static String m21(address, network) =>
      "Möchten Sie dieses Hardware-Wallet-Konto verfolgen?\n\nAdresse: ${address}\nNetzwerk: ${network}";

  static String m22(app) => "Aktuelle App: ${app}";

  static String m23(days) => "${days} vor Tagen";

  static String m24(value) => "Konto konnte nicht importiert werden: ${value}";

  static String m25(date) => "Zuletzt verbunden: ${date}";

  static String m26(app) =>
      "Stellen Sie sicher, dass die ${app}-App auf Ihrem Ledger geöffnet ist";

  static String m27(name) =>
      "Sind Sie sicher, dass Sie „${name}“ von gespeicherten Geräten entfernen möchten?";

  static String m28(value) => "${value} Punkte verdienen";

  static String m29(amount, symbol, network) =>
      "${amount} ${symbol} auf ${network} anfordern";

  static String m30(value) =>
      "Benutzerdefiniertes Netzwerk ${value} entfernen? Guthaben dieses Netzwerks werden nicht mehr angezeigt. Ihre On-Chain-Vermögenswerte bleiben unberührt.";

  static String m31(max) =>
      "Der Vermerk ist zu lang. Höchstens ${max} Byte (ein chinesisches Zeichen belegt 3 Byte).";

  static String m32(value) => "Schätzung: Gas: ~${value} Einheiten";

  static String m33(reason) => "Grund: ${reason}";

  static String m34(value) => "${value}d lösen";

  static String m35(value) => "${value} verbleibende Tage";

  static String m36(value) =>
      "Das Aufheben des Stakes dauert ${value} Tage. Ihre Token werden während dieses Zeitraums gesperrt.";

  static String m37(value) => "Sie haben nicht genuegend \"${value}\"";

  static String m38(value) =>
      "\"${value}\" Konto konnte nicht abgerufen werden";

  static String m39(value) => "Minimum ${value} XRP fuer erste Ueberweisung";

  static String m40(count) => "Hinzufügen (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: '1 neues Token erkannt', other: '${count} neue Token erkannt')} — Zum Überprüfen tippen";

  static String m42(symbol, amount) =>
      "Für den Versand von ${symbol} braucht diese Wallet mindestens ${amount} TON für die Netzwerkgebühren. Nicht verbrauchte TON werden erstattet.";

  static String m43(value) => "Keine ${value}-Blockchain hinzugefuegt.";

  static String m44(value) =>
      "${value} hat unabgeschlossene Transaktionen, bitte spaeter erneut versuchen.";

  static String m45(value) => "Keine Adresse fuer ${value} gefunden.";

  static String m46(value) => "Unzureichendes Guthaben von ${value}.";

  static String m47(value, value1) =>
      "Jedes XRP-Konto muss ${value} XRP (${value1} Drops) als Grundlage reservieren, die nicht ausgegeben werden kann.";

  static String m48(value, value1) =>
      "Fuer jedes Objekt, das das Konto besitzt, werden ${value} XRP (${value1} Drops) zur Reserve hinzugefuegt.";

  static String m49(value, value1) =>
      "Dieses Konto besitzt ${value} Objekte, was bedeutet, dass zusaetzlich ${value1} XRP reserviert sind.";

  static String m50(message) => "Betreten des Raums fehlgeschlagen\n${message}";

  static String m51(value) => "Falsches Muster, noch ${value} Versuche übrig";

  static String m52(value) => "Falsches Muster, noch ${value} Versuch übrig";

  static String m53(value) =>
      "Sie haben erfolgreich einen ${value} eingerichtet und werden mit N42Wallet die Verifizierung beginnen!";

  static String m54(value) =>
      "Tritt meiner ${value}-Gruppe auf @N42Wallet bei, um ein fruehzeitiger Miner einer Layer-1-Blockchain zu sein und Krypto auf deinem Handy zu erhalten!";

  static String m55(value, value1) =>
      "Sind Sie sicher, dass Sie ${value} N bis ${value1} sperren möchten, um einen Knoten zu betreiben?";

  static String m56(value) => "Import fehlgeschlagen: ${value}";

  static String m57(value) =>
      "Für den Erhalt von Belohnungen ist ein Mindest-Staking-Betrag von ${value} erforderlich.";

  static String m58(value, value1) =>
      "${value} N alle ${value1} geminte Bloecke";

  static String m59(value) => "Muss ${value} Zeichen sein";

  static String m60(symbol) => "Betrag (${symbol})";

  static String m61(amount, symbol) => "Guthaben: ${amount} ${symbol}";

  static String m62(label) =>
      "„${label}“ zum Gewinner erklären und abrechnen? Nicht umkehrbar.";

  static String m63(n) => "${n} Min.";

  static String m64(n) => "Ergebnis ${n}";

  static String m65(label, pct) => "${label} gewinnt (${pct}%)";

  static String m66(shares, avg, after) =>
      "Ca. ${shares} Anteile · Ø ${avg}% · danach ${after}%";

  static String m67(reason) => "Einlösung fehlgeschlagen: ${reason}";

  static String m68(label) => "Ergebnis: ${label}";

  static String m69(n) => "Verkaufen ${n}";

  static String m70(value) => "${value} Unzureichendes Guthaben.";

  static String m71(value) => "${value} eingehend...";

  static String m72(value) =>
      "${value} in der App getauscht wird in Kuerze an Ihr Wallet verteilt und kann nicht ueber diesen Prozess verkauft werden. Es kann zum Betrieb eines Knotens verwendet werden.";

  static String m73(value) => "Max. ${value} Zeichen";

  static String m74(value) =>
      "${value} Blockchain wird bereits von der App unterstuetzt!";

  static String m75(value) =>
      "${value} Blockchain wird bereits von der App unterstuetzt, moechten Sie sie hinzufuegen?";

  static String m76(value) => "${value} Adresstestverbindung fehlgeschlagen!";

  static String m77(value) =>
      "Der RPC meldet die Chain-ID ${value}. Sie stimmt nicht mit Ihrer Eingabe überein.";

  static String m78(address, asset) =>
      "Die Empfängeradresse ${address} hat das Asset ${asset} nicht aktiviert (Opt-in) und kann es nicht empfangen.";

  static String m79(spender, token) =>
      "Die Berechtigung von ${spender} widerrufen, deine ${token} auszugeben? Dafür wird eine Transaktion mit Gasgebühren gesendet.";

  static String m80(action) => "${action} freigeben";

  static String m81(name) => "${name} · Asset-Anzeige";

  static String m82(index) =>
      "Vorgang #${index}: ungültige Adresse oder ungültiger Betrag";

  static String m83(amount, count) =>
      "Auf ${count} weiteren Adressen dieser Wallet liegen ${amount} BTC. Dazu können Wechselgeldadressen anderer Apps gehören. Diese App verwaltet nur die erste Adresse.";

  static String m84(action) => "${action} bestätigen";

  static String m85(key) => "Öffentlicher Schlüssel: ${key}";

  static String m86(count) => "${count} Gerät(e) gefunden";

  static String m87(name) => "${name}-Filter";

  static String m88(name, gift) => "${name} hat ${gift} gesendet";

  static String m89(reason) => "Laden fehlgeschlagen: ${reason}";

  static String m90(name) => "${name} ist beigetreten";

  static String m91(count) => "${count} Zuschauer";

  static String m92(value) => "Übergeordnete Chain für ${value} fehlt";

  static String m93(time) => "Endet in ${time}";

  static String m94(shares) => "Gehalten: ${shares}";

  static String m95(amount, symbol) => "Volumen ${amount} ${symbol}";

  static String m96(name) => "${name} entfernen?";

  static String m97(host) =>
      "Internationalisierter RPC-Hostname: ${host}\\nDieser Name kann einem anderen Dienst ähneln. Prüfen Sie den ASCII-Hostnamen separat.";

  static String m98(amount, symbol, protocol) =>
      "${amount} ${symbol} über ${protocol} staken? Dadurch wird eine On-Chain-Transaktion aus deiner Wallet gesendet.";

  static String m99(name, decimals) => "${name} · ${decimals} Dezimalstellen";

  static String m100(asset, contract, address) =>
      "Asset ${asset} (${contract}) wurde noch nicht zum Konto ${address} hinzugefügt.";

  static String m101(imported, skipped) =>
      "Wallets importiert: ${imported}. Übersprungen: ${skipped}.";

  static String m102(value) => "Gleichgewicht: ${value}";

  static String m103(value) => "Grundgebühr: ${value} Gwei";

  static String m104(value) =>
      "Zwischenablage wird automatisch nach ${value}s gelöscht";

  static String m105(value) => "Zeile ${value}: fehlende Felder";

  static String m106(value) => "${value} Tage";

  static String m107(value) => "Verbunden mit ${value}";

  static String m108(value) => "Gas: ${value}";

  static String m109(value) => "${value} Std.";

  static String m110(value) => "Import gültiger Empfänger (${value})";

  static String m111(quote, base) => "Limitpreis (${quote} je ${base})";

  static String m112(value) => "Limit ${value}";

  static String m113(value) => "Märkte (${value})";

  static String m114(value) => "Mindestens Gleichgewicht: ${value}";

  static String m115(value) => "Aufträge (${value})";

  static String m116(value) => "Positionen (${value})";

  static String m117(value) => "Empfänger: ${value}";

  static String m118(value) => "Token gefunden: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "Transaktion: ${value}";

  static String m121(valid, issues) => "Gültig: ${valid}. Probleme: ${issues}.";

  static String m122(value) => "… und ${value} weitere Probleme";

  static String m123(volume, interest) =>
      "Vol.: ${volume} · Offene Positionen: ${interest}";

  static String m124(value) => "Wallet Nr. ${value}";

  static String m125(value) => "Vor ${value} Std. aktualisiert";

  static String m126(value) => "Vor ${value} Min. aktualisiert";

  static String m127(number) => "Block #${number}";

  static String m128(index) => "Gerät ${index}";

  static String m129(value) => "${value} ms";

  static String m130(count) => "${count} Transaktionen";

  static String m131(value) => "0-${value} Zeichen";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Bearbeiten"),
    "Verification": MessageLookupByLibrary.simpleMessage("Verifizierung"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Adressinformationen",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Erfolgreich kopiert"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Adresse kopieren"),
    "descO": MessageLookupByLibrary.simpleMessage("Beschreibung (optional)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Passwort ändern",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Verstanden"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Neue Geräteanmeldung",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Über einen anderen RPC-Host prüfen.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "Signierte Überweisung senden",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Neue Anfrage (5 Min.)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Netzwerkunterstützung prüfen",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce verwendet. Eintrag gelöscht. Vor erneuter Zahlung prüfen.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Nachweis oder Signatur ungültig oder abgelaufen",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Nur N42 mit aktivem Falcon verwenden. Auf anderen Chains droht Verlust. Kein personal_sign, EIP-712 oder permit.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage("Adressnachweis"),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Dieselbe signierte Transaktion erneut senden",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Anfrage signieren",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage(
      "Signatur bestätigt",
    ),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Adressnachweis prüfen",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "Signierte Überweisung prüfen",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Datei"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Ableitungspfad hinzufügen",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Löschen"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage(
      "Suche löschen",
    ),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Text löschen"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Schließen"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage(
      "Schlüssel exportieren",
    ),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Taschenlampe"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("Vorwärts"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Nach Kollektion gruppieren",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage(
      "Passwort verbergen",
    ),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Neuer Tab"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Zurück"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage(
      "Tokens vertauschen",
    ),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "Nach unten scrollen",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "Nach oben scrollen",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Passwort anzeigen",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Stoppen"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage(
      "Richtung tauschen",
    ),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Tab-Übersicht"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Gespeichertes Guthaben · Aktualisierung fehlgeschlagen",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Bekanntes Guthaben",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Nur Mainnet-Guthaben. Fehlende oder fehlgeschlagene Netzwerkabfragen zählen nicht als Nullguthaben.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Guthaben nach Netzwerk",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "Kein aktives Mainnet-Konto für dieses Netzwerk",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Guthaben nicht geladen",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage(
      "Netzwerk öffnen",
    ),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Dieser Vermögenswert ist in der gewählten Wallet nicht mehr verfügbar. Kehren Sie zur Wallet zurück und wählen Sie einen anderen.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Geht darüber ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Fällt unter ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigen Sie mich, wenn der Preis angezeigt wird",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage(
      "Aktivieren Sie diese Warnung",
    ),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie einen gültigen Preis größer als 0 ein",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Entfernen"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Alarm einstellen"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Zielpreis (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage(
      "Update-Benachrichtigung",
    ),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "Token koennen nur innerhalb desselben Netzwerks gesendet werden. Das Senden aus anderen Netzwerken kann zu Verlust fuehren.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage(
      "Scannen zum Empfangen",
    ),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Öffnen Sie den Blockexplorer, um die On-Chain-Aktivitäten dieses Smart Accounts zu sehen.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Version, Website und Support",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "Transaktionsverlauf konnte nicht geladen werden.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Lokaler Transaktionsverlauf Ihrer Wallets. Öffnen Sie einen Vermögenswert, um seine neuesten Aktivitäten zu synchronisieren.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("Alle"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Ausgabeberechtigung für",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Token-Vertrag",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage("Sammelüberweisung"),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "An mehrere Empfänger senden oder CSV importieren",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Biometrische Authentifizierung",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Face ID / Fingerabdruck einrichten",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Sitzungen verwalten; das Trennen widerruft keine Token-Freigaben.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage("Anzeigewährung"),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "Portfoliowerte werden derzeit in US-Dollar angezeigt.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "DeFi-Positionen konnten nicht geladen werden. Zum Wiederholen antippen.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "DeFi-Positionen werden geladen…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "DeFi-Positionen",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Anzeigesprache der App",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Verschlüsselte Wallet-Sicherung exportieren",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Aktueller Finanzierungssatz",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage(
      "Gasgebühren-Übersicht",
    ),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Netzwerkgebühren und Preisalarme",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage("Hardware-Wallet"),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("Mehr laden"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Hauptnetz"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Wallet und Einstellungen verwalten",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Wallets erstellen, importieren und verwalten",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage("Markpreis"),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Maximaler Hebel",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Netzwerke und RPC-Endpunkte verwalten",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage(
      "Offene Positionen",
    ),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Oracle-Preis",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Authentifizierung und Wallet-Schutz",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "Das Angebot hat sich geändert oder ist abgelaufen. Prüfen Sie vor der Bestätigung das neueste Angebot.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("N42 bewerten"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "App-Store öffnen",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Empfängeradressen",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage(
      "Weniger anzeigen",
    ),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Testnetz"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Darstellung und Anzeigemodus",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage("24h-Volumen (USD)"),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Wallet-Verwaltung",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Nur verifizierte DApps automatisch verbinden. Signaturen immer bestätigen.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Zu löschende Browserdaten auswählen",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Browserdaten löschen",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Websitezugriff prüfen und entziehen",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Verbindungen und Sicherheit",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "Zwischengespeicherte Dateien",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Cookies und Websitedaten",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Suchverlauf",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Websites im Browser",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage(
      "Bitte URL eingeben",
    ),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage(
      "Beschreibung eingeben",
    ),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Browser"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Browser-Cache loeschen",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "DApp automatisch verbinden",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Alle schliessen"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Fertig"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Gesamten Verlauf löschen",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "Gesamten Browserverlauf löschen?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage("Verlauf gelöscht"),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("Heute"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("Gestern"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("DApps entdecken"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("Beliebt"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("Brücke"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Lesezeichen"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Werkzeuge"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Noch keine Lesezeichen hinzugefuegt",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("Lesezeichen"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Name"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage(
      "Bitte Namen eingeben",
    ),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Beschreibung"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "Keine verbundenen DApps",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Datenschutz und Daten",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Allen verbundenen Websites den Zugriff entziehen?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "Zugriff dieser Website entziehen? Sie muss erneut um Zugriff auf deine Wallet-Adresse bitten.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Mindestens einen Eintrag auswählen",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("Zustimmen"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage(
      "Die Nachricht wurde geloescht",
    ),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("Transaktionen"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Verbinden"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage(
      "Verfuegbare Netzwerke",
    ),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage(
      "Nachricht signieren",
    ),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("Verbinde"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Kopplung, bitte warten.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Trennen"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Ablehnen"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage(
      "Blockiert",
    ),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage("Achtung"),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("Sicher"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage(
      "Verifiziert",
    ),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie für dieses Netzwerk eine ausgabefähige Mainnet-Wallet. Reine Beobachtungskonten können keine Tauschaktionen signieren.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "Ungültige Transaktionsparameter oder Ausführung fehlgeschlagen. Aktualisieren Sie das Angebot und versuchen Sie es erneut.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "Tausch gesendet, aber der Verlauf konnte nicht aktualisiert werden. Nicht erneut senden.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Die Netzwerkgebühren werden von diesem Smart Account bezahlt.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Ausgabekonto",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Smart Account verwenden",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("Chat-ID"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Teile deine Chat-ID, damit Freunde dich finden.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage(
      "Code erneut senden",
    ),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage("Biometrische Scan-Tipps"),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Scannen Sie Ihren Fingerabdruck oder Ihr Gesicht zur Authentifizierung.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("Tipps"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Einrichten"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Scannen Sie Ihr Gesicht oder Ihren Fingerabdruck, um fortzufahren.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Zurueck"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "QR-Code mit der Google Authenticator-App scannen",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "Oder Schlüssel manuell eingeben:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "6-stelligen Verifizierungscode eingeben",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator zur Bestätigung jeder Wallet-Übertragung erforderlich.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Falscher Code, bitte erneut versuchen",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator nicht konfiguriert",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Bindung erfolgreich",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage(
      "Datumsfilter löschen",
    ),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Passende lokale Einträge exportieren (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "Transaktionsverlauf konnte nicht exportiert werden. Bitte erneut versuchen.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "Filter und CSV-Export umfassen alle passenden Einträge auf diesem Gerät. Öffnen Sie den Vermögenswert, um neuere On-Chain-Aktivitäten zu synchronisieren.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Profil"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Nachrichten"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Verifizierung"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Freund einladen"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Märkte"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("Abgebrochen"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Überprüfen Sie Ihre Netzwerkverbindung und versuchen Sie es erneut",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "Keine Produkte verfügbar",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage(
      "Käufe wiederherstellen",
    ),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage(
      "Käufe werden wiederhergestellt…",
    ),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Wiederholen"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "App Store nicht verfügbar",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Kaufen"),
    "g_key_1": MessageLookupByLibrary.simpleMessage(
      "Entfernen fehlgeschlagen!",
    ),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Gas-Limit"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("Keine weiteren"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Laden "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Adressbuch"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Wallet importieren"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Verwalten"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Neue Adresse"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Loeschen"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Speichern"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Kopieren"),
    "g_key_12": MessageLookupByLibrary.simpleMessage(
      "Wallet erstellen/importieren",
    ),
    "g_key_126": MessageLookupByLibrary.simpleMessage("Design"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("System"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Hell"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Dunkel"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Wallet-Liste"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Keine Daten"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Betrag ungueltig"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Haupt-Wallet"),
    "g_key_140": MessageLookupByLibrary.simpleMessage(
      "Transaktion erfolgreich",
    ),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Falsches Passwort"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Testnetz"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Hauptnetz"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Systemsprache"),
    "g_key_15": MessageLookupByLibrary.simpleMessage(
      "Als Haupt-Wallet festlegen",
    ),
    "g_key_155": MessageLookupByLibrary.simpleMessage("Wallet-Adresse"),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Scannen, um Adresse zu kopieren",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Hinzufuegen"),
    "g_key_16": MessageLookupByLibrary.simpleMessage(
      "Verifizierungs-Wallet auswaehlen",
    ),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Symbol"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Einfuegen"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Blockchain auswaehlen"),
    "g_key_175": MessageLookupByLibrary.simpleMessage(
      "Transaktion fehlgeschlagen",
    ),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Dies ist meine Wallet-Adresse",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Sonstiges"),
    "g_key_185": MessageLookupByLibrary.simpleMessage(
      "Erfolgreich gespeichert",
    ),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Erfolgreich"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "Sind Sie sicher, dass Sie das Wallet loeschen moechten?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Keine Berechtigung fuer Kamerazugriff.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Entdecker"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Max"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Vermoegen"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("Das Ledger ist leer!"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("Transaktionsuebersicht"),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "Verbindungsfehler, QR-Code erneut scannen.",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Passwort bearbeiten"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Altes Passwort"),
    "g_key_208": MessageLookupByLibrary.simpleMessage(
      "Guthaben werden synchronisiert...",
    ),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Privater Schluessel"),
    "g_key_21": MessageLookupByLibrary.simpleMessage(
      "Wallet-Passwort eingeben",
    ),
    "g_key_210": MessageLookupByLibrary.simpleMessage(
      "Fehler beim privaten Schluessel",
    ),
    "g_key_213": MessageLookupByLibrary.simpleMessage("Marktinformationen"),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage(
      "Passwort stimmt nicht ueberein.",
    ),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Guthaben"),
    "g_key_3": MessageLookupByLibrary.simpleMessage(
      "Hinzufuegen fehlgeschlagen!",
    ),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Empfangen"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Uebertragen"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("An"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("QR-Code scannen"),
    "g_key_41": MessageLookupByLibrary.simpleMessage("Wallet-Adresse eingeben"),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Verfuegbares Guthaben"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Betrag"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage(
      "Nicht genuegend Guthaben fuer diese Transaktion.",
    ),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Senden"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("Laden fehlgeschlagen!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Geldbörse"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Erstellen"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("Von"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Bestaetigen"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("Abbrechen"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Alle Token"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Einstellungen"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Konto erfolgreich erstellt",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Kontodetails",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage("Kontoname"),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Kontonamen ein",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage("Kontotyp"),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "Fügen Sie Ihren ersten Vorgang hinzu",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "Vorgang hinzufügen",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Adresse wird berechnet...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Adressberechnung fehlgeschlagen. Bitte erneut versuchen.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Genehmigen"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("Charge"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Atomare Ausführung",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Führen Sie mehrere Vorgänge gleichzeitig aus",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Senden Sie mehrere Transaktionen in einem einzigen Vorgang",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "Die Stapelausführung ist fehlgeschlagen",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "Keine gespeicherten Vorlagen",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Batch-Operationen",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Sparen Sie Gas",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Als Vorlage speichern",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Einreichen...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Stapel erfolgreich übermittelt",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Vorlage laden",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Vorlagenname",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie den Namen der Vorlage ein",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Vorlage gespeichert",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage(
      "Vorlagen",
    ),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Batch-Transaktion",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Genehmigen und tauschen Sie eine Transaktion aus – keine zweistufigen Bestätigungen mehr",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Batch-Aktionen mit einem Klick",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Sponsern Sie Transaktionen oder zahlen Sie Gebühren mit ERC-20-Tokens anstelle von ETH",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Bezahlen Sie Benzin mit einem beliebigen Token",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Stellen Sie den Zugriff über vertrauenswürdige Kontakte wieder her, wenn Sie Ihren privaten Schlüssel verlieren",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Sozialer Aufschwung",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Modulares ERC-7579 Smart Account mit Unterstützung für gaslose Transaktionen",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("von"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("Kette"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("Ketten-ID"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Veränderung"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Überprüfen Sie den Status",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage(
      "Demnächst erhältlich",
    ),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Dies ist eine kontrafaktische Adresse. Es wird bei Ihrer ersten Transaktion bereitgestellt.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Erstellen Sie ein Smart-Konto",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "Erstellen Sie Ihr erstes Smart-Konto",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Sitzungsschlüssel erstellen",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Erstellt"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefiniert",
    ),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "Das Konto wird bei Ihrer ersten Transaktion automatisch bereitgestellt",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Im Einsatz"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage(
      "Bereitstellung...",
    ),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "Die Bereitstellung erfolgt automatisch mit Ihrer ersten Transaktion.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Erleben Sie die nächste Generation von Ethereum-Konten mit erweiterten Funktionen",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Einzelheiten"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "Hybrides EOA/Smart-Konto – keine Bereitstellung erforderlich",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("Fehler"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Geschätztes Benzin",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Stapel ausführen",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Läuft ab"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Fabrik"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("KOSTENLOS"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Gasschätzung fehlgeschlagen, Standardeinstellung verwendet",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage("Gaszahlung"),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Zahlungsoptionen für Gas",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Gas gesponsert",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Gaslos"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Gaslose Transaktionen und Batch-Operationen",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "Modulares Konto mit Plugin-Unterstützung von ZeroDev",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Etikett"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Letzte Aktivität",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "Meine Smart Accounts",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Noch keine Smart-Konten",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Keine Konten entsprechen Ihrem Filter",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "Keine Operationen hinzugefügt",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Keine Sitzungsschlüssel",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage(
      "Nicht bereitgestellt",
    ),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Erstellen Sie ein Smart-Konto (kostenlos, keine ETH erforderlich)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Finanzieren Sie es – erhalten Sie einen beliebigen EVM-Token",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Mit Paymaster können Sie gaslose Transaktionen durchführen",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Operationen"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("Besitzer"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Bezahlen Sie Benzin mit Token",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "Bezahlen Sie Benzin mit Ihrer ETH",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage(
      "Bezahlen Sie mit",
    ),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "Bezahlen Sie mit ETH",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "Chains unterstützt",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Verfügbarkeit prüfen...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Chain-Abdeckung",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie aus, wie Sie die Transaktionsgebühren für Gas bezahlen möchten",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Gesch. Kosten",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Gas-Optionen nicht geladen",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage(
      "Wiederholen",
    ),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Die Übernahme der Gasgebühren ist noch nicht verfügbar. Bitte bezahlen Sie mit Ihrem Kontoguthaben.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("Ausstehend"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("Erlaubnis"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Vorschau der Adresse",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Bereit"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Adresse erhalten",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage(
      "Versuchen Sie es noch einmal",
    ),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("Widerrufen"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "Sind Sie sicher, dass Sie diesen Sitzungsschlüssel widerrufen möchten? Die autorisierte DApp kann keine Transaktionen mehr ausführen.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Sitzungsschlüssel widerrufen",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Lokaler Sitzungseintrag widerrufen",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage(
      "Widerrufen",
    ),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Sitzungsschlüssel wird widerrufen...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Multi-Signatur-Konto mit erweiterten Sicherheitsfunktionen",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("gespeichert"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie Kette aus",
    ),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie Zahlmeister",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Ausgewählt"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Senden Sie Token mit Ihrem Smart-Konto",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "Transaktion fehlgeschlagen",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 Tag"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 Stunde"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 Tage"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 Tage"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "z.B. 100,00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Max. Betrag",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Ich verstehe die Berechtigungen dieses Schlüssels",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Mit genehmigten DApp-Verträgen interagieren",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Sitzungsschlüssel konnte nicht erstellt werden",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Lokaler Sitzungseintrag gespeichert",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "z.B. Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Label / DApp-Name",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Details zum Sitzungsschlüssel",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Gültig für",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Hohes Risiko — nur vertrauenswürdige DApps",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage(
      "Sitzungsschlüssel",
    ),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Nur lokale Einträge. Berechtigungen auf der Blockchain bleiben unverändert.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "DApp-Zugriff",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Volle Kontrolle",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Nur Senden",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Hohes Risiko",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Niedriges Risiko",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Mittleres Risiko",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Berechtigungen vor Bestätigung prüfen",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "Berechtigungsebene wählen",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Token im gesetzten Limit übertragen",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Einfaches Smart-Konto mit Einzeleigentümer – für die meisten Benutzer empfohlen",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Intelligente Konten",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Intelligente Geldbörse",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Ausgabenlimit",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Gesponsert (kostenlos)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage(
      "Intelligentes Konto",
    ),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage("Gesamtgas"),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage(
      "Transaktionen",
    ),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage("Alle anzeigen"),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Adresse"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage(
      "Bitte Namen eingeben",
    ),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Bitte Adresse eingeben",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Bitte waehlen Sie einen Coin-Typ",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage(
      "Adresse bearbeiten",
    ),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage(
      "Erfolgreich geloescht",
    ),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Coins auswaehlen"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Coins suchen"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Erweiterte Funktionen",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Entdecken"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage(
      "Verteilen",
    ),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage("Beendet"),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "Keine verifizierten Aktionen verfügbar",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("Ausstehend"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Quellen"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Öffnen Sie „Quellen“, um von Anbietern gepflegte Aktionsverzeichnisse zu durchsuchen.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Aktionen von Drittanbietern können bösartig sein. Prüfen Sie vor dem Signieren die Projektdomain und die Transaktionsdetails.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage("Airdrops"),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage("Demnächst"),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("BELIEBT"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("LIVE"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Empfänger hinzufügen",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Ausstrahlung...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage(
      "Alles löschen",
    ),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Bestätigen Sie die Stapelübertragung",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Weiter"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "CSV-Format: Adresse,Betrag,Bezeichnung",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("Fertig"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Gas schätzen...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "Die Stapelübertragung unterstützt nur EVM-Ketten",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage(
      "CSV exportieren",
    ),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Hilfe zur Stapelübertragung",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage(
      "CSV importieren",
    ),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "Notiz ist optional",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Nutzen Sie Multicall3 für niedrigere Gasgebühren",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "Keine unterstützten Token",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage("Empfänger"),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie Token aus",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Senden Sie Token in einer Transaktion an mehrere Adressen",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage(
      "Unterzeichnung...",
    ),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Wischen Sie nach links, um einen Empfänger zu entfernen",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage(
      "Stapelüberweisung",
    ),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Gesamtbetrag",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "Blockexplorer-URL (optional)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Kette wird nicht unterstützt",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage(
      "Am günstigsten",
    ),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Sie erhalten (geschätzt)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage(
      "Am schnellsten",
    ),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage(
      "Angebot einholen",
    ),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Bridge-Verlauf",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "Keine Routen verfügbar",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage(
      "Empfohlen",
    ),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage(
      "Aktualisieren",
    ),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Route"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Chain suchen...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("Auswählen"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Token auswählen",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage("Schlupf"),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Abgeschlossen",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "Fehlgeschlagen",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "In Bearbeitung",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "Ausstehend",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Brücke"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Bridge fehlgeschlagen",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "Transaktion ausstehend",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Bridge erfolgreich",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Gesperrt bis",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Stellen Sie sicher, dass die Sperrfrist abgelaufen ist, bevor Sie Ihre Einlösung absenden.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC ist immer noch gesperrt",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage(
      "vBTC einlösen",
    ),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Entsperrt – bereit zum Einlösen",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Ich verstehe die Risiken und möchte fortfahren",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Weiter abstecken",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Wie es funktioniert",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC wird gesperrt, bis die Zeitsperre abläuft. Schließen Sie den Absteckvorgang in der Benutzeroberfläche unten ab.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "Ihr BTC wird für den gesamten Einsatzzeitraum gesperrt. Eine vorzeitige Auszahlung ist nicht möglich.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "Die Sperre wird durch Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) erzwungen und kann nicht umgangen werden.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Smart-Contract-Risiko: Obwohl geprüft, ist kein Protokoll völlig risikofrei.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Mindesteinsatz: 0,001 BTC. Mindestsperrdauer: 0,125 Tage (~3 Stunden).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Risikowarnung",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "Ihr BTC ist in einer 2-aus-2-Multisig-Adresse mit Zeitschloss (CLTV) gesperrt, gesichert durch Ihren Schlüssel und den N42-Kanisterschlüssel.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "Sperren Sie Ihren BTC",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Nach der Bestätigung in der Kette wird vBTC im Verhältnis 1:1 in Ihr Wallet übertragen.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "vBTC prägen",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Halten Sie vBTC, um Einsatzprämien zu erhalten. vBTC ist auch in DeFi-Protokollen verwendbar.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Verdienen Sie Belohnungen",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Wenn die Sperrfrist abgelaufen ist, brennen Sie Ihr vBTC, um Ihr ursprüngliches BTC zurückzuerhalten.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Nach dem Entsperren einlösen",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "BTC-Staking in Selbstverwahrung",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Verstanden"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. Wählen Sie einen Token mit NFT-Unterstützung aus",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. Gehen Sie zur Registerkarte NFT",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Wählen Sie das NFT aus, das Sie brennen möchten",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. Tippen Sie auf die Schaltfläche „Brennen“.",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("Schritte:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Um einen NFT zu brennen, gehen Sie bitte zur NFT-Detailseite und tippen Sie auf die Schaltfläche „Brennen“.",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Beliebte Netzwerke (zum Ausfüllen antippen)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Diese Kette unterstützt noch keine Übertragungen, bleiben Sie dran",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Alle Vermögenswerte liegen unter 1 US-Dollar",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Sonstige Vermögenswerte",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie, um alle anzuzeigen",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("Neu"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage("Konto"),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Diese Website möchte Ihre Wallet-Adresse sehen und Transaktionen vorschlagen. Ohne Ihre Zustimmung kann sie keine Gelder bewegen.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Wallet verbinden",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Dieses Gerät scheint gerootet oder mit einem Jailbreak versehen zu sein. Die Wallet-Nutzung auf einem kompromittierten Gerät erhöht das Risiko von Schlüsseldiebstahl und unbefugtem Zugriff. Gehen Sie vorsichtig vor.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Warnung zur Gerätesicherheit",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "Genehmigt! Tippen Sie auf „Tauschen“, um fortzufahren.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Genaue Menge",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Unbegrenzt",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Unbegrenzte Genehmigung: Der Router kann dieses Token jederzeit ausgeben. Standard, birgt jedoch Risiken bei Kompromittierung.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage("Genehmigen…"),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage("Beste Route"),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "Beste Quelle",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("Blockchain"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Swap bestätigen",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage(
      "Gas-Schätzung",
    ),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "DEX-Verlauf",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "Min. Erhalten",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("Keine Token"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "Keine Token gefunden",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Preisdiagramm",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage(
      "Preiseinfluss",
    ),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Angebot fehlgeschlagen",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "Der Kursdienst ist vorübergehend nicht verfügbar. Bitte versuchen Sie es später erneut.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Symbol / Name / Adresse suchen",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("Auswählen"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Maximaler Schlupf",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Bestätigt",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage(
      "Fehlgeschlagen",
    ),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "Ausstehend",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage(
      "Angeboten",
    ),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Tauschen"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Swap erfolgreich eingereicht",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "Der Tokendienst ist nicht verfügbar. Eine eingeschränkte Offline-Liste wird angezeigt.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Tausch blockiert: Die Router-Adresse ist unbekannt. Zu Ihrer Sicherheit wurde die Transaktion abgebrochen.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Sie zahlen"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage(
      "Sie erhalten",
    ),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Aktive Produkte",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage(
      "Sammelüberweisung",
    ),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage(
      "Beste Jahresrendite",
    ),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Verbrennen"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("N kaufen"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "N mit dem N42-Protokoll kaufen",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Verifizierte Aktionen von Drittanbietern finden",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Cross-Chain-Transfer",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Tägliche On-Chain-Punkte",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("DEX-Tausch"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Staking starten",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "APY wird geladen...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("Bergbau"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage(
      "Verdienen Sie mehr",
    ),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Nativer Solana-Einsatz",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Positionen",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Verdiene Belohnungen durch Teilnahme am Knoten-Mining",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage("Perpetuals"),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Schnelle Tools",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage("Empfohlen"),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Tauschtyp wählen",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Einzahlen",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "Tägliche Erträge mit USDC / USDT / DAI erzielen",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "Derzeit sind keine Stablecoin-Märkte verfügbar",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Stablecoin-Erträge",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "Stake ETH mit Lido",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Tauschen"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("Verdienen"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Gesamtertrag",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage(
      "Alle anzeigen",
    ),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Gelöste Adresse aktualisiert",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage(
      "Fortgeschritten",
    ),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage(
      "Jahresgebühr",
    ),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("Verfügbar"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("Grundpreis"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Verfügbarkeit prüfen...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("Begehen"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "Commit fehlgeschlagen",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "Die Registrierungsverpflichtung ist abgelaufen. Bitte starten Sie den Registrierungsprozess erneut.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage(
      "Sich verpflichten...",
    ),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Bestätigen Sie die Verlängerung",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Bestätigen und senden",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Bestätigen Sie die ENS-Auflösung",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Adresse kopiert",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Aktueller Ablauf",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage("Tage übrig"),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "Registrieren und verwalten Sie Ihre .eth-Domainnamen",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "ENS-Name erkannt",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("Läuft ab"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Anmeldezeitraum verlängern",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("Fehlgeschlagen"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Abschluss der Registrierung",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "Beginnen Sie mit ENS",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "Holen Sie sich Ihren .eth-Namen",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Ungültige Adresse (muss 0x + 40 Hexadezimalzeichen sein)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Ungültiger ENS-Name",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage(
      "gehört jetzt dir!",
    ),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Bitte lassen Sie die App während der Registrierung geöffnet",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Verwalten Sie Ihre Web3-Identität",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Mindestens 3 Zeichen",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage(
      "Meine Domains",
    ),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("ENS-Name"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage(
      "Neuer Ablauf",
    ),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Neue Eigentümeradresse",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Noch keine Domains",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("Besitzer"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Bitte warten",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Premium-Name",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Preisaufschlüsselung",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Primär"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Primärer Name erfolgreich festgelegt",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "Verarbeitung...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "Registrieren Sie ENS",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("Registrieren"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "Ihre dezentrale Identität auf Ethereum",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "Die Registrierung ist fehlgeschlagen",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Registrieren Sie sich jetzt",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Registrieren...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Anmeldeinformationen",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Anmeldezeitraum",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Ablauferinnerung aktivieren",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "30, 7 und 1 Tag vor Ablauf benachrichtigen",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Erneuern"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Erweitern Sie Ihre Domainregistrierung",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Erneuerung erfolgreich",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Aufgelöste Adresse",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "ENS wird gelöst...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Suchen"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Finden Sie verfügbare .eth-Namen",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Suchen Sie nach einem .eth-Namen",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Geben Sie einen ENS-Namen für die Suche ein",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Suchen und registrieren",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage(
      "Suchen Sie nach ENS",
    ),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "Senden an eigene Adresse nicht möglich",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Ethereum-Namensdienst",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Als primär festlegen",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Standardname",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Beginnen Sie mit der Registrierung",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("Schritt 1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("Schritt 2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("Schritt 3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Subdomain erstellen",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Subdomain erstellt",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Subdomain löschen",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Diese Subdomain wird dauerhaft gelöscht.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Subdomain gelöscht",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Noch keine Subdomains",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Verwenden Sie nur Buchstaben, Zahlen und Bindestriche",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Subdomain-Label",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "z.B. Blog, E-Mail, App",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Adresse des Eigentümers",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Lassen Sie das Feld leer, um die aktuelle Brieftasche zu verwenden",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("Subdomains"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("Erfolg!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage("Vorschläge"),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Textaufzeichnungen",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage("ENS-Manager"),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("Insgesamt"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Übertragen"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Übertragen Sie das Eigentum an eine andere Adresse",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Übertragung erfolgreich",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "Die Übertragung ist irreversibel. Stellen Sie sicher, dass die Adresse des neuen Eigentümers korrekt ist.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Versuchen Sie es mit einem anderen Namen",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "Die ENS-Registrierung ist ein zweistufiger Prozess",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "Nicht verfügbar",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("Warte"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "Die Wartezeit verhindert Front-Running-Angriffe",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Eine Wartezeit verhindert ein Front-Running",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("Warten..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Bitte überprüfen Sie die aufgelöste Adresse, bevor Sie fortfahren. ENS-Namen können von ihrem Eigentümer übertragen oder geändert werden.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("Jahr"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("Jahre"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "Ihre Identität",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "Fehler beim Parsen der Antwortdaten!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Dio-Fehler"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "Syntaxfehler bei Anfrage",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "Nicht autorisiert, bitte anmelden",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage(
      "Zugriff verweigert",
    ),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("Anfragefehler"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage(
      "Anfrage abgelaufen",
    ),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage("Serverfehler"),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Dienst nicht implementiert",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("Gateway-Fehler"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "Dienst nicht verfuegbar",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage("Gateway-Timeout"),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "HTTP-Version wird nicht unterstuetzt",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "Anfrage fehlgeschlagen, Fehlercode:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "System ist ausgelastet, bitte spaeter erneut versuchen",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "Anfragefrequenz ist zu hoch",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage(
      "Dekodierung fehlgeschlagen",
    ),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "Die Transaktion befindet sich bereits auf der Blockchain",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "Zertifikatskonfigurationsfehler!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "Statuscode-Konfigurationsfehler!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage(
      "Unbekannter Fehler!",
    ),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "Netzwerkverbindung abgelaufen, bitte Netzwerkeinstellungen ueberpruefen!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "Server ist nicht erreichbar. Bitte spaeter erneut versuchen!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "Anfrage wurde abgebrochen, bitte erneut anfordern!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage(
      "Keystore exportieren",
    ),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage("Backup-Tipps"),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "Verwenden Sie ein Passwort-Management-Tool zum Speichern.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Kopiert"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      "Kopieren abgebrochen",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      "Identitaets-Wallet",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "Verschluesselte private Schluesseldatei.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      "Importmethode",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "Keystore-Datei",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie die Keystore-Informationen ein.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Privaten Schluessel exportieren",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Wer den Keystore und das Passwort hat, hat volle Kontrolle ueber die Wallet-Vermoegen.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Sorgfaeltig notieren und an einem sicheren Ort aufbewahren. Mehrere physische Kopien sind die sicherste Aufbewahrungsmethode.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Wenn Ihr privater Schluessel verloren geht, kann er nicht wiederhergestellt werden. Erstellen Sie ein physisches Backup und bewahren Sie es sicher auf.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Offline speichern",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "Speichern Sie nicht in E-Mail, Notizblock, Cloud-Speicher oder unsicherer Chat-Software.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "Nicht über das Netzwerk senden",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Senden Sie sie niemals über Netzwerktools. Wenn Hacker sie erhalten, ist der Verlust unwiederbringlich.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "Verwenden Sie Tools zum Speichern",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Ich verstehe, dass jeder, der diese Datei und das Passwort erhält, die vollständige Kontrolle über mein Guthaben hat – ein Verlust ist dauerhaft und nicht wiederherstellbar",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Wallet-Passwort eingeben, um Export zu bestätigen",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Wallet-Passwort eingeben, um privaten Schlüssel anzuzeigen",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Filtern"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Gasalarm"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Alarm, wenn oben",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigung, wenn unten",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Schwelle (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("Grundgebühr"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefiniert",
    ),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Schnell"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Die Gaspreise schwanken je nach Netznachfrage. Niedrigeres Gas = langsamere Bestätigung, höheres Gas = schnellere Bestätigung.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage(
      "Maximale Gebühr",
    ),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage(
      "Netzwerk ausgelastet",
    ),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage(
      "Netzwerk frei",
    ),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Netzwerk normal",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage("Preistrend"),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Prioritätsgebühr",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Gaspreise in Echtzeit",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage(
      "Gas-Einstellungen",
    ),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Langsam"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Standard"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage("Gas-Tracker"),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Konto bereits importiert",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Hinzufügen"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage(
      "Konto hinzufügen",
    ),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Adresse kopiert",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Stellen Sie sicher, dass Ihr Gerät entsperrt und Bluetooth aktiviert ist, bevor Sie eine Verbindung herstellen.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Überprüfen Sie die App",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Neues Gerät anschließen",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Keystone verbinden (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Ledger verbinden (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Trezor verbinden (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Verbunden"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage("Verbinden..."),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("Trennen"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Zurück"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Keystone verbinden",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "Scannen Sie diesen QR-Code mit Ihrem Keystone-Gerät, um die Transaktion zu signieren",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage(
          "Richten Sie Ihre Kamera auf den QR-Code, der auf Ihrem Keystone-Gerät angezeigt wird",
        ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Keystone-Signatur scannen"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Scannen Sie den QR-Code von Ihrem Keystone-Gerät, um Konten zu importieren",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Tippen Sie hier, um die Keystone-Antwort zu scannen",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("Mehr laden"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Konten werden geladen...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "Bitte auf Ihrem Gerät bestätigen, falls aufgefordert",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "Keine Konten gefunden",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "Derzeit ist keine App geöffnet",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Gerät nicht verbunden",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "Nicht verbunden",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Entfernen"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Gerät entfernen",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Geräte",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Unterstützte Geräte",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("Heute"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "Verbindung zu Trezor konnte nicht hergestellt werden. Stellen Sie sicher, dass USB angeschlossen ist.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Trezor verbinden",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor wurde erfolgreich verbunden",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Mit Trezor verbinden...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Schließen Sie Ihr Trezor-Gerät per USB-Kabel an und entsperren Sie es",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Konten anzeigen",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Wallet-Konten",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("Gestern"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Ein Waehrungs-Wallet fuer diesen Typ existiert bereits.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "Keystore konnte nicht gelesen werden",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage(
      "Schlüsselspeicher",
    ),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "Sind Sie sicher, dass Sie die App beenden moechten?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Verfügbare Punkte",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Heute eingecheckt",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Einchecken",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage(
      "Fertig",
    ),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "Check-in fehlgeschlagen",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Check-in auf N42 bestätigt",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Kopieren"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Täglicher Check-in",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Die Rangliste ist leer",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Ihren Empfehlungscode teilen",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Freunde einladen",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Rangliste",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Kein Punkteverlauf",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Noch keine Empfehlungen. Teilen Sie Ihren Code, um loszulegen.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "Keine Belohnungen verfügbar",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "Keine Aufgaben verfügbar",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Keine aktive Wallet",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Offchain-Punkte",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage(
      "Empfehlungen",
    ),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage(
      "Belohnungen",
    ),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Aufgaben"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Punkte"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Insgesamt verdient",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Dienst nicht verfügbar",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Verwendet"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Twitter"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Browser"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("Telegramm"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Zwietracht"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("Youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("Marktkapitalisierung"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("Handelsvolumen"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Gesamtangebot"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("Im Umlauf"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("Ueber"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("Mehr"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Links"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("Webseite"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Ketten verwalten",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage("Verfügbar"),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Erfordert Abstecken",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Bitte Seed-Phrase eingeben",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("Signieren"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Bitte zuerst eine Nachricht eingeben",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage(
      "Signieren fehlgeschlagen",
    ),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "Zu signierende Nachricht eingeben",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("Signatur"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage(
      "Nachricht signieren",
    ),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "Das Signieren von Nachrichten wird für diese Blockchain noch nicht unterstützt",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Signieren Sie nur Nachrichten, denen Sie vollständig vertrauen. Eine bösartige Nachricht könnte Aktionen in Ihrem Namen autorisieren.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("Gesamt"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Name"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Zurueck"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage(
      "Transaktion eingereicht",
    ),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Ungültige Wallet-Adresse",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Gleichgewicht"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Diese Aktion ist irreversibel. Der NFT wird an die Brennadresse gesendet.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("NFT brennen"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Sammlung"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("Vertrag"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage(
      "Beschreibung",
    ),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "NFTs konnten nicht geladen werden. Tippen Sie, um es noch einmal zu versuchen.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("Alle"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("Video"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("Boden"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("NFT-Galerie"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage(
      "Spam ausblenden",
    ),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage(
      "Inschrift #",
    ),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "Keine NFTs gefunden",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "Kein Explorer-Link verfügbar",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "Videowiedergabe wird nicht unterstützt",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage(
      "Ordnungszahlen",
    ),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "Ordinalzahlenübertragungen werden noch nicht unterstützt",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("Menge"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Suchen Sie nach Name oder Sammlung",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("NFT senden"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Solana NFT-Transfers stehen bald an",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage("Token-ID"),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("Typ"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("Andere"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Passwörter stimmen nicht überein",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Marktdaten sind nur lesbar. Diese Version unterstützt keine Auftragserteilung.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Aus Telefongalerie auswaehlen",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage(
      "Öffentlicher Schlüssel",
    ),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Zahlungsanforderung",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage(
      "Netzwerk entfernen",
    ),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Zurücksetzen"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Wiederholen"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "Token oder Blockchain der Zahlungsanforderung fehlen in dieser Wallet",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Seien Sie vorsichtig",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Vertragssicherheit prüfen...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Hohes Risiko erkannt",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Vertraglich geprüfter Safe",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage(
      "Memo / Notiz",
    ),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Memo / Notiz (optional)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage("QR-Code teilen"),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage("Link teilen"),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Teilen-Methode",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Geschätzte Guthabenänderungen",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "Die Transaktion wird wahrscheinlich fehlschlagen",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "Transaktion wird simuliert…",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "Transaktionssimulation bestanden",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Simulation für dieses Netzwerk nicht verfügbar",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Chatten"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("Aktiv"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Aktive Positionen",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Betrag"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Betrag, der zurückgenommen werden soll",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage(
      "Durchschnittlicher effektiver Jahreszins",
    ),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "Die Transaktion wurde erstellt. Das Senden aus der Wallet wird für diese Blockchain noch nicht unterstützt.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("Provision"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Schätzung: Tägliche Belohnung",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Schätzung: Jährliche Belohnung",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Gehen Sie zu Tauschen",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Flüssiges Abstecken",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage(
      "Flüssigkeit",
    ),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Ihr Liquid-Token kann direkt am DEX gehandelt werden. Verwenden Sie Swap, um es wieder gegen das native Asset auszutauschen.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Mindesteinlage",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Positionen zum Auflösen",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage("Kein Schloss"),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Noch keine Absteckpositionen",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "Keine Validatoren gefunden",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Wallet-Adresse nicht verfügbar",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Übersicht über den gesamten Einsatz",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Meine Positionen",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("Protokolle"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Belohnungen"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Suchvalidatoren...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie einen Validator aus",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie eine Position aus, die Sie aufheben möchten",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Validator auswählen",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage(
      "Sortieren nach",
    ),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("Staken"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("Abgesteckt"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Beginnen Sie mit dem Abstecken",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Staking-Transaktion gesendet",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("Abstecken"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "Transaktion erfolgreich vorbereitet",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage("Entsperren"),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage("Entstaken"),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Aktualisierung...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage("Validator"),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage(
      "Sie erhalten",
    ),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Abgeschlossen"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Gas-Preis"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("Maximale Gasgebuehr"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage(
      "Maximale Gebuehr pro Gas",
    ),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("Ausstehend"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Fehlgeschlagen"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Fortfahren"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage("Wallet-Passwort"),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage(
      "Falsches Wallet-Passwort",
    ),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Bitte Wallet-Passwort eingeben",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage("Gasgebuehr-Rate"),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "Durchschnittliche Gasgebuehr-Rate des letzten Blocks",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("Ausgehend"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "Geben Sie eine ganze Zahl groesser als 0 ein.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage(
      "Daten konnten nicht abgerufen werden",
    ),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Empfaengeradresse ueberpruefen",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Suchen"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Kein Konto"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("Eingehend"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Ungueltige Adresse"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Kontoverifizierung erfolgreich",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Verbrauchtes Gas"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage(
      "Hinzufügen",
    ),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Token hinzugefügt",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Alle abwählen",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "Keine neuen Token gefunden",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "Ignorieren",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Alles auswählen",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Entdeckte Token",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Diese Adresse gehört zu einem Jetton-Wallet-Vertrag. Dorthin gesendete Token lassen sich nicht zurückholen. Gib die TON-Wallet-Adresse des Empfängers ein.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage(
      "Transaktionshistorie",
    ),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage("Transaktionsdetails"),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Bitte Transaktionsbelege im Verlauf ansehen",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Ausgabebetrag"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Empfangsbetrag"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Startdatum",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Datumsbereich",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage("Enddatum"),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage(
      "Richtung",
    ),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Keine Transaktionen entsprechen Ihrem Filter",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage(
      "Neueste Version gefunden",
    ),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("Sofort aktualisieren"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage("Neue Version gefunden"),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage(
      "Bereits die neueste Version",
    ),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Seed-Phrase anzeigen",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Versuchen Sie jetzt, Ihre Seed-Phrase erneut einzugeben.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage(
      "Konto importieren",
    ),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Konto erstellen"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage(
      "Sie sind fertig!",
    ),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Sie koennen jetzt Ihr Wallet vollstaendig nutzen.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Loslegen"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage(
      "Vorerst ueberspringen",
    ),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Sie koennen das Backup der Seed-Phrase vorerst ueberspringen und es bei Bedarf jederzeit in den Einstellungen erneut durchfuehren.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage(
      "Direkt erstellen",
    ),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage(
      "Erfolgreich erstellt",
    ),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Wenn Sie Ihre Wallet-Details einsehen oder den Keystore exportieren moechten, gehen Sie zu Seitenleiste > Wallet verwalten ",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Meinen Keystore exportieren",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Sichern Sie Ihr Wallet durch ein Backup",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Ein Keystore ist ein Repository fuer Sicherheitszertifikate und zugehoerige private Schluessel.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Schritt 1: Gehen Sie zu Wallet verwalten.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Schritt 2: Waehlen Sie die Wallet-Adresse aus.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Schritt 3: Druecken Sie Keystore exportieren.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Zu Wallet verwalten gehen",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage(
      "Zurueck zur Startseite",
    ),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage(
      "Wallet hinzufuegen",
    ),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Ein Wallet mit einer Seed-Phrase erstellen.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage(
      "Wallet-Namen eingeben",
    ),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "Sie haben Ihre Wallet-Seed-Phrase nicht gesichert!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("Jetzt sichern"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage(
      "Wallet-Passwort festlegen",
    ),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage("Wallet sichern"),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Bitte notieren Sie die folgende Seed-Phrase",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Starten"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "Mit dem Internet verbundene Geraete koennen Ihre Informationen preisgeben. Wir empfehlen, die Seed-Phrase aufzuschreiben und sicher aufzubewahren.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Warnung: Geben Sie Ihre Seed-Phrase niemals an andere weiter. N42Wallet wird Sie niemals nach diesen Informationen fragen. Seien Sie aeusserst vorsichtig und bewahren Sie sie offline sicher auf. Wenn Ihre Seed-Phrase offengelegt wird, koennten Sie alle Ihre Vermoegen verlieren und sie nicht wiederherstellen koennen.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Warnung: Die Seed-Phrase ist die einzige Moeglichkeit, Ihre Wallet-Vermoegen wiederherzustellen.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage(
      "Naechster Schritt",
    ),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Klicken, um Seed-Phrase anzuzeigen",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Bitte stellen Sie sicher, dass sich keine anderen Personen oder Kameras in der Naehe befinden",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Seed-Phrase bestaetigen",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage(
      "Wallet-Informationen",
    ),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage("Wallet-Name"),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "Bitte sichern Sie zuerst Ihre Wallet-Seed-Phrase!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Seed-Phrase ueberpruefen",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Geben Sie jetzt Ihre Seed-Phrase ein.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("Phrase festlegen"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Bitte notieren Sie Ihre Seed-Phrase und bewahren Sie sie sicher auf. Sie benoetigen sie, um Ihr Kryptowaehrungs-Wallet zu importieren oder wiederherzustellen.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage(
      "Wallet bearbeiten",
    ),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Zeit"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Ergebnis"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage(
      "Transaktions-Hash",
    ),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Hinzufuegen"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Pfad"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Blockieren"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Wert"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Nonce"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Beschleunigen"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Hinweis"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "Der aktuelle Token wurde nicht hinzugefuegt.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Geben Sie Ihre Seed-Phrase mit durch Leerzeichen getrennten Woertern ein",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage(
      "Wallet importieren",
    ),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "Das aktuelle Token-Guthaben ist unzureichend.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("Signaturfehler"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage(
      "Wallet verwalten",
    ),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Eine Ersatztransaktion wird mit derselben Nonce und etwa 20 % höheren Gasgebühren gesendet. Sie wirkt nur, solange die ursprüngliche Transaktion noch aussteht.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Ersatztransaktion gesendet",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage(
      "Beschleunigen",
    ),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie die Ethereum-Adresse ein (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "Eine reine Watch-Wallet kann keine Transaktionen senden oder signieren",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage(
      "Uhrenbrieftasche",
    ),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Verfolgen Sie jede EVM-Adresse ohne privaten Schlüssel",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Reserviert"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Basisreserve"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage(
      "Inkrementelle Reserve",
    ),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Anzahl der Besitzobjekte",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Wie man den Gesamtreservebetrag berechnet",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Gesamtreserve = Basisreserve + (Anzahl der Besitzobjekte x Inkrementelle Reserve)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage(
      "Der Livestream ist beendet",
    ),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Folgen"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Folgen-Funktion in Kürze",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID und Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Gestenpasswort"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage(
      "Gestenpasswort festlegen",
    ),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Zeichnen Sie Ihr Gestenmuster",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage(
      "Bestätigen Sie Ihr Gestenmuster",
    ),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage(
      "Aktuelles Gestenmuster zeichnen",
    ),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Gestenpasswort zurücksetzen",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Zu viele Fehlversuche, bitte erneut versuchen",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage(
      "Wallet-Passwort hinzufuegen?",
    ),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage(
      "Überweisungsbestätigung",
    ),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Für jede Überweisung aus der Wallet eine biometrische Bestätigung (Face ID / Fingerabdruck) verlangen.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Gestenpasswort nicht festgelegt",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Gestenpasswort zur Bestätigung jeder Wallet-Übertragung erforderlich.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Erfolgreich"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Fehlgeschlagen"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "Biometrische Erkennung ist nicht aktiviert",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "Biometrische Verifizierung hinzufuegen?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("30D-Änderung"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("7D-Änderung"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("ATH"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage("Markttiefe"),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Noch keine Merkliste",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage(
      "Hoch 24 Stunden",
    ),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Liquiditätsbewertung",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage(
      "Niedrig 24 Stunden",
    ),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Nachrichten"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Keine Diagrammdaten",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage(
      "Keine Ergebnisse",
    ),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Rang"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Suchen"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Münzen suchen...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Im Trend"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "Beobachtungsliste",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage(
      "Nicht mehr warten",
    ),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Sie können wieder senden. Die frühere Transaktion wird weiterhin geprüft.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Weiter warten",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Eine frühere Überweisung von dieser Adresse wurde noch nicht bestätigt und ihr Ergebnis lässt sich noch nicht feststellen, daher sind neue Überweisungen gesperrt. Wenn Sie nicht länger darauf warten, bleibt sie im Verlauf als ausstehend und wird weiterhin geprüft. Warnung: Sie kann trotzdem noch auf der Blockchain ausgeführt werden – wenn Sie erneut senden, zahlen Sie möglicherweise doppelt. Prüfen Sie die frühere Transaktion zuerst in einem Block-Explorer.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Status der vorherigen Transaktion unbekannt",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "Inaktivitätswert des Validators ist hoch. Überprüfen Sie Ihren Knotenstatus, um Strafen zu vermeiden.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("N entsperren?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Cloud-Verifizierungsaktivitaet",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage(
      "Verifizierungseinstellungen",
    ),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Musik zur Hintergrundüberprüfung",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Standard"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Stumm"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Wenn die Hintergrundüberprüfung aktiviert ist, wird die Musik im Hintergrund abgespielt. Wenn die Musik stoppt, wird auch die Verifizierung beendet.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Ihre Stufe"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "Einrichtung erfordert eine kleine Menge fuer Gas.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "Sie sind erfolgreich einem Gruppenknoten auf N42Wallet beigetreten. Teilen Sie den Link, um Freunde einzuladen, den Knoten zu aktivieren und die Verifizierung zu starten!",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Mit Freunden teilen",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Fortfahren"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "Ich habe gerade einen Knoten auf @N42Wallet eingerichtet und die Verifizierung auf mobilen Geraeten gestartet! Komm und mach mit. Die dezentralisierte Zukunft ist mobil!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("Mineralisch"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("Knoten"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Netzwerk"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Wechseln Sie zwischen Testnet und Mainnet für Cloud Mining.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "Einloesung nach 768s verfuegbar.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Anfragen davor werden nicht bearbeitet.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Zuhause"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage(
      "Heutige Belohnung",
    ),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Bitte behandeln Sie die folgenden Daten als wichtigen Schluessel. Wir empfehlen, sie sofort zu kopieren und an einem vertrauenswuerdigen Ort zu sichern.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("Daten kopieren"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Inaktiv"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage(
      "Import erfolgreich",
    ),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "Verschluesselte Daten duerfen nicht leer sein!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "Passwort darf nicht leer sein!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Entschluesselung fehlgeschlagen. Bitte ueberpruefen Sie, ob das Passwort korrekt ist!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "Nicht unterstuetztes verschluesseltes Datenformat!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage(
      "Gestrige Belohnungen",
    ),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage(
      "Verschluesselte Daten",
    ),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage(
      "Dateien importieren",
    ),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Bitte verschluesselte Daten eingeben.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage("Importiere..."),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Bestaetigung"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "Die Einloesung dauert einige Zeit, bitte warten Sie einen Moment!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "Belohnung sammelt sich taeglich an und wird erst an Ihr N-Wallet gesendet, wenn sie ~0,5 N erreicht.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage(
      "Gesamtbelohnungen",
    ),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Geminter Wert"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage("Aufgabendetails"),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Zusammenfassung"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Aktivitäten"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Abgebauter Gesamtwert",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("Überprüfung seit"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage(
      "Anzahl der Gewinne",
    ),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage(
      "Verifizierter Wert",
    ),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage(
      "Plaene auswaehlen",
    ),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Entsperrungszeitraum: Jederzeit entsperrbar",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Maximale jaehrliche Belohnung",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage(
      "Belohnungsverteilung",
    ),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage("Taegliches Limit"),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Geschwindigkeit"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage(
      "Verifizierungsplaene",
    ),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Zahlungsmethode auswaehlen",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage("Zahlungsmethoden"),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("Mit N bezahlen"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage("Wallet-Guthaben"),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "Sie haben nicht genuegend N fuer diese Transaktion",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "Möchten Sie wirklich überspringen?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "Sie erhalten keine Verifizierungsprämien, bis Sie sich für einen der Pläne entscheiden.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Deaktiviert"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("Belohnung"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Mehr anzeigen"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage(
      "Verifizierungsstatus",
    ),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("Zum Entsperren"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Überspringen"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("Letzte 7 Tage"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage(
      "Gesammelte Belohnungen",
    ),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Sperren Sie N, um Verifizierungsbelohnungen zu starten.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage(
      "Erhaltene Belohnungen",
    ),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Fortgeschritten"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Einstieg"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("Profi"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage(
      "VOLLSTÄNDIGER KNOTEN",
    ),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("MIN./TAG"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage(
      "Erweiterter Knoten",
    ),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Einstiegs-Knoten"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Pro-Knoten"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 Bloecke/Tag ~ 70 Min.",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("Entsperrdatum"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 Bloecke/Tag ~ 15 Min.",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "128 Sekunden pro Pruefung",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "Die Testkette wird aktualisiert und Bloecke koennen voruebergehend nicht verifiziert werden.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Werden Aufgaben an vier aufeinanderfolgenden Tagen nicht erledigt, gibt es keine Einnahmen und es besteht ein Strafrisiko.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage("Risikobewertung"),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("Einloesen"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Bitte speichern Sie zuerst das oeffentliche und private Schluesselpaar des Validators.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Exportieren"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Die heutige Verifizierungszeit",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Unzureichende Mittel fuer die Uebertragung.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage("Validator-Liste"),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Validator importieren",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "Der Validator existiert bereits",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Niedriges Risiko"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage("Maessig Risiko"),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage(
      "Belohnungen der letzten 7 Tage",
    ),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Hohes Risiko"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "Der Vertrag wird geladen und kann derzeit nicht verifiziert werden. Bitte warten Sie einen Moment!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage("Sicherheitstipps"),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage(
      "Hintergrundverifizierung",
    ),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Bitte bewahren Sie Ihren privaten Schluessel oder Ihre Seed-Phrase sicher auf.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "Ihr privater Schluessel oder Ihre Seed-Phrase ist das einzige Zugangsrecht zu Ihren Wallet-Vermoegen.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Bitte bewahren Sie sie an einem sicheren Ort auf (Papier, Passwort-Manager, etc.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "Machen Sie keine Screenshots, laden Sie sie nicht ins Internet hoch und teilen Sie sie mit niemandem.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Einmal verloren oder kompromittiert, koennen Ihre Wallet-Vermoegen nicht wiederhergestellt werden.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage(
      "Bestaetigen und speichern",
    ),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Passwort setzen und verschluesseln",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Bitte Verschluesselungspasswort eingeben",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie Ihr Passwort erneut ein, um es zu bestaetigen",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Vollständige Knotendetails",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("Knoten-ID"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS Verbunden"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage("WS Getrennt"),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS Verbindet...",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("Ablaufdatum"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Entsperrungszeitraum:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Jederzeit entsperrbar",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage(
      "Keine Neuigkeiten verfügbar",
    ),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Zurück (Sicher)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Trotzdem fortfahren",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Diese Website wurde als potenziell schädlich eingestuft. Sie könnte versuchen, Ihre Krypto-Assets oder privaten Schlüssel zu stehlen.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Sicherheitswarnung",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "Verdächtige URL:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage(
      "Handel hinzufügen",
    ),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage(
      "Durchschnittliche Kosten",
    ),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Kaufpreis (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Kostenbasis"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("Menge"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "Nicht realisierte Gewinne und Verluste",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("24h Wechsel"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Alle Bestände",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Vermögensaufteilung",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage("Top-Gewinner"),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage("Top Verlierer"),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage(
      "24-Stunden-Umzug",
    ),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "Keine Vermögenswerte gefunden",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Andere"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("Gesamt"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("Portfolio"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("Gesamtwert"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage(
      "Ergebnis hinzufügen",
    ),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Kaufen"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "Abbrechen & erstatten",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Nur schließen"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Geschlossen, Auflösung ausstehend",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Auflösung bestätigen",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Vorhersage starten",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Wird erstellt…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Frist"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "Betrag muss größer als 0 sein",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Unzureichendes Guthaben",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Unzureichende Anteile",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Ungültiges Ergebnis",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "Der Markt wurde bereits abgerechnet. Die Aktion ist nicht erlaubt.",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Markt geschlossen, kein Handel",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Markt nicht gefunden",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Markt nicht aufgelöst, keine Einlösung",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Nur der Ersteller dieses Marktes kann dies tun",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "Mindestens zwei gültige Ergebnisse",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Bitte eine Frage eingeben",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Slippage überschritten, bitte erneut versuchen",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("Nein"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Ergebnisse"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Gewinnergebnis zum Abrechnen wählen (Auszahlung nach Ergebnis)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage(
      "Wird verarbeitet…",
    ),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Veröffentlichen"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Vorhersagefrage, z. B. Wer gewinnt diese Runde?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Aufgelöst"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Unbegrenzt (manuell schließen)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage(
      "Heruntergeladen",
    ),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage(
      "Einladungscode",
    ),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Eingeladen"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage("Mining-Knoten"),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("Belohnung (N)"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Zum Fortfahren mit Touch ID oder Face ID entsperren.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Bei Rückkehr zur App biometrisch entsperren",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Im Hintergrund sperren",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Wallet gesperrt",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Entsperren",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Browser- und DApp-Sicherheit",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Websitezugriff prüfen und entziehen",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "Verbundene DApps",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Aktiviere zuerst Touch ID oder Face ID, um diese Optionen zu nutzen.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Schutzstatus",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Bekannte Phishing-Seiten im Browser und in DApps blockieren",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Phishing-Schutz",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage("Aus"),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Ein"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Klassisches Mining (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Bergbau (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Mobile Prüfung (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Mining-Interface",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Teilen"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Empfehlung"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "Freunde werben und N-Token erhalten!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage(
      "Sie erhalten bis zu ",
    ),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N, wenn Ihre Empfehlung die Verifizierung startet!",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("Werben ueber"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Link"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("Code"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage(
      "Fehler beim Abrufen des Coin-Preises.",
    ),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Mit dem Fortfahren stimmen Sie den folgenden ",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage(
      "Allgemeinen Geschaeftsbedingungen zu.",
    ),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Abschliessen"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Ihr Swap wird in Kuerze verteilt. Bitte haben Sie Geduld.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Kosten fuer den Betrieb eines Knotens: Gruppenverifizierung 1-49 N Basis-Knoten: 50 N Premium-Knoten: 100 N Pro-Knoten: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Abgelaufen"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("Unbezahlt"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage(
      "Zahlung wird bestaetigt",
    ),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("Zur Verteilung"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage(
      "Swap-Zusammenfassung",
    ),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Neues Guthaben"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Sie zahlen"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Datum"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Swaps koennen auf den entsprechenden Blockchain-Explorern (Etherscan, BscScan, TRONSCAN und unserem eigenen) eingesehen werden.",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("Zu N tauschen"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Tauschen"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("Sie erhalten"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("Swap-Vorschau"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Erneut versuchen"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage("Akzentfarbe"),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Auf Standard zurücksetzen",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Darstellung"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Stil"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefiniert",
    ),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Jeder kann Token erstellen, einschliesslich gefaelschter Versionen bestehender Token. Recherchieren Sie immer einen Token, bevor Sie ihn importieren.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Token"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("Token suchen"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage("Blockchain-Name"),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage(
      "Blockchain-Symbol",
    ),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("Chain-ID"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("Dezimalstellen"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefinierte Blockchain hinzufuegen",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0-18 uint"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage(
      "Token hinzufuegen",
    ),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage("Formatfehler!"),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage(
      "Token importieren",
    ),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Alle Netzwerke"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefinierter Token",
    ),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage("Token-Adresse"),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("Token-Symbol"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage(
      "Token-Dezimalstellen",
    ),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("Importieren"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "Diese Chain-ID wird bereits von einem anderen Netzwerk verwendet.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Achtung"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Hohes Risiko"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("Sicher"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "Nicht bestätigt",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Noch keine Bestätigung von der Blockchain, das Ergebnis ist unbekannt. Die Transaktion wird weiterhin geprüft und kann noch abgeschlossen werden. Prüfen Sie sie in einem Block-Explorer, bevor Sie erneut senden.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 ist auf dieser Chain nicht verfügbar",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Kontosicherheit",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Aktivierungszeit",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Ein bösartiges Netzwerk kann falsche Guthaben anzeigen und deine Aktivitäten aufzeichnen. Füge nur vertrauenswürdige Netzwerke hinzu.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Adresse oder ENS-Name",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Für diese Verträge liegen keine Freigaben vor.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "Die Freigaben in diesem Netzwerk konnten nicht geprüft werden.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage(
      "Widerrufen",
    ),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Prüft die Freigaben deiner Token für gängige Verträge von DEXs, Aggregatoren und NFT-Marktplätzen.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Token-Freigaben",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Unbegrenzt",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Freigabe fehlgeschlagen",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Diese Einstellungen betreffen nur die Anzeige in dieser Wallet. Ausblenden widerruft keine Freigaben und ändert keine Guthaben. Quarantäne verhindert zusätzlich das Öffnen dieses Assets aus der Wallet-Liste. DApp-Interaktionen werden nicht blockiert.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Asset-Anzeigeeinstellungen",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Nur lokale Einstellungen. On-Chain-Guthaben und Freigaben bleiben unverändert.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Ausgeblendete und markierte Assets",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage(
      "Aus Liste ausblenden",
    ),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "Zur Prüfung markieren",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "Von Ihnen zur Prüfung markiert. Lange drücken zum Prüfen oder Wiederherstellen.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "In Quarantäne verschieben",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage(
      "Wiederherstellen",
    ),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Normale Anzeige wiederherstellen",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "Asset-Anzeige konnte nicht wiederhergestellt werden.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "Anzeigeeinstellung für das Asset konnte nicht gespeichert werden.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage(
      "Ausgeblendet",
    ),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "In Quarantäne",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "Für diese Wallet ist keine Wiederherstellungsphrase gespeichert.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "Vorgänge konnten nicht erstellt werden",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "NFT-Sammelübertragung",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Leihen"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("Kredit-APR"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Ausleihe übermittelt",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Calldata erforderlich",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Ungültige Chain-Konfiguration",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Konfiguration der übergeordneten Chain fehlt",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "Zwischengespeicherte Websitedaten des Browsers löschen? Websites fordern Sie möglicherweise zur erneuten Anmeldung auf.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Letzte Suchanfragen löschen?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "Alle Tabs schließen?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage(
      "Vorlage kopieren",
    ),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Pflichtfeld — EVM-Adresse (0x + 40 Hex-Zeichen)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Pflichtfeld — Dezimalzahl (z. B. 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Spalten"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Beispiel"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "Optional — Bezeichnung oder Notiz",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Leerzeilen werden ignoriert",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "Zeilen, die mit # beginnen, sind Kommentare und werden ignoriert",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Doppelte Adressen werden markiert",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "Kopfzeile (address,amount,memo) ist optional — wird automatisch erkannt",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Regeln"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Daten"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "Dieses Lesezeichen löschen?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "Diesen Trade-Eintrag löschen?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "Diesen Validator-Schlüssel von diesem Gerät löschen? Stelle sicher, dass du ein Backup hast.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Bitte einen Betrag eingeben",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Falcon-Wallet-Vorgang autorisieren",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Backup-Passwort (mind. 12 Zeichen)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Wiederherzustellendes verschlüsseltes Backup",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Verschlüsseltes Backup geprüft",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Offline-Signatur bestätigen"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Falcon-Transaktion bestätigen",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Ergebnis kopieren",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Falcon-Konto erstellen",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Verschlüsseltes Backup exportieren",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Native Falcon-Bibliothek nicht verfügbar",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Dieses Netzwerk unterstützt noch keine Falcon-512-Transaktionen. Offline-Signieren ist verfügbar.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Verwenden Sie nur ein Netzwerk, das Falcon-512-Transaktionen ausdrücklich unterstützt. Prüfen Sie RPC und Backup, bevor Sie Guthaben einzahlen. Falcon-Schlüssel benötigen ein separates verschlüsseltes Backup; Ihre EVM-Wiederherstellungsphrase kann sie nicht wiederherstellen. Ist eine Übermittlung unklar, prüfen Sie ihren Status vor einer weiteren Zahlung.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "Vorgang fehlgeschlagen. Prüfen Sie Eingaben, Backup-Passwort und Geräteauthentifizierung. Falls bereits gesendet wurde, prüfen Sie vor einem erneuten Versuch die vorherige Übermittlung.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "Wallet-Inhaber hat sich geändert",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Vorherige Übermittlung prüfen",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Prüfen Sie den Status der vorherigen Übermittlung vor einer weiteren Zahlung.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Falcon-Konto wiederherstellen",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "Prüfen und senden",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "Prüfen und offline signieren",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "Signieren und senden",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Gespeichertes Backup prüfen",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Bitte aktiviere Bluetooth in den Geräteeinstellungen, um dich mit deiner Hardware-Wallet zu verbinden.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth deaktiviert",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Bitte erlaube den Bluetooth-Zugriff, um nach Hardware-Wallets zu suchen.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth-Berechtigung erforderlich",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Ledger-Gerät",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "Keine Geräte gefunden",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage(
      "Erneut suchen",
    ),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Suche abgeschlossen",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Suche nach Geräten...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage("Suche beenden"),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "Kauf konnte nicht gestartet werden",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "Anmeldung mit Ihrer N42-Identität genehmigen?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Genehmigt. Kehren Sie zum anderen Gerät zurück.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Verknüpfen"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "Diese Wallet mit Ihrer N42-Identität verknüpfen?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Wallet verknüpfen",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Wallet verknüpfen",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Wallet verknüpft. Kehren Sie zum anderen Gerät zurück.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "Diese Anfrage konnte nicht geladen werden.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Anmeldeanfrage",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("Anfrage"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage("Serveradresse"),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "Signieren fehlgeschlagen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "Der Anfragetyp stimmt nicht mit dem gescannten Code überein.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Entsperren Sie Ihre Wallet und öffnen Sie diese Anfrage erneut.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Diese Anfrage verweist auf einen nicht vertrauenswürdigen Server und wurde blockiert.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "Aktive Wallet wurde gewechselt. Öffnen Sie diese Anfrage erneut.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Ungültiger Betrag",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Ungültige Coin-Konfiguration",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Ungültiger Transaktions-Hash",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Ungültige Transaktionsquittung",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Verleihen"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Limitorder"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Beauty & Filter",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Auf Original zurücksetzen",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Aufhellen"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Tippe auf „Aktualisieren“, um Live-Räume zu laden",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Live-Räume entdecken",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Nicht genug Coins. Bitte zuerst aufladen.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage("Verbinden…"),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage(
      "Keine Live-Räume",
    ),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Live beenden"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "Diesen Livestream beenden? Die Zuschauer werden getrennt.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Betreten"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Bildfilter"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Kühl"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage(
      "Schwarzweiß",
    ),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage(
      "Natürlich",
    ),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage(
      "Ohne Filter",
    ),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Lebendig"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage(
      "Warme Töne",
    ),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Geschenk"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Prost"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Krone"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("Diamant"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Rakete"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Rote Rose"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Gedrückt halten für Original",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("Gefällt mir"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Livestreams"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Stummschalten"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Video pausieren",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Für den Livestream ist Zugriff auf Kamera und Mikrofon erforderlich",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Video fortsetzen",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "Raum-ID kopiert",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Rosig"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Sag etwas…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage(
      "Geschenk senden",
    ),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Glätten"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage("Live gehen"),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage(
      "Wird gestartet…",
    ),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Kamera wechseln",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Aufladen"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage(
      "Taschenlampe ausschalten",
    ),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage(
      "Taschenlampe einschalten",
    ),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Wechsle zu einer Rückkamera mit Taschenlampe",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage(
      "Stummschaltung aufheben",
    ),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "Video nicht verfügbar. Andere Live-Funktionen funktionieren weiterhin.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "Warte auf Video…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Long-Position"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Marktorder"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Methode"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage(
      "Mindestguthaben",
    ),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "NFT-Übertragung wird nicht unterstützt",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "Keine Märkte verfügbar",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "Keine Trenddaten",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "Kein Wallet-Konto für diese Chain gefunden",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Telefon"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Datei auswählen"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage(
      "Ergebnis ausstehend",
    ),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "Erstattung anfordern",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Geschlossen"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Gewinne einlösen",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("Auflösen"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Abruf der Quittung fehlgeschlagen",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "Es wird in dieser Wallet nicht mehr angezeigt. Ihre On-Chain-Assets bleiben unberührt.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Diese letzte Suche entfernen?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "Der Genesis-Block des RPC kann nicht verifiziert werden. Das Netzwerk wurde nicht hinzugefügt.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "RPC-URL nicht konfiguriert",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage("Coin suchen"),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Suche fehlgeschlagen",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Verkaufen"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Senden fehlgeschlagen. Bitte versuche es erneut.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Short-Position"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "Signaturkonfiguration der Wallet wurde geändert",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "Signaturschlüssel stimmt nicht mit der Absenderadresse überein",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Diese Adresse ähnelt einem kürzlich verwendeten Empfänger, ist aber eine andere.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Quelle: lokaler Sendeverlauf, soeben geprüft. Dies ist ein Ähnlichkeitshinweis, kein Beweis für Betrug.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Vollständige Empfängeradresse prüfen",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Einzahlen"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("Einzahlungs-APY"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Einzahlung übermittelt",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Ausgewählter Token"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Erfolgreich hinzugefügt",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Bereits vorhanden",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Ungültige Token-Vertragsadresse",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "Token-Vertragsadresse erforderlich",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Deaktivieren"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "Die gespeicherte Einrichtung wird entfernt. Zum erneuten Aktivieren müssen Sie sie neu einrichten.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "Diese Verifizierung deaktivieren?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "Transaktion nicht gefunden",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Unbekannt"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Konto-E-Mail ändern",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Betriebszeit"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "Die Token-Angaben der Website weichen vom Vertrag ab. Die angezeigten Werte stammen aus dem Vertrag.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("WS-Status"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Aave V3 Kreditvergabe",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage(
      "E-Mail des Kontos",
    ),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Die Hinzufügung dieses Assets erfordert eine Netzwerkgebühr. Tippen Sie auf Hinzufügen, um fortzufahren.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Fragen Sie nach Gleichgewicht, Portfolio, Gas",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Zurück zum Code"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage(
      "Zurück zur E-Mail",
    ),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Sicherung erstellen und speichern",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "Keine Wallets in der Sicherungsdatei gefunden",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Ihre Sicherung ist mit AES-256 + PBKDF2 verschlüsselt. Nur das korrekte Passwort kann sie wiederherstellen.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Bitte geben Sie das Sicherungspasswort ein",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Cloud-Backup exportieren",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "Konnte die Sicherung nicht erstellen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("Sicherungsdatei"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "Kann auf die ausgewählte Datei nicht zugreifen",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Cloud-Sicherung importieren",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "Konnte die Sicherung nicht wiederherstellen. Überprüfen Sie das Passwort und die Sicherungsdatei, dann versuchen Sie es erneut.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Wallets importieren",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "Keine gültige N42Wallet-Sicherungsdatei",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "Keine Datei ausgewählt",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "Keine gültigen Wallets für die Sicherung ausgewählt",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Sicherungspasswort",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Legen Sie ein sicheres Sicherungspasswort fest (mindestens 8 Zeichen)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "Passwort muss mindestens 8 Zeichen lang sein",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Geben Sie das Sicherungspasswort erneut ein",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "Stellen Sie Ihre Wallets aus einer verschlüsselten Sicherung auf iCloud Drive oder Google Drive wieder her.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "Es konnten keine Wallets aus dieser Sicherung wiederhergestellt werden",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Geben Sie das Passwort ein, das beim Erstellen der Sicherung verwendet wurde",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Bitte wählen Sie zunächst eine Sicherungsdatei aus",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Bitte wählen Sie mindestens eine Wallet zum Sichern aus",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Wallets zum Sichern auswählen",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "N42Wallet-Sicherung",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Diese Sicherung enthält Ihre privaten Schlüssel / Mnemonics, Wallet-Passwörter und Wallet-Einstellungen. Bewahren Sie die Sicherungsdatei und das Passwort sicher auf. Teilen Sie sie niemals mit jemandem.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "N über das N42-Protokoll kaufen",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage("Calldata (Hex)"),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "Kameraberechtigung ist erforderlich, um einen Code zu scannen.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage(
      "Auftrag stornieren",
    ),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage("E-Mail ändern"),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Überprüfe Genehmigung…",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage(
      "Zwischenablage ist leer",
    ),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Laden der Coins fehlgeschlagen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Passwort bestätigen",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Änderung bestätigen",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Vertragsinformationen",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage(
      "Wallet erstellen",
    ),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "Keine Datenzeilen gefunden (nur Header erkannt).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "Keine Daten gefunden, nachdem Kommentare entfernt wurden.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage(
      "Benutzerdefinierter Tag...",
    ),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage("Zieltag"),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Token über Uniswap / 1inch / Jupiter tauschen",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode akzeptiert",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode angefordert",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "Konnte ENS-Verlängerungspreise nicht laden. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "ENS-Verlängerung fehlgeschlagen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage("Einstiegspreis"),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Gültig für:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("Angst & Gier"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "Kann den Datei-Dialog nicht öffnen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "Kann die ausgewählte Datei nicht lesen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Verfügbar"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Vorhersage für Gas des nächsten Blocks",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Gültige E-Mail-Adresse eingeben",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Probleme:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Keystone erfolgreich verbunden",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage("Limitaufträge"),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Limitpreis"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Liquidationspreis",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage(
      "Auslastung",
    ),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Notiz"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("Mempool"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Nachricht"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Mnemonic-Wallet",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Melden Sie sich mit Ihrem sozialen Konto an, um eine sichere MPC-Wallet zu erstellen. Ihr privater Schlüssel wird in verschlüsselte Teile aufgeteilt – kein Seed-Phrasen-Code, den man verlieren könnte.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "Keine Seed-Phrase erforderlich",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "Bereitgestellt durch MPC-TSS. Ihr Schlüssel wird in 3 verschlüsselte Teile aufgeteilt, die sich auf Ihrem Gerät, unseren Servern und einer Wiederherstellungs-Back-up befinden.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage(
      "Neue E-Mail-Adresse",
    ),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "Keine E-Mail auf diesem Gerät gespeichert",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage("Noch keine Coins"),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("Keine DApps"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Keine Limitaufträge",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage(
      "Keine offenen Aufträge",
    ),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Keine offenen Positionen",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage("Noch keine Wallet"),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("Optional"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "Stornierung fehlgeschlagen",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage(
      "Auftrag storniert",
    ),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Auftrag konnte nicht erstellt werden",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Limitauftrag erstellt",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("Ausgeführt"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Limitauftrag erteilen",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("Ausgelöst"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "Limitaufträge konnten nicht geladen werden",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Passwörter stimmen nicht überein",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Verbindungslink einfügen",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "Ausstehend (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Beliebte Token",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Größe"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Private-Key-Wallet",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Nur-Lesen"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("Raum-ID"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "Speichern fehlgeschlagen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Code senden"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "Anfrage wird gesendet…",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage(
      "Tauschmodus wählen",
    ),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Tags"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Vorlage kopiert",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Tokenvertrag (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Suche nach Tokeninformationen…",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Token nicht in der Liste gefunden — füllen Sie Symbol und Dezimalstellen manuell aus",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "Konnte den Handel nicht löschen. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "Konnte den Handel nicht speichern. Bitte versuchen Sie es erneut.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage(
      "Unbekannter Status",
    ),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Aktualisieren"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage(
      "E-Mail aktualisieren",
    ),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Validierungsprobleme",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Bestätigungscode",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("Code bestätigen"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Marktdaten anzeigen",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("24h-Volumen"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("Wallet-KI"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Erstellen oder importieren Sie eine Wallet, um loszulegen",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Laden der Wallet fehlgeschlagen",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Lade Wallet...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Später"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "Guthaben konnte nicht aktualisiert werden",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Gesamtwert",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Preis"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "HD-Wallet · Mnemonik",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Single-Chain · Importiert",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage(
      "Token anheften",
    ),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Gespeicherte Preise",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Gerade aktualisiert",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Teilweise Preise",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Preise nicht verfügbar",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Empfängeradresse",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Absenderadresse",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage(
      "Aufsteigend",
    ),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage(
      "Absteigend",
    ),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Unsortiert"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage("Token lösen"),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Verbindung verloren. Bitte erneut verbinden.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "DApp hat die Verbindung getrennt",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage("Alle trennen"),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Von allen DApps trennen?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "Von dieser DApp trennen?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Keine aktiven Verbindungen",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Scannen Sie einen QR-Code, um sich mit einer DApp zu verbinden",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "Verbindungsanfrage abgelaufen",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "Sitzung ist abgelaufen",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("Verbundene DApps"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Bei Sendungen an eine Börse meist erforderlich",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(Optional)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Verknuepfen",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage(
      "Wichtiger Hinweis",
    ),
    "login_email": MessageLookupByLibrary.simpleMessage("E-Mail"),
    "login_password": MessageLookupByLibrary.simpleMessage("Passwort"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage(
      "Blöcke werden geprüft",
    ),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Alle"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage(
      "Handlungsbedarf",
    ),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Automatisch (empfohlen)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage("Ø Prüfzeit"),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "Im Hintergrund pausiert",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage("Block-Hash"),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Zertifizierte Blöcke",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Zertifiziert",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage(
      "Knoten auswählen",
    ),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage(
      "Verbindung wird hergestellt",
    ),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Verbindung unterbrochen",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Block-Hash kopiert",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Block-Hash kopieren",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage("Sitzungsdauer"),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Starten Sie das Mining, um Ihre geprüften Blöcke und Zertifikate zu sehen.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Ihr erster Block beginnt hier",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Zuletzt gemeldetes Problem",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage(
      "Prüfung fehlgeschlagen",
    ),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Keine Blöcke entsprechen diesem Filter.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "Unter iOS pausiert die Prüfung im Hintergrund und wird bei Ihrer Rückkehr fortgesetzt. Nur die aktive Zeit wird gezählt.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage("Prüfzeit"),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Weitere Blöcke anzeigen",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("Prüfknoten"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Verbinden Sie sich mit einem Knoten, um Blöcke zu prüfen.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage("Mining pausieren"),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Pausieren Sie das Mining, um den Knoten zu ändern.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage("Mining pausiert"),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "Zertifikat ausstehend",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("Bereit zum Mining"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage(
      "Wurzel der Transaktionsbelege",
    ),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage(
      "Letzte Blöcke",
    ),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Zuletzt beobachtete Aktivitäten dieser Sitzung",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Gerät wird aktiviert",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "Die Mining-Verbindung wird automatisch wiederhergestellt.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage(
      "Verbindung wird erneut hergestellt",
    ),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage(
      "Mining-Belohnungen",
    ),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "Es liegen keine bestätigten Belohnungsdaten vor.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Dieser Knoten meldet Blockprüfungen und Zertifikate, aber keine Belohnungsbeträge. Die Anzahl geprüfter Blöcke ist kein Ertragsguthaben.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Nicht gemeldet",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Knoten speichern"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "Der Knoten konnte nicht gespeichert werden. Versuchen Sie es erneut.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage(
      "Mining-Einstellungen",
    ),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("Mining einrichten"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Zertifikatsunterzeichner",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Mining starten"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Wählen Sie einen anderen Knoten und versuchen Sie es erneut.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Erfolgreiche Prüfungen",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Erfassungszeit"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Mining"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "Transaktionen",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage(
      "Nicht zertifiziert",
    ),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage("Geprüfte Blöcke"),
    "next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Profil bearbeiten",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Fotografieren"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Bitte Adresse eingeben",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Dieses Gerät schränkt Apps im Hintergrund ein. Dadurch können Chatnachrichten und Überweisungsbenachrichtigungen ausbleiben, wenn die App im Hintergrund oder geschlossen ist.\n\nTippen Sie auf „Zu den Einstellungen“, erlauben Sie Hintergrundaktivität und aktivieren Sie anschließend den Autostart für diese App.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Hintergrundzustellung möglicherweise eingeschränkt",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "Nicht mehr erinnern",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage("Später"),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Zu den Einstellungen",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Push-Benachrichtigungen sind deaktiviert. Sie könnten Chat-Nachrichten und Überweisungsbenachrichtigungen verpassen.\n\nBitte aktivieren Sie Benachrichtigungen für diese App in den Systemeinstellungen.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Benachrichtigungen deaktiviert",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage(
      "Passwort wiederholen",
    ),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Waehlen Sie ein Passwort (8-18 Zeichen)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Passwort bestaetigen",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("Ueber die App"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Sicherheit"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("Transaktion"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Sprache"),
    "search": MessageLookupByLibrary.simpleMessage("Suchen"),
    "verification": MessageLookupByLibrary.simpleMessage("Verifizierung"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Wenn ich meine Seed-Phrase verliere, sind meine Mittel fuer immer verloren.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Wenn ich meine Seed-Phrase jemandem offenbare oder teile, koennen meine Mittel gestohlen werden.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "Es liegt in meiner Verantwortung, meine Seed-Phrase sicher aufzubewahren.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage("Seed-Phrase falsch."),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "Geben Sie die Seed-Phrase fuer das Wallet ein, das Sie importieren moechten.",
    ),
  };
}
