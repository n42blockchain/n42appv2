// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a it locale. All the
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
  String get localeName => 'it';

  static String m0(deviceName, os) =>
      "Il tuo account è stato appena connesso su ${deviceName} (${os}). Se non sei stato tu, ti consigliamo di cambiare la password.";

  static String m1(price) => "Prezzo attuale: \$${price}";

  static String m2(symbol) => "Avviso prezzo · ${symbol}";

  static String m3(s) => "Invia nuovamente in ${s}s";

  static String m4(message) => "Acquisto non riuscito: ${message}";

  static String m5(productId) => "Acquisto riuscito: ${productId}";

  static String m6(productId) => "Ripristinato: ${productId}";

  static String m7(value) => "Importo superiore a ${value}.";

  static String m8(value) =>
      "Il portafoglio esiste già, il nome del portafoglio è \"${value}\"";

  static String m9(value) => "Inserisci un importo superiore a ${value}.";

  static String m10(value) => "Indirizzo duplicato alla riga ${value}";

  static String m11(value) =>
      "Saldo insufficiente: l\'importo totale supererebbe ${value} disponibile";

  static String m12(value) => "Indirizzo non valido alla riga ${value}";

  static String m13(value) => "Importo non valido alla riga ${value}";

  static String m14(value) => "Massimo ${value} destinatari";

  static String m15(token) => "Approva ${token} per continuare";

  static String m16(impact) =>
      "Elevato impatto sui prezzi (${impact})! Procedi con cautela.";

  static String m17(secs) => "Il preventivo scade tra ${secs}s";

  static String m18(value) => "Guadagna fino al ${value}% APY";

  static String m19(value) => "Aggiornamento automatico ogni ${value} secondi";

  static String m20(address) => "Conto ${address} aggiunto";

  static String m21(address, network) =>
      "Si vuole tracciare questo conto hardware wallet?\n\nIndirizzo: ${address}\nRete: ${network}";

  static String m22(app) => "Applicazione corrente: ${app}";

  static String m23(days) => "${days} giorni fa";

  static String m24(value) => "Importazione account fallita: ${value}";

  static String m25(date) => "Ultimo connesso: ${date}";

  static String m26(app) =>
      "Assicurarsi che l\'app ${app} sia aperta sul Ledger";

  static String m27(name) =>
      "Sei sicuro di voler rimuovere \"${name}\" dai dispositivi salvati?";

  static String m28(value) => "Guadagna ${value} punti";

  static String m29(amount, symbol, network) =>
      "Richiedi ${amount} ${symbol} sulla rete ${network}";

  static String m30(value) =>
      "Rimuovere la rete personalizzata ${value}? I saldi su questa rete non verranno più mostrati. I tuoi asset sulla catena non sono interessati.";

  static String m31(max) =>
      "La nota è troppo lunga. Il limite è di ${max} byte (un carattere cinese occupa 3 byte).";

  static String m32(value) => "Stima gas: unità ~${value}";

  static String m33(reason) => "Motivo: ${reason}";

  static String m34(value) => "${value}d sciogliere";

  static String m35(value) => "${value} giorni rimanenti";

  static String m36(value) =>
      "L\'unstaking richiede ${value} giorni. I tuoi token saranno bloccati durante questo periodo.";

  static String m37(value) => "Non hai abbastanza \"${value}\"";

  static String m38(value) => "Impossibile recuperare l\'account \"${value}\"";

  static String m39(value) => "Minimo ${value} XRP per il primo trasferimento";

  static String m40(count) => "Aggiungi (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: '1 nuovo token rilevato', other: '${count} rilevati nuovi token')} — tocca per rivedere";

  static String m42(symbol, amount) =>
      "Per inviare ${symbol}, in questo portafoglio servono almeno ${amount} TON per le commissioni di rete. I TON inutilizzati saranno restituiti.";

  static String m43(value) => "Nessuna catena ${value} aggiunta.";

  static String m44(value) =>
      "${value} ha transazioni non completate, riprova più tardi.";

  static String m45(value) => "Nessun indirizzo trovato per ${value}.";

  static String m46(value) => "Saldo insufficiente di ${value}.";

  static String m47(value, value1) =>
      "Ogni account XRP deve riservare ${value} XRP (${value1} drops) come baseline, che non può essere speso.";

  static String m48(value, value1) =>
      "Per ogni oggetto posseduto dall\'account, ${value} XRP (${value1} drops) viene aggiunto alla riserva.";

  static String m49(value, value1) =>
      "Questo account possiede ${value} oggetti, il che significa che ${value1} XRP aggiuntivi sono riservati.";

  static String m50(message) => "Accesso alla stanza non riuscito\n${message}";

  static String m51(value) => "Schema errato, ${value} tentativi rimanenti";

  static String m52(value) => "Schema errato, ${value} tentativo rimanente";

  static String m53(value) =>
      "Hai configurato con successo un ${value} e inizierai la verifica con N42Wallet!";

  static String m54(value) =>
      "Unisciti al mio gruppo ${value} su @N42Wallet per essere uno dei primi miner di una blockchain Layer 1, e ottieni criptovalute sul tuo telefono!";

  static String m55(value, value1) =>
      "Sei sicuro di voler bloccare ${value} N fino a ${value1} per eseguire un nodo?";

  static String m56(value) => "Importazione fallita:${value}";

  static String m57(value) =>
      "È necessario un saldo di staking di almeno ${value} per ricevere ricompense.";

  static String m58(value, value1) =>
      "${value} N ogni ${value1} blocchi estratti";

  static String m59(value) => "Deve essere di ${value} caratteri";

  static String m60(symbol) => "Importo (${symbol})";

  static String m61(amount, symbol) => "Saldo: ${amount} ${symbol}";

  static String m62(label) =>
      "Dichiarare “${label}” vincitore e liquidare? Irreversibile.";

  static String m63(n) => "${n} min";

  static String m64(n) => "Esito ${n}";

  static String m65(label, pct) => "${label} vince (${pct}%)";

  static String m66(shares, avg, after) =>
      "Stima ${shares} quote · media ${avg}% · dopo ${after}%";

  static String m67(reason) => "Riscatto non riuscito: ${reason}";

  static String m68(label) => "Esito: ${label}";

  static String m69(n) => "Vendi ${n}";

  static String m70(value) => "Saldo insufficiente di ${value}.";

  static String m71(value) => "${value} in arrivo...";

  static String m72(value) =>
      "${value} scambiati nell\'app saranno distribuiti a breve nel tuo portafoglio e non possono essere venduti tramite questo processo. Possono essere utilizzati per gestire un nodo.";

  static String m73(value) => "Massimo ${value} caratteri";

  static String m74(value) => "La catena ${value} è già supportata dall\'APP!";

  static String m75(value) =>
      "La catena ${value} è già supportata dall\'APP, vuoi aggiungerla?";

  static String m76(value) =>
      "Test del collegamento dell\'indirizzo ${value} fallito!";

  static String m77(value) =>
      "L\'RPC riporta l\'ID della catena ${value}, che non corrisponde al valore inserito.";

  static String m78(address, asset) =>
      "L\'indirizzo del destinatario ${address} non ha attivato l\'asset ${asset} (opt-in) e non può riceverlo.";

  static String m79(spender, token) =>
      "Revocare a ${spender} il permesso di spendere i tuoi ${token}? Verrà inviata una transazione con una commissione gas.";

  static String m80(action) => "Approva ${action}";

  static String m81(name) => "${name} · Visualizzazione asset";

  static String m82(index) =>
      "Operazione #${index}: indirizzo o importo non valido";

  static String m83(amount, count) =>
      "Ci sono ${amount} BTC su altri ${count} indirizzi di questo portafoglio, ad esempio indirizzi di resto creati da un’altra app. Questa app gestisce solo il primo indirizzo.";

  static String m84(action) => "Conferma ${action}";

  static String m85(key) => "Chiave pubblica: ${key}";

  static String m86(count) => "${count} dispositivi trovati";

  static String m87(name) => "Filtro ${name}";

  static String m88(name, gift) => "${name} ha inviato ${gift}";

  static String m89(reason) => "Caricamento non riuscito: ${reason}";

  static String m90(name) => "${name} è entrato";

  static String m91(count) => "${count} spettatori";

  static String m92(value) => "Catena principale mancante per ${value}";

  static String m93(time) => "Chiude tra ${time}";

  static String m94(shares) => "Detenute: ${shares}";

  static String m95(amount, symbol) => "Volume: ${amount} ${symbol}";

  static String m96(name) => "Rimuovere ${name}?";

  static String m97(host) =>
      "Nome host RPC internazionalizzato: ${host}\\nQuesto nome potrebbe somigliare a un altro servizio. Verifica il nome host ASCII in modo indipendente.";

  static String m98(amount, symbol, protocol) =>
      "Mettere in staking ${amount} ${symbol} con ${protocol}? Verrà inviata una transazione on-chain dal tuo wallet.";

  static String m99(name, decimals) => "${name} · ${decimals} decimali";

  static String m100(asset, contract, address) =>
      "L\'asset ${asset} (${contract}) non è stato aggiunto al conto ${address}.";

  static String m101(imported, skipped) =>
      "Portafogli importati: ${imported}. Saltati: ${skipped}.";

  static String m102(value) => "Saldio: ${value}";

  static String m103(value) => "Commissione base: ${value} Gwei";

  static String m104(value) =>
      "Appunti cancellati automaticamente in ${value}s";

  static String m105(value) => "Riga ${value}: campi mancanti";

  static String m106(value) => "${value} giorni";

  static String m107(value) => "Connesso a ${value}";

  static String m108(value) => "Gas: ${value}";

  static String m109(value) => "${value} ore";

  static String m110(value) => "Destinatari validi (${value})";

  static String m111(quote, base) => "Prezzo limite (${quote} per ${base})";

  static String m112(value) => "Limite ${value}";

  static String m113(value) => "Mercati (${value})";

  static String m114(value) => "Saldio minimo: ${value}";

  static String m115(value) => "Ordini (${value})";

  static String m116(value) => "Posizioni (${value})";

  static String m117(value) => "Destinatari: ${value}";

  static String m118(value) => "Token trovato: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "Transazione: ${value}";

  static String m121(valid, issues) => "Validi: ${valid}. Problemi: ${issues}.";

  static String m122(value) => "… e ${value} altri problemi";

  static String m123(volume, interest) =>
      "Vol.: ${volume} · Interesse aperto: ${interest}";

  static String m124(value) => "Portafoglio ${value}";

  static String m125(value) => "Aggiornato ${value} h fa";

  static String m126(value) => "Aggiornato ${value} min fa";

  static String m127(number) => "Blocco n. ${number}";

  static String m128(index) => "Dispositivo ${index}";

  static String m129(value) => "${value} ms";

  static String m130(count) => "${count} transazioni";

  static String m131(value) => "0~${value} caratteri";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Modifica"),
    "Verification": MessageLookupByLibrary.simpleMessage("Verifica"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Informazioni indirizzo",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copiato con successo"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Copia indirizzo"),
    "descO": MessageLookupByLibrary.simpleMessage("Descrizione (Opzionale)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Cambia password",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Capito"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Nuovo accesso dispositivo",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Verifica con un altro host RPC.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "Trasmetti il trasferimento firmato",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Nuova sfida (5 min)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Verifica il supporto della rete",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce usato. Record eliminato. Verifica prima di pagare di nuovo.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Prova o firma non valida o scaduta",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Solo N42 con Falcon attivo. Su altre reti rischi di perdere fondi. Niente personal_sign, EIP-712 o permit.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage(
      "Prova di controllo dell’indirizzo",
    ),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Reinvia la stessa transazione firmata",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Firma la sfida",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage("Firma verificata"),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Verifica la prova",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "Verifica il trasferimento firmato",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Archivio"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Aggiungi percorso di derivazione",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Cancella"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage(
      "Cancella ricerca",
    ),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Cancella testo"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Chiudi"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage("Esporta chiave"),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Torcia"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("Avanti"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Raggruppa per collezione",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage(
      "Nascondi password",
    ),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Nuova scheda"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Precedente"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage(
      "Inverti token",
    ),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "Scorri in basso",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "Scorri in alto",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Mostra password",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Interrompi"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage(
      "Inverti direzione",
    ),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Schede"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Saldio salvato · il caricamento è fallito",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Saldio noto",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Solo saldi della rete principale. Le richieste di rete mancanti o non riuscite non vengono conteggiate come saldi pari a zero.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Saldi per rete",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "Nessun account principale attivo per questa rete",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Saldio non caricato",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage(
      "Apri rete",
    ),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Questo asset non è più disponibile nel portafoglio selezionato. Torna al portafoglio per scegliere un asset.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Va sopra ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Scende sotto ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Avvisami quando il prezzo",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage(
      "Abilita questo avviso",
    ),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Inserisci un prezzo valido maggiore di 0",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Rimuovi"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Imposta avviso"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Prezzo indicativo (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage("Aggiorna avviso"),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "I token possono essere inviati solo all\'interno della stessa rete. L\'invio da altre reti può causare la perdita dei fondi.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage(
      "Scansiona per ricevere",
    ),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Apri il block explorer per visualizzare l\'attività sulla blockchain di questo account intelligente.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Versione, sito web e supporto",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare la cronologia delle transazioni.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Cronologia delle transazioni salvata su questo dispositivo per i tuoi wallet. Apri un asset per sincronizzarne le attività più recenti.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("Tutto"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Permesso di spesa per",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Contratto del token",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage(
      "Trasferimento in blocco",
    ),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Invia a più destinatari o importa un file CSV",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Autenticazione biométrica",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Impostazioni Face ID / impronta digitale",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Gestisci sessioni; la disconnessione non revoca i permessi di approvazione dei token.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage(
      "Valuta di visualizzazione",
    ),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "I valori del portafoglio sono attualmente mostrati in dollari statunitensi.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare le posizioni DeFi. Tocca per riprovare.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "Caricamento delle posizioni DeFi…",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "Posizioni DeFi",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Lingua di visualizzazione dell\'app",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Esporta un backup cifrato del portafoglio",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Tasso di finanziamento corrente",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage(
      "Tracciamento delle commissioni di rete",
    ),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Commissioni di rete e avvisi sui prezzi",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage(
      "Portafoglio hardware",
    ),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("Carica altro"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Rete principale"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Gestisci il tuo portafoglio e le preferenze",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Crea, importa e gestisci portafogli",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage(
      "Prezzo di riferimento",
    ),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Massimo leverage",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Gestisci reti e endpoint RPC",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage(
      "Interesse aperto",
    ),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Prezzo dell\'oracolo",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Autenticazione e protezione del portafoglio",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "L\'offerta di prezzo per lo scambio è cambiata o è scaduta. Verifica l\'offerta di scambio più recente prima di confermare.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("Valuta N42"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "Apri l\'App Store",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Indirizzi destinatari salvati",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("Mostra meno"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Rete di prova"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Aspetto e modalità di visualizzazione",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage("Volume 24h (USD)"),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Gestione del portafoglio",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Connessione automatica solo alle DApp verificate. Ogni firma richiede conferma.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Scegli cosa eliminare dal browser",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Cancella dati di navigazione",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Controlla e revoca gli accessi dei siti",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Connessioni e sicurezza",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "File nella cache",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Cookie e dati dei siti",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Cronologia delle ricerche",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Siti nel browser",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage("Inserisci l\'URL"),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage(
      "Inserisci una descrizione",
    ),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Navigatore"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Svuota cache del browser",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "Connetti automaticamente alla DApp",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Chiudi tutto"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Fatto"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Cronologia"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Cancella tutta la cronologia",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "Cancellare tutta la cronologia di navigazione?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage(
      "Cronologia cancellata",
    ),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("Oggi"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("Ieri"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("Scopri DApps"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("Popolari"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DES"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("Ponte"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Segnalibri"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Strumenti"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Nessun segnalibro aggiunto",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("Segnalibro"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Nome"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage("Inserisci il nome"),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Descrizione"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "Nessuna DApp connessa",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Privacy e dati",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Revocare l’accesso a tutti i siti connessi nel browser?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "Revocare l’accesso a questo sito? Dovrà chiedere di nuovo il permesso per vedere l’indirizzo del portafoglio.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Seleziona almeno un elemento da eliminare",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("Accetta"),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage(
      "Il messaggio è stato eliminato",
    ),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("Transazioni"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Connetti"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage("Reti disponibili"),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("Firma messaggio"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage(
      "Connessione in corso",
    ),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Accoppiamento in corso, attendere.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Disconnetti"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Rifiuta"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage("Bloccato"),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage(
      "Attenzione",
    ),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("Sicuro"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage(
      "Verificato",
    ),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Seleziona un portafoglio spendibile sulla rete principale per questa rete. Gli account in sola lettura non possono firmare scambi.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "I parametri della transazione non sono validi o l\'esecuzione ha fallito. Aggiorna l\'offerta di prezzo per lo scambio e riprova.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "Lo scambio è stato inviato, ma la cronologia non è stata aggiornata. Non inviarlo nuovamente.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Le commissioni di rete sono pagate da questo account intelligente.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Account di spesa",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Usa account intelligente",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("ID chat"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Condividi il tuo ID chat per farti trovare dagli amici.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage(
      "Invia nuovamente il codice",
    ),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage(
      "Suggerimenti per la scansione biometrica",
    ),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Scansiona l\'impronta digitale o il viso per l\'autenticazione.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("Suggerimenti"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Configura"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Scansiona il viso o l\'impronta digitale per continuare.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Indietro"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "Scansiona il codice QR con l\'app Google Authenticator",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "Oppure inserisci la chiave manualmente:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "Inserisci il codice di verifica a 6 cifre",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator richiesto per confermare ogni trasferimento.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Codice errato, riprova",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator non configurato",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Collegamento riuscito",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage(
      "Cancella date",
    ),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Esporta tutti i record locali corrispondenti (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "Impossibile esportare la cronologia delle transazioni. Riprova.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "I filtri e l\'esportazione CSV includono tutti i record corrispondenti salvati su questo dispositivo. Apri l\'asset per sincronizzare le attività più recenti sulla blockchain.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Profilo"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Notizie"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Verifica"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Invita un amico"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Mercati"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("Annullato"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Controlla la connessione di rete e riprova",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "Nessun prodotto disponibile",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage(
      "Ripristina acquisti",
    ),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage(
      "Ripristino acquisti in corso…",
    ),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Riprova"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "Store non disponibile",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Acquista"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("Rimozione fallita!"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Limite gas"),
    "g_key_105": MessageLookupByLibrary.simpleMessage(
      "Non ci sono altri elementi",
    ),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Caricamento "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Rubrica"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Importa portafoglio"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Gestisci"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Nuovo indirizzo"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Elimina"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Salva"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Copia"),
    "g_key_12": MessageLookupByLibrary.simpleMessage(
      "Crea/Importa portafoglio",
    ),
    "g_key_126": MessageLookupByLibrary.simpleMessage("Tema"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("Sistema"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Chiaro"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Scuro"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Elenco portafogli"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Nessun dato"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Importo non valido"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Portafoglio principale"),
    "g_key_140": MessageLookupByLibrary.simpleMessage("Transazione completata"),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Password errata"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Rete di prova"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Rete principale"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Lingua di sistema"),
    "g_key_15": MessageLookupByLibrary.simpleMessage(
      "Imposta come portafoglio principale",
    ),
    "g_key_155": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del portafoglio",
    ),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Scansiona per copiare l\'indirizzo",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Aggiungi"),
    "g_key_16": MessageLookupByLibrary.simpleMessage(
      "Seleziona portafoglio di verifica",
    ),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Simbolo"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Incolla"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Scegli blockchain"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("Transazione fallita"),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Questo è il mio indirizzo del portafoglio",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Altro"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("Salvato con successo"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Successo"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "Sei sicuro di voler eliminare il portafoglio?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Attivo"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Nessun permesso per accedere alla fotocamera.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Esploratore"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Massimo"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Asset"),
    "g_key_2": MessageLookupByLibrary.simpleMessage("Il registro è vuoto!"),
    "g_key_202": MessageLookupByLibrary.simpleMessage("Riepilogo transazione"),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "Errore di collegamento, scansiona nuovamente il codice QR.",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Modifica password"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Vecchia password"),
    "g_key_208": MessageLookupByLibrary.simpleMessage(
      "Sincronizzazione saldi in corso...",
    ),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Chiave privata"),
    "g_key_21": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password del portafoglio",
    ),
    "g_key_210": MessageLookupByLibrary.simpleMessage("Errore chiave privata"),
    "g_key_213": MessageLookupByLibrary.simpleMessage(
      "Informazioni di mercato",
    ),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage(
      "Le password non corrispondono.",
    ),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Saldo"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("Aggiunta fallita!"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Ricevi"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Trasferisci"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("A"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("Scansiona codice QR"),
    "g_key_41": MessageLookupByLibrary.simpleMessage(
      "Inserisci un indirizzo del portafoglio",
    ),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Saldo disponibile"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Importo"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage(
      "Fondi insufficienti per coprire questa transazione.",
    ),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Invia"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("Caricamento fallito!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Portafoglio"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Crea"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("Da"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Conferma"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("Annulla"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Tutti i token"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Impostazioni"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Account creato con successo",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Dettagli dell\'account",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage(
      "Nome dell\'account",
    ),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Inserisci il nome dell\'account",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage(
      "Tipo di conto",
    ),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Attivo"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "Aggiungi la tua prima operazione",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "Aggiungi operazione",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Calcolo indirizzo...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Calcolo indirizzo fallito. Riprova.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Approvare"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("Lotto"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Esecuzione atomica",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Esegui più operazioni contemporaneamente",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Invia più transazioni in un\'unica operazione",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "L\'esecuzione batch non è riuscita",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "Nessun modello salvato",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Operazioni batch",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Risparmia gas",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Salva come modello",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Invio...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Batch inviato con successo",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Carica modello",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Nome del modello",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Inserisci il nome del modello",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Modello salvato",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage("Modelli"),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Transazione batch",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Approva e scambia in un\'unica transazione: niente più conferme in due passaggi",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Azioni batch con un clic",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Sponsorizza transazioni o paga commissioni con token ERC-20 anziché ETH",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Paga il gas con qualsiasi gettone",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Recupera l\'accesso tramite contatti fidati se perdi la chiave privata",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Recupero sociale",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Account smart ERC-7579 modulare con supporto per transazioni senza gas",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("di"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("Catena"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage(
      "Identificativo della catena",
    ),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Cambiare"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Controlla lo stato",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage(
      "Prossimamente",
    ),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Questo è un indirizzo controfattuale. Verrà distribuito alla tua prima transazione.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Crea un account intelligente",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "Crea il tuo primo account intelligente",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Crea chiave di sessione",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Creato"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("Personalizzato"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "L\'account verrà distribuito automaticamente alla tua prima transazione",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Distribuito"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage(
      "Distribuzione...",
    ),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "La distribuzione avverrà automaticamente con la prima transazione.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Sperimenta la prossima generazione di conti Ethereum con funzionalità migliorate",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Dettagli"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "Account EOA/Smart ibrido: non è necessaria alcuna implementazione",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("Errore"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Gas stimato",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Esegui batch",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("Scaduto"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Scade"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Fabbrica"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("GRATUITO"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "Stima del gas non riuscita, utilizzando l\'impostazione predefinita",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage(
      "Pagamento del gas",
    ),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Opzioni di pagamento del gas",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Sponsorizzato dal gas",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Senza gas"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Transazioni senza gas e operazioni batch",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "Account modulare con supporto plug-in di ZeroDev",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Etichetta"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Ultima attività",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "I miei conti intelligenti",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Nessun account intelligente ancora",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Nessun account corrisponde al filtro",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "Nessuna operazione aggiunta",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Nessuna chiave di sessione",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage(
      "Non distribuito",
    ),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Crea un account intelligente (gratuito, non è necessario ETH)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Finanzialo: ricevi qualsiasi token EVM",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Effettua transazioni senza gas con Paymaster",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Operazioni"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("Proprietario"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Paga il gas con il gettone",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "Paga il gas con il tuo ETH",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage("Paga con"),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "Paga con ETH",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "chain supportate",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Verifica disponibilità...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Copertura Chain",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "Scegli come vuoi pagare le commissioni sulle transazioni sul gas",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Costo est.",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare opzioni gas",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage("Riprova"),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "Il finanziamento della gas non è disponibile ancora. Per favore paga la gas con il saldo del tuo account.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("In sospeso"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione",
    ),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo di anteprima",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Pronto"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Ricevi indirizzo",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("Riprova"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("Revoca"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "Sei sicuro di voler revocare questa chiave di sessione? La DApp autorizzata non sarà più in grado di eseguire transazioni.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Revoca chiave di sessione",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Registrazione locale della sessione revocata",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage("Revocato"),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Revoca della chiave di sessione...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Conto multifirma con funzionalità di sicurezza avanzate",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("salvato"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage(
      "Seleziona Catena",
    ),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Seleziona Responsabile dei pagamenti",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Selezionato"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Invia token utilizzando il tuo account intelligente",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "Transazione fallita",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 giorno"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 ora"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 giorni"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 giorni"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "es. 100,00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Importo massimo",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Comprendo i permessi di questa chiave",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Interagire con i contratti DApp approvati",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Creazione della chiave di sessione fallita",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Registrazione locale della sessione salvata",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "es. Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Etichetta / Nome DApp",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Dettagli chiave della sessione",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Valido per",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Rischio alto — solo DApp verificate",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage(
      "Chiavi di sessione",
    ),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Solo registrazioni locali. Le autorizzazioni sulla blockchain non cambiano.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "Accesso DApp",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Controllo completo",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Solo invio",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Rischio alto",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Rischio basso",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Rischio medio",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Rivedi i permessi prima di confermare",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "Scegli il livello di autorizzazione",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Trasferire token entro il limite impostato",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Account intelligente di base con unico proprietario: consigliato per la maggior parte degli utenti",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Conti intelligenti",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Portafoglio intelligente",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Limite di spesa",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Sponsorizzato (gratuito)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage(
      "Conto intelligente",
    ),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage("Gas totale"),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage(
      "Transazioni",
    ),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage(
      "Visualizza tutto",
    ),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Indirizzo"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage(
      "Inserisci un nome",
    ),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Inserisci l\'indirizzo",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Seleziona un tipo di moneta",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage(
      "Modifica indirizzo",
    ),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage(
      "Eliminato con successo",
    ),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Scegli monete"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Cerca monete"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Funzionalità avanzate",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("Attivo"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Scopri"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage(
      "Distribuisci",
    ),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage("Terminato"),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "Nessuna campagna verificata disponibile",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("In Attesa"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Fonti"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Apri Fonti per consultare gli elenchi di campagne gestiti dai fornitori.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Le campagne di terze parti possono essere dannose. Verifica il dominio del progetto e i dettagli della transazione prima di firmare.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage("Airdrop"),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage("In arrivo"),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("POPOLARE"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("IN DIRETTA"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Aggiungi Destinatario",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Trasmissione...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage(
      "Cancella Tutto",
    ),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Conferma il trasferimento batch",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Continua"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "Formato CSV: indirizzo,importo,etichetta",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("Fatto"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Stima del gas...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "Il trasferimento batch supporta solo le catene EVM",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage(
      "Esporta CSV",
    ),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Aiuto per il trasferimento batch",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage(
      "Importa CSV",
    ),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "Il promemoria è facoltativo",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Utilizza Multicall3 per tariffe del gas più basse",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "Nessun token supportato",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage(
      "Destinatari",
    ),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Seleziona Gettone",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Invia token a più indirizzi in un\'unica transazione",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage("Firma..."),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Scorri verso sinistra per rimuovere un destinatario",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage(
      "Trasferimento Multiplo",
    ),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Importo Totale",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "URL del Block Explorer (opzionale)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Catena non supportata",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage(
      "Più Economico",
    ),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Riceverai (stimato)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage("Più Veloce"),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage(
      "Ottieni Preventivo",
    ),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Cronologia Bridge",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "Nessun percorso disponibile",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage(
      "Consigliato",
    ),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("Aggiorna"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Percorso"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Cerca chain...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("Seleziona"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Seleziona Token",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage(
      "Scivolamento",
    ),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Completato",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "Fallito",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "In corso",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "In sospeso",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Ponte"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Bridge Fallito",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "Transazione in Sospeso",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Bridge Riuscito",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Bloccato fino al",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Verifica che il periodo di blocco sia scaduto prima di inviare il riscatto.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC ancora bloccato",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage(
      "Riscatta vBTC",
    ),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Sbloccato: pronto per il riscatto",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Comprendo i rischi e desidero procedere",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Continua a puntare",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Come funziona",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "BTC sarà bloccato fino alla scadenza del blocco temporale. Completa il processo di staking nell\'interfaccia sottostante.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "Il tuo BTC sarà bloccato per l\'intero periodo di staking. Non è possibile il ritiro anticipato.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "Il blocco è applicato da Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) e non può essere aggirato.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Rischio del contratto intelligente: sebbene controllato, nessun protocollo è completamente esente da rischi.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Puntata minima: 0,001 BTC. Periodo minimo di blocco: 0,125 giorni (~3 ore).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Avviso di rischio",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "Il tuo BTC è bloccato in un indirizzo multisig 2 su 2 con un blocco temporale (CLTV), protetto dalla tua chiave e dalla chiave del contenitore N42.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "Blocca i tuoi BTC",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Dopo la conferma sulla catena, vBTC viene coniato nel tuo portafoglio con un rapporto 1:1.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "vBTC nuovo",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Mantieni vBTC per guadagnare premi di staking. vBTC è utilizzabile anche nei protocolli DeFi.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Guadagna premi",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Quando il periodo di blocco scade, brucia i tuoi vBTC per ricevere indietro i tuoi BTC originali.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Riscatta dopo lo sblocco",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "Staking di autocustodia di BTC",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Capito"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. Seleziona un token con supporto NFT",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. Vai alla scheda NFT",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Seleziona l\'NFT che desideri bruciare",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. Tocca il pulsante \"Brucia\"",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("Passaggi:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Per bruciare un NFT, vai alla pagina dei dettagli NFT e tocca il pulsante \"Brucia\".",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Reti popolari (tocca per compilare)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Questa catena non supporta ancora i trasferimenti, resta sintonizzato",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Tutti gli asset sono inferiori a \$ 1",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Altri beni",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Tocca per mostrare tutto",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage("Recente"),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage(
      "Account",
    ),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Questo sito richiede di visualizzare il tuo indirizzo del portafoglio e suggerire transazioni. Non può spostare fondi senza il tuo consenso.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Collega Portafoglio",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Questo dispositivo sembra essere rootato o jailbroken. L\'uso di un portafoglio su un dispositivo compromesso aumenta il rischio di furto delle chiavi e di accesso non autorizzato. Procedi con cautela.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Avviso Sicurezza Dispositivo",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "Approvato! Tocca Scambia per continuare.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Importo esatto",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Illimitato",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Approvazione illimitata: il router può spendere questo token in qualsiasi momento. Pratica standard, ma rischiosa se il contratto viene compromesso.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage(
      "Approvazione...",
    ),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage(
      "Percorso Migliore",
    ),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "Fonte Migliore",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("Rete"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Conferma Swap",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage("Stima Gas"),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "Cronologia DEX",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "minimo Ricevuto",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("Nessun token"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "Nessun token trovato",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Grafico del prezzo",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage(
      "Impatto Prezzo",
    ),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Preventivo fallito",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "Il servizio di offerta prezzo scambio è temporaneamente non disponibile. Riprova più tardi.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Cerca simbolo / nome / indirizzo",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage("Seleziona"),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Slittamento massimo",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Confermato",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage("Fallito"),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "In Attesa",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage("Quotato"),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Scambia"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Swap inviato con successo",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "Il servizio token non è disponibile. Mostra un elenco limitato offline.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Scambio bloccato: l\'indirizzo del router non è riconosciuto. Per la tua sicurezza, questa transazione è stata annullata.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Paghi"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("Ricevi"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Prodotti attivi",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage(
      "Trasferimento multiplo",
    ),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage("Miglior APY"),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Brucia"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("Compra N"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "Compra N con il protocollo N42",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Trova campagne verificate di terze parti",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Trasferimento a catena incrociata",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Punti giornalieri sulla blockchain",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage("Scambio DEX"),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Inizia lo staking",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "Caricamento APY...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage(
      "Estrazione mineraria",
    ),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage("Guadagna di più"),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Staking nativo di Solana",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Nessuna posizione attiva",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Guadagna premi partecipando al mining di nodi",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage(
      "Contratti perpetui",
    ),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Strumenti rapidi",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage(
      "Consigliato",
    ),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Seleziona tipo di scambio",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Deposita",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "Guadagna rendimento giornaliero su USDC / USDT / DAI",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "Al momento non ci sono mercati di stablecoin disponibili",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Guadagno su Stablecoin",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "Partecipa a ETH con Lido",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Scambia"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("Guadagna"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Guadagni totali",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage(
      "Visualizza tutto",
    ),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Indirizzo risolto aggiornato",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("Avanzato"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage(
      "Tassa annuale",
    ),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("Disponibile"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("Prezzo base"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Verifica disponibilità...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("Impegnarsi"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "Impegno fallito",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "L\'impegno di registrazione è scaduto. Avviare nuovamente il processo di registrazione.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage(
      "Impegnarsi...",
    ),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Conferma rinnovo",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Conferma e invia",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Conferma la risoluzione ENS",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo copiato",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Scadenza attuale",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage(
      "giorni rimasti",
    ),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "Registra e gestisci i tuoi nomi di dominio .eth",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "Nome ENS rilevato",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("Scaduto"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("Scade"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Estendere il periodo di registrazione",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("Fallito"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Finalizzazione della registrazione",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "Inizia con ENS",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "Ottieni il tuo nome .eth",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo non valido (deve essere 0x + 40 caratteri esadecimali)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Nome ENS non valido",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage("ora è tuo!"),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Tieni l\'app aperta durante la registrazione",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Gestisci la tua identità Web3",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Minimo 3 caratteri",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage(
      "I miei domini",
    ),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("Nome dell\'ENS"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage(
      "Nuova scadenza",
    ),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del nuovo proprietario",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Nessun dominio ancora",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("Proprietario"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Per favore aspetta",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Nome Premium",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Ripartizione dei prezzi",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Primario"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Nome principale impostato correttamente",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "Elaborazione...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "Registrati ENS",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("Registrati"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "La tua identità decentralizzata su Ethereum",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "La registrazione non è riuscita",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Registrati ora",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Registrazione...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Informazioni sulla registrazione",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Periodo di registrazione",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Abilita promemoria scadenza",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "Notifica 30, 7 e 1 giorno prima della scadenza",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Rinnovare"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Estendi la registrazione del tuo dominio",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Rinnovo riuscito",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo risolto",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "Risoluzione dell\'ENS...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Cerca"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Trova i nomi .eth disponibili",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Cerca un nome .eth",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Inserisci un nome ENS da cercare",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Cerca e registrati",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage("Cerca ENS"),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "Impossibile inviare al proprio indirizzo",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Servizio di nomi Ethereum",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Imposta come principale",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Nome standard",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Inizia la registrazione",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("Passaggio 1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("Passaggio 2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("Passaggio 3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Crea sottodominio",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Sottodominio creato",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Elimina sottodominio",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Questo sottodominio verrà eliminato definitivamente.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Sottodominio eliminato",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Nessun sottodominio ancora",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Utilizza solo lettere, numeri e trattini",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Etichetta del sottodominio",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "ad es. blog, posta, app",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del proprietario",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Lascia vuoto per utilizzare il portafoglio corrente",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("Sottodomini"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("Successo!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage(
      "Suggerimenti",
    ),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Record di testo",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage(
      "Direttore dell\'ENS",
    ),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("Totale"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Trasferimento"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Trasferisci la proprietà ad un altro indirizzo",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Trasferimento riuscito",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "Il trasferimento è irreversibile. Assicurati che l\'indirizzo del nuovo proprietario sia corretto.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Prova un altro nome",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "La registrazione all\'ENS è un processo in due fasi",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "Non disponibile",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("Aspetta"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "Il periodo di attesa impedisce attacchi front-running",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Un periodo di attesa impedisce il front-running",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("In attesa..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Verificare l\'indirizzo risolto prima di procedere. I nomi ENS possono essere trasferiti o modificati dal relativo proprietario.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("anno"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("anni"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "La tua identità",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "Errore nell\'analisi dei dati di risposta!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Errore Dio"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "Errore di sintassi della richiesta",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "Non autorizzato, effettua l\'accesso",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage("Accesso negato"),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage(
      "Errore nella richiesta",
    ),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage("Richiesta scaduta"),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage(
      "Anomalia del server",
    ),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Servizio non implementato",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage("Errore gateway"),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "Servizio non disponibile",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage(
      "Timeout del gateway",
    ),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "Versione HTTP non supportata",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "Richiesta fallita, codice errore:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "Il sistema è occupato, riprova più tardi",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "Frequenza delle richieste troppo elevata",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage(
      "Decodifica fallita",
    ),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "La transazione è già sulla blockchain",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "Errore di configurazione del certificato!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "Errore di configurazione del codice di stato!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage(
      "Errore sconosciuto!",
    ),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "Connessione di rete scaduta, controlla le impostazioni di rete!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "Il server presenta anomalie. Riprova più tardi!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "Richiesta annullata, riprova!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage(
      "Esporta keystore",
    ),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage(
      "Suggerimenti per il backup",
    ),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "Usa uno strumento di gestione delle password per conservarla.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Copiato"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      "Copia annullata",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      "Portafoglio identità",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "File di chiave privata crittografata.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      "Metodo di importazione",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "File keystore",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Inserisci le informazioni del keystore.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Esporta chiave privata",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Ottenere il keystore e la password darà al possessore il pieno controllo sugli asset del portafoglio.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Annota con cura e conserva in un luogo sicuro. Mantenere più copie fisiche è il metodo di conservazione più sicuro.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Se la tua chiave privata viene persa, non può essere recuperata. Fai un backup fisico e conservala in modo sicuro.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Salva offline",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "Non salvare in nessuna casella di posta, blocco note, cloud o software di chat non sicuro.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "Non inviarlo in rete",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Non inviarlo mai tramite strumenti di rete. Se gli hacker lo ottengono, la perdita è irrecuperabile.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "Usa strumenti per salvare",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Capisco che chiunque ottenga questo file e la password ha il pieno controllo dei miei fondi — la perdita è permanente e non recuperabile",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password del wallet per confermare l\'esportazione",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password del wallet per visualizzare la chiave privata",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Filtra"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Avviso gas"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Avvisa quando sopra",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Avvisa quando è sotto",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Salva"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Soglia (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("Tariffa Base"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("Personalizzato"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Veloce"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "I prezzi del gas variano in base alla domanda della rete. Gas più basso = conferma più lenta, gas più alto = conferma più veloce.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage(
      "Tariffa Massima",
    ),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage(
      "Rete congestionata",
    ),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage(
      "Rete libera",
    ),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Rete normale",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage(
      "Andamento dei prezzi",
    ),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Tariffa Prioritaria",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Prezzi del gas in tempo reale",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage(
      "Impostazioni Gas",
    ),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Lento"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Norma"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage(
      "Localizzatore di gas",
    ),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Conto già importato",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Aggiungi"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage(
      "Aggiungi Account",
    ),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Indirizzo copiato",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Assicurati che il tuo dispositivo sia sbloccato e che il Bluetooth sia abilitato prima di connetterti.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Controlla l\'app",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Connetti il nuovo dispositivo",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Connetti Keystone (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Connetti Ledger (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Connetti Trezor (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Connesso"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage(
      "Connessione...",
    ),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("Disconnetti"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Indietro"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Connetti Keystone",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "Scansiona questo codice QR con il tuo dispositivo Keystone per firmare la transazione",
    ),
    "g_key_hw_keystone_scan_response_hint":
        MessageLookupByLibrary.simpleMessage(
          "Punta la fotocamera verso il codice QR visualizzato sul tuo dispositivo Keystone",
        ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Scansiona la firma Keystone"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Scansiona il codice QR dal tuo dispositivo Keystone per importare gli account",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Tocca per scansionare la risposta Keystone",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("Carica altro"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Caricamento conti...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "Confermare sul dispositivo se richiesto",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "Nessun conto trovato",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "Nessuna app è attualmente aperta",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Dispositivo non connesso",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "Non connesso",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Rimuovi"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Rimuovi dispositivo",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Dispositivi salvati",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Dispositivi supportati",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("Oggi"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile connettersi a Trezor. Assicurati che l\'USB sia collegato.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Connetti Trezor",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor si è connesso correttamente",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Connessione a Trezor...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Collega il tuo dispositivo Trezor tramite cavo USB e sbloccalo",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Visualizza account",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Conti del Portafoglio",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("Ieri"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Esiste già un portafoglio per questa valuta.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "Impossibile leggere il keystore",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage(
      "Archivio chiavi",
    ),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Accedi"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Esci"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "Sei sicuro di voler uscire dall\'app?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Punti disponibili",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Hai effettuato il check-in oggi",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Effettua il check-in",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage("Fatto"),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "Il check-in non è riuscito",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Check-in confermato su N42",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Copia"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Check-in giornaliero",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "La classifica è vuota",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Cronologia"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Condividi il tuo codice di rinvio",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Invita amici",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Classifica",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Nessun cronologia punti",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Nessun rinvio ancora. Condividi il tuo codice per iniziare.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "Nessun premio disponibile",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "Nessun compito disponibile",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Nessun wallet attivo",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Punti off-chain",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage("Rinvii"),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage("Ricompense"),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Compiti"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Punti"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Totale guadagnato",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Servizio non disponibile",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Usati"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("Facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Twitter"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Navigatore"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("Telegramma"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("Discordia"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("Youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage(
      "Capitalizzazione di mercato",
    ),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("Volume di scambio"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Offerta totale"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("In circolazione"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("Informazioni"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("Altro"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Link"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("Sito web"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Gestisci catene",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage(
      "Disponibile",
    ),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Richiede picchettamento",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Inserisci la frase di recupero",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("Firma"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Per favore inserisci prima un messaggio",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage(
      "Firma fallita",
    ),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "Inserisci il messaggio da firmare",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("Firma"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage(
      "Firma Messaggio",
    ),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "La firma di messaggi non è ancora supportata per questa catena",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Firma solo messaggi di cui ti fidi completamente. Un messaggio dannoso potrebbe essere utilizzato per autorizzare azioni a tuo nome.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("Totale"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Nome"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Indietro"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("Transazione inviata"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del portafoglio non valido",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Equilibrio"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Questa azione è irreversibile. L\'NFT verrà inviato all\'indirizzo di burn.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("Brucia NFT"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Raccolta"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("Contratto"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage(
      "Descrizione",
    ),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare gli NFT. Tocca per riprovare.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("Tutto"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("Video"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("Pavimento"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("Galleria NFT"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage(
      "Nascondi spam",
    ),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage(
      "Iscrizione n.",
    ),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "Nessun NFT trovato",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "Nessun collegamento a Explorer disponibile",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "Riproduzione video non supportata",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("Ordinali"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "I trasferimenti ordinali non sono ancora supportati",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("Quantità"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Cerca per nome o collezione",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("Invia NFT"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "I trasferimenti NFT Solana arriveranno presto",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage(
      "Identificativo del gettone",
    ),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("Digitare"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("Altri"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Le password non corrispondono",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Dati di mercato in sola lettura. Il posizionamento di ordini non è supportato in questa versione.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Seleziona dalla galleria del telefono",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("Chiave Pubblica"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Richiesta di pagamento",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage(
      "Rimuovi Rete",
    ),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Ripristina"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Riprova"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "Il token o la catena della richiesta di pagamento non sono presenti in questo portafoglio",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Usare cautela",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Verifica della sicurezza del contratto...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Rilevato rischio elevato",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Contratto verificato sicuro",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage(
      "Promemoria/Nota",
    ),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Promemoria/Nota (facoltativo)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage(
      "Condividi codice QR",
    ),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage("Condividi link"),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Metodo di condivisione",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Variazioni stimate del saldo",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "La transazione probabilmente fallirà",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "Simulazione della transazione...",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "La simulazione della transazione è stata superata",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Simulazione non disponibile per questa rete",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Chatta"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("Attivo"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Posizioni attive",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Importo"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Importo da non partecipare",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage("APY medio"),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "Transazione creata, ma la trasmissione in-wallet per questa catena non è ancora supportata.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage(
      "Commissione",
    ),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Stima Premio giornaliero",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Stima Premio annuale",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Vai a Scambia",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Picchettamento liquido",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("Liquido"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Il tuo token liquido può essere scambiato direttamente su DEX. Utilizza Scambia per scambiarlo nuovamente con la risorsa nativa.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Stake Minimo",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "Nessuna posizione attiva da sbloccare",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage(
      "Nessuna serratura",
    ),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Nessuna posizione di staking ancora",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "Nessun validatore trovato",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del portafoglio non disponibile",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Panoramica dello staking totale",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Le Mie Posizioni",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("Protocolli"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Ricompense"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Cerca validatori...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Seleziona un validatore",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Seleziona una posizione da annullare",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Seleziona Validatore",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage("Ordina per"),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("Palo"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("Picchettato"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Inizia a puntare",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Transazione di puntata inviata",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("Puntata"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "Transazione preparata con successo",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage(
      "Sbloccaggio",
    ),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage(
      "Non partecipare",
    ),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Aggiornamento...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage("Validatore"),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage(
      "Riceverai",
    ),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Completato"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Prezzo del gas"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage(
      "Commissione gas massima",
    ),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage(
      "Commissione massima per gas",
    ),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("In attesa"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Fallito"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Procedi"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage(
      "Password del portafoglio",
    ),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage(
      "Password del portafoglio errata",
    ),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password del portafoglio",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage(
      "Tariffa commissione gas",
    ),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "Media della tariffa gas dell\'ultimo blocco",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage(
      "Trasferimento in uscita",
    ),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "Inserisci un numero intero maggiore di 0.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage(
      "Impossibile recuperare i dati",
    ),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Verifica l\'account dell\'indirizzo di ricezione",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Trova"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Nessun account"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage(
      "Trasferimento in entrata",
    ),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Indirizzo non valido"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Verifica account riuscita",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Gas utilizzato"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("Gas"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage(
      "Aggiungi",
    ),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Gettone aggiunto",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Deseleziona tutto",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "Nessun nuovo token trovato",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "Ignora",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Seleziona tutto",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Gettoni scoperti",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Questo indirizzo appartiene a un contratto di portafoglio Jetton. I token inviati a questo indirizzo non sono recuperabili. Inserisci l’indirizzo del portafoglio TON del destinatario.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage(
      "Cronologia transazioni",
    ),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage(
      "Dettaglio transazione",
    ),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Visualizza le ricevute delle transazioni nella cronologia",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Importo speso"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Importo ricevuto"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Data di inizio",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Intervallo di date",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage(
      "Data di fine",
    ),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage(
      "Direzione",
    ),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Nessuna transazione corrisponde al filtro",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage(
      "Trovata l\'ultima versione",
    ),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage("Aggiorna subito"),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage(
      "Nuova versione trovata",
    ),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage(
      "Già all\'ultima versione",
    ),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Visualizza frase di recupero",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Ora prova a reinserire la tua frase di recupero.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("Importa account"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Crea account"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage("Hai finito!"),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Ora puoi goderti appieno il tuo portafoglio.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Inizia"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage("Salta per ora"),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Puoi saltare il backup della frase di recupero per ora e farlo in qualsiasi momento dalle Impostazioni se necessario.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage(
      "Crea direttamente",
    ),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage(
      "Creato con successo",
    ),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Se vuoi controllare i dettagli del portafoglio o esportare il keystore, vai su Menu laterale > Gestisci portafoglio",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Esporta il mio keystore",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Proteggi il tuo portafoglio con un backup",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Un keystore è un archivio di certificati di sicurezza e chiavi private associate.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Passaggio 1: Vai a Gestisci portafoglio.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Passaggio 2: Seleziona indirizzo del portafoglio.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Passaggio 3: Premi Esporta keystore.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Vai a Gestisci portafoglio",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage(
      "Torna alla homepage",
    ),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage(
      "Aggiungi portafoglio",
    ),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Crea un portafoglio usando una frase di recupero.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage(
      "Inserisci un nome per il portafoglio",
    ),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "Non hai ancora fatto il backup della frase di recupero del portafoglio!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage("Backup adesso"),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage(
      "Imposta password del portafoglio",
    ),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage(
      "Backup portafoglio",
    ),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Annota la seguente frase di recupero",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Inizia"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "I dispositivi connessi a Internet possono esporre le tue informazioni. Ti consigliamo di annotare la frase di recupero e conservarla in modo sicuro.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Attenzione: non rivelare la tua frase di recupero a nessuno. N42Wallet non ti chiederà mai questa informazione. Sii estremamente prudente e conservala offline in modo sicuro. Se la tua frase di recupero viene esposta, potresti perdere tutti i tuoi asset e non poterli recuperare.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Attenzione: la frase di recupero è l\'unico modo per recuperare gli asset del tuo portafoglio.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage(
      "Passaggio successivo",
    ),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Clicca per visualizzare la frase di recupero",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Assicurati che non ci siano altre persone o telecamere nelle vicinanze",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Conferma frase di recupero",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage(
      "Informazioni del portafoglio",
    ),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage(
      "Nome del portafoglio",
    ),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "Fai prima il backup della frase di recupero del portafoglio!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Verifica frase di recupero",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Ora inserisci la tua frase di recupero.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("Imposta frase"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Assicurati di annotare la tua frase di recupero e conservarla in modo sicuro. Ne avrai bisogno per importare o recuperare il tuo portafoglio di criptovalute.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage(
      "Modifica portafoglio",
    ),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Ora"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Risultato"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage(
      "Hash della transazione",
    ),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Aggiungi"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Percorso"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Blocco"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Valore"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Nonce"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Accelera"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Nota"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "Il token corrente non è stato aggiunto.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Inserisci la tua frase di recupero con le parole separate da spazi",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage(
      "Importa portafoglio",
    ),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "Il saldo del token corrente è insufficiente.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("Errore di firma"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage(
      "Gestisci portafoglio",
    ),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Una transazione di sostituzione verrà trasmessa con lo stesso nonce e un gas circa del 20% superiore. Avrà effetto solo mentre quella originale è ancora in sospeso.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Transazione di sostituzione inviata",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage(
      "Accelerazione",
    ),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Inserisci l\'indirizzo Ethereum (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "Il portafoglio solo orologio non può inviare o firmare transazioni",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage(
      "Guarda Portafoglio",
    ),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Tieni traccia di qualsiasi indirizzo EVM senza chiave privata",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Riservato"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Riserva base"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("Riserva incrementale"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Conteggio oggetti posseduti",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Come calcolare l\'importo totale riservato",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Riserva totale = Riserva base + (Conteggio oggetti posseduti × Riserva incrementale)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage(
      "Lo streaming live è terminato",
    ),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Segui"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Funzione segui in arrivo",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID e Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Password gestuale"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage(
      "Imposta password gestuale",
    ),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Disegna il tuo schema gestuale",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage(
      "Conferma il tuo schema gestuale",
    ),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage(
      "Disegna il gesto attuale",
    ),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Reimposta password gestuale",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Troppi tentativi falliti, riprova",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage(
      "Aggiungere password del portafoglio?",
    ),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage(
      "Verifica del trasferimento",
    ),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Richiedi l\'autenticazione biometrica (Face ID / impronta digitale) per confermare ogni trasferimento del portafoglio.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Password gestuale non impostata",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Autenticazione gestuale richiesta per confermare ogni trasferimento.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Riuscito"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Fallito"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "Il riconoscimento biometrico non è abilitato",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "Aggiungere la verifica biometrica?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage(
      "Cambiamento 30D",
    ),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage(
      "Cambiamento 7D",
    ),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("AT"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage(
      "Profondità del mercato",
    ),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Nessuna lista di controllo ancora",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("Alta 24 ore"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Punteggio di liquidità",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("Basso 24 ore"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Novità"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Nessun dato grafico",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage(
      "Nessun risultato",
    ),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Rango"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Cerca"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Cerca monete...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Tendenza"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "Lista di controllo",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage(
      "Smetti di attendere",
    ),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Puoi inviare di nuovo. La transazione precedente è ancora in verifica.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Continua ad attendere",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Un trasferimento precedente da questo indirizzo non è stato confermato e il suo esito non può ancora essere determinato, quindi i nuovi trasferimenti sono bloccati. Se smetti di attenderlo, resterà nella cronologia come in sospeso e continuerà a essere verificato. Attenzione: potrebbe ancora essere completato sulla blockchain, quindi inviando di nuovo potresti pagare due volte. Controlla prima la transazione precedente in un block explorer.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Stato della transazione precedente sconosciuto",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "Il punteggio di inattività del validatore è alto. Controlla lo stato del nodo per evitare sanzioni.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("Sbloccare N?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Attività di verifica cloud",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage(
      "Impostazioni di verifica",
    ),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Musica di verifica di sottofondo",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Predefinito"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Muto"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Quando la verifica in background è abilitata, la musica verrà riprodotta in sottofondo. Se la musica si interrompe, si interromperà anche la verifica.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Il tuo livello"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "La configurazione richiede una piccola quantità per il gas.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "Hai aderito con successo a un nodo di gruppo su N42Wallet. Condividi il link per invitare amici, attiva il nodo e inizia la verifica!",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Condividi con gli amici",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Continua"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "Ho appena configurato un nodo su @N42Wallet e ho iniziato la verifica su dispositivi mobili! Vieni a unirti a me. Il futuro decentralizzato è mobile!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("Minerale"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("Nodo"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Rete"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Passa da testnet a mainnet per il cloud mining.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "Riscatto disponibile dopo 768s.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Le richieste precedenti non verranno elaborate.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Casa"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage(
      "Ricompensa di oggi",
    ),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Tratta i dati qui sotto come una chiave importante. Ti consigliamo di copiarli e salvarli immediatamente in una posizione affidabile.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("Copia dati"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Inattivo"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage(
      "Importazione riuscita",
    ),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "I dati crittografati non possono essere vuoti!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "La password non può essere vuota!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Decrittazione fallita. Verifica che la password sia corretta!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "Formato dati crittografati non supportato!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage(
      "Ricompense di ieri",
    ),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage(
      "Dati crittografati",
    ),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage("Importa file"),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Inserisci i dati crittografati.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage(
      "Importazione in corso...",
    ),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Conferma"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "Il riscatto richiede un po\' di tempo, attendi un momento!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "La ricompensa si accumula giornalmente e viene inviata al tuo portafoglio N solo quando raggiunge ~0,5 N.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage(
      "Ricompense totali",
    ),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Valore estratto"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage(
      "Dettagli del compito",
    ),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Sommario"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Attività"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Valore totale estratto",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage("Verifica da"),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage(
      "Numero di profitti",
    ),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage(
      "Valore verificato",
    ),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage("Seleziona piani"),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Periodo di sblocco: sbloccabile in qualsiasi momento",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Ricompensa massima annuale",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage(
      "Distribuzione ricompense",
    ),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage(
      "Limite giornaliero",
    ),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Velocità"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage(
      "Piani di verifica",
    ),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Seleziona il metodo di pagamento",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage(
      "Metodi di pagamento",
    ),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("Paga con N"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage(
      "Saldo del portafoglio",
    ),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "Non hai abbastanza N per questa transazione",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "Sei sicuro di voler saltare?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "Non riceverai alcun premio di verifica finché non sceglierai 1 dei piani.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Disabilitato"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("Ricompensa"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Vedi altro"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage(
      "Stato della verifica",
    ),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("Per sbloccare"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Salta"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("Ultimi 7 giorni"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage("Premi accumulati"),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Blocca N per iniziare a verificare e ottenere ricompense.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage("Premi ricevuti"),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Avanzato"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Base"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("Pro"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("NODO COMPLETO"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("MIN/GIORNO"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("Nodo avanzato"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Nodo base"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Nodo pro"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 blocchi/giorno~70 min",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage("Data di sblocco"),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 blocchi/giorno~15 min",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "128 secondi per verifica",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "La catena di test è in fase di aggiornamento e i blocchi non possono essere verificati temporaneamente.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Il mancato completamento delle attività per quattro giorni consecutivi comporterà l\'assenza di guadagni e il rischio di penalità.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage(
      "Punteggio di rischio",
    ),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("Riscatta"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Salva prima la coppia di chiavi pubblica e privata del validatore.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Esporta"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Orario di verifica di oggi",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Fondi insufficienti per il trasferimento.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage(
      "Elenco validatori",
    ),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Importa validatore",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "Il validatore esiste già",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Rischio basso"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage(
      "Rischio moderatamente",
    ),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage(
      "Ricompense degli ultimi 7 giorni",
    ),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Rischio alto"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "Il contratto è in caricamento e non può essere verificato in questo momento. Attendi un momento!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage(
      "Suggerimenti di sicurezza",
    ),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage(
      "Verifica in background",
    ),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Conserva la tua chiave privata o frase di recupero in modo sicuro.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "La tua chiave privata o frase di recupero è l\'unica credenziale per accedere agli asset del tuo portafoglio.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Conservala in un luogo sicuro (carta, gestore di password, ecc.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "Non fare screenshot, non caricarla su Internet e non condividerla con nessuno.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Una volta persa o compromessa, gli asset del tuo portafoglio non possono essere recuperati.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage("Conferma e salva"),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Imposta una password e cripta",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password di crittografia",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Reinserisci la password per assicurarti che sia corretta",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Dettaglio Nodo Completo",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("ID Nodo"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS Connesso"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage(
      "WS Disconnesso",
    ),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS Riconnessione",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("Scadenza"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Periodo di sblocco:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Sbloccabile in qualsiasi momento",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage(
      "Nessuna notizia disponibile",
    ),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Torna Indietro (Sicuro)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Procedi Comunque",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Questo sito web è stato identificato come potenzialmente dannoso. Potrebbe tentare di rubare i tuoi asset crypto o le chiavi private.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Avviso di Sicurezza",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "URL Sospetto:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage(
      "Aggiungi commercio",
    ),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage("Costo medio"),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Prezzo di acquisto (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Base di costo"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("Quantità"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Salva"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "Profitti e perdite non realizzati",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("Cambio 24 ore"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Tutti gli asset",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Allocazione delle risorse",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage(
      "I migliori vincitori",
    ),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage("Peggiori"),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage("Traslochi 24h"),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "Nessuna risorsa trovata",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Altri"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("Totale"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("Portafoglio"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("Valore totale"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage(
      "Aggiungi esito",
    ),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Compra"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "Annulla e rimborsa",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Solo chiudi"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Chiuso, in attesa di esito",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Conferma esito",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Avvia previsione",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Creazione…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Scadenza"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "L’importo deve essere maggiore di 0",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Saldo insufficiente",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Quote insufficienti",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Esito non valido",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "Il mercato è già stato risolto, l\'azione non è consentita",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Mercato chiuso, trading non disponibile",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Mercato non trovato",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Mercato non risolto, non riscattabile",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Solo l\'host che ha creato questo mercato può eseguire questa azione",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "Almeno due esiti validi",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Inserisci una domanda",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Slippage superato, riprova",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("No"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Esiti"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Scegli l’esito vincente per liquidare (fondi in base al risultato)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("Elaborazione…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Pubblica"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Domanda di previsione, es.: Chi vince questo round?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Risolto"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Illimitato (chiusura manuale)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Sì"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("Scaricato"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage(
      "Codice invito",
    ),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Invitati"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage("Nodi di mining"),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("Ricompensa (N)"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Sblocca con Touch ID o Face ID per continuare.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Richiedi lo sblocco biometrico al ritorno nell’app",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Blocca in background",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Portafoglio bloccato",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Sblocca",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Sicurezza del browser e delle DApp",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Controlla e revoca gli accessi dei siti",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "DApp connesse",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Attiva prima Touch ID o Face ID per usare queste opzioni.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Stato della protezione",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Blocca i siti di phishing noti nel browser e nelle DApp",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Protezione dal phishing",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage(
      "Disattivato",
    ),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Attivato"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Mining Classico (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Estrazione mineraria (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Verifica mobile (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Interfaccia di Mining",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Condividi"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Rinvio"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "Invita amici e ottieni token N!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage("Ottieni fino a "),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N quando il tuo referral inizia la verifica!",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("Invita tramite"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Collegamento"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("codice"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage(
      "Errore nel recupero del prezzo della moneta.",
    ),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Procedendo, accetti i seguenti ",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage(
      "Termini e condizioni.",
    ),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Fine"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Il tuo scambio sarà distribuito a breve. Attendi con pazienza.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Costi per gestire un nodo: Verifica di gruppo 1-49 N Nodo base: 50 N Nodo premium: 100 N Nodo pro: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Scaduto"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("Non pagato"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage(
      "Conferma pagamento in corso",
    ),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage("Da distribuire"),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage("Riepilogo scambio"),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Nuovo saldo"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Paghi"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Data"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Gli scambi possono essere visualizzati sugli esploratori della blockchain pertinenti (Etherscan, BscScan, TRONSCAN e il nostro).",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("Scambia in N"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Scambia"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("Ricevi"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage("Anteprima scambio"),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Riprova"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage(
      "Colore accento",
    ),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Ripristina le impostazioni predefinite",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Aspetto"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Stile"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage(
      "Personalizzato",
    ),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Chiunque può creare un token, incluse versioni false di token esistenti. Fai sempre ricerche su un token prima di importarlo.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Token"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("Cerca token"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage(
      "Nome della catena",
    ),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage(
      "Simbolo della catena",
    ),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage("ID della catena"),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("Decimali"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Aggiungi catena personalizzata",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0~18 unità"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("Aggiungi token"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage(
      "Errore di formato!",
    ),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("Importa token"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Tutte le reti"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage(
      "Token personalizzato",
    ),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del token",
    ),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage(
      "Simbolo del token",
    ),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage(
      "Decimali del token",
    ),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("Importa"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "Questo ID della catena è già in uso da un\'altra rete.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Attenzione"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Alto Rischio"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("Sicuro"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "Non confermata",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Nessuna conferma dalla blockchain per ora e l\'esito è sconosciuto. È ancora in verifica e potrebbe ancora completarsi. Controllala in un block explorer prima di inviare di nuovo.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 non è disponibile su questa catena",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Sicurezza dell\'account",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Data di attivazione",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Una rete dannosa può mostrare saldi falsi e registrare la tua attività. Aggiungi solo reti attendibili.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Indirizzo o nome ENS",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Questi contratti non hanno autorizzazioni.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile verificare le autorizzazioni su questa rete.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("Revoca"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Verifica le autorizzazioni dei tuoi token per i contratti più comuni di DEX, aggregatori e mercati NFT.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Autorizzazioni dei token",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Illimitato",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Approvazione non riuscita",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Queste impostazioni riguardano solo la visualizzazione in questo portafoglio. Nascondere non revoca le approvazioni né modifica i saldi. La quarantena impedisce anche di aprire questo asset dall\'elenco del portafoglio. Le interazioni con le DApp non vengono bloccate.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Impostazioni di visualizzazione asset",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Solo scelte locali. Saldi e approvazioni on-chain restano invariati.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Asset nascosti e da verificare",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage(
      "Nascondi dall\'elenco",
    ),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "Segna da verificare",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "Segnato da te come da verificare. Tieni premuto per verificare o ripristinare.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "Metti in quarantena",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("Ripristina"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Ripristina visualizzazione normale",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile ripristinare la visualizzazione dell\'asset.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile salvare la preferenza di visualizzazione dell\'asset.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage(
      "Nascosto",
    ),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "In quarantena",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "Nessuna frase di recupero salvata per questo wallet.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile creare le operazioni",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "Trasferimento NFT multiplo",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Prendi in prestito"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("APR prestito"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Prestito inviato",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Calldata obbligatori",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Configurazione della catena non valida",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Configurazione della catena principale mancante",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "Cancellare i dati dei siti memorizzati nella cache del browser? I siti potrebbero chiederti di accedere di nuovo.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Cancellare le ricerche recenti?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "Chiudere tutte le schede?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage(
      "Copia modello",
    ),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Obbligatorio — indirizzo EVM (0x + 40 caratteri esadecimali)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Obbligatorio — numero decimale (es. 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Colonne"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Esempio"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "Facoltativo — etichetta o nota",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Le righe vuote vengono ignorate",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "Le righe che iniziano con # sono commenti e verranno ignorate",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Gli indirizzi duplicati verranno segnalati",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "La riga di intestazione (address,amount,memo) è facoltativa — rilevata automaticamente",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Regole"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Dati"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "Eliminare questo segnalibro?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "Eliminare questo record di operazione?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "Eliminare questa chiave validatore da questo dispositivo? Assicurati di avere un backup.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Inserisci un importo",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Autorizza operazione del portafoglio Falcon",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Password del backup (almeno 12 caratteri)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Backup crittografato da ripristinare",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Backup crittografato verificato",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Conferma firma offline"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Conferma transazione Falcon",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Copia risultato",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Crea account Falcon",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Esporta backup crittografato",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Libreria nativa Falcon non disponibile",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Questa rete non ha abilitato le transazioni Falcon-512. È disponibile la firma offline.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Usa solo una rete che supporti esplicitamente le transazioni Falcon-512. Verifica l\'RPC e il backup prima di depositare fondi. Le chiavi Falcon richiedono un backup crittografato separato; la tua frase di recupero EVM non può ripristinarle. Se l\'invio è incerto, verificane lo stato prima di un altro pagamento.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "Operazione non riuscita. Controlla i dati inseriti, la password del backup e l\'autenticazione del dispositivo. Se è stato tentato un invio, verifica l\'invio precedente prima di riprovare.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "Il titolare del portafoglio è cambiato",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Verifica invio precedente",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Verifica l\'invio precedente prima di un altro pagamento.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Ripristina account Falcon",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "Rivedi e invia",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "Rivedi e firma offline",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "Firma e invia",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Verifica backup salvato",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Attiva il Bluetooth nelle impostazioni del dispositivo per collegare il tuo wallet hardware.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth disattivato",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Concedi l\'autorizzazione Bluetooth per cercare wallet hardware.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Autorizzazione Bluetooth necessaria",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Dispositivo Ledger",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "Nessun dispositivo trovato",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage(
      "Cerca di nuovo",
    ),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Ricerca completata",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Ricerca dispositivi...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage(
      "Interrompi ricerca",
    ),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "Impossibile avviare l\'acquisto",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "Approvare l\'accesso con la tua identità N42?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Approvato. Torna all\'altro dispositivo.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Collega"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "Collegare questo portafoglio alla tua identità N42?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Collega portafoglio",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Collega portafoglio",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Portafoglio collegato. Torna all\'altro dispositivo.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare questa richiesta.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Richiesta di accesso",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("Richiesta"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage(
      "Indirizzo server",
    ),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "Firma non riuscita. Riprova.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage("Accesso"),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "Il tipo di richiesta non corrisponde al codice scansionato.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Sblocca il portafoglio, poi riapri questa richiesta.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Questa richiesta punta a un server non attendibile ed è stata bloccata.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "Il portafoglio attivo è cambiato. Riapri questa richiesta.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Importo non valido",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Configurazione della moneta non valida",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Hash della transazione non valido",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Ricevuta della transazione non valida",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Prestiti"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Limite"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Bellezza e filtri",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Ripristina originale",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Schiarisci"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Tocca Aggiorna per caricare le stanze live",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Esplora le stanze live",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Monete insufficienti. Ricarica prima.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage(
      "Connessione…",
    ),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage(
      "Nessuna stanza live",
    ),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Termina live"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "Terminare questa diretta? Gli spettatori verranno disconnessi.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Entra"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Filtro"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Freddo"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage(
      "Bianco e nero",
    ),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage(
      "Naturale",
    ),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage(
      "Originale",
    ),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Vivace"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("Caldo"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Regalo"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Cin cin"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Corona"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("Diamante"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Razzo"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Rosa"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Tieni premuto per l\'originale",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("Mi piace"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Dirette"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Disattiva audio"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Sospendi video",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Per andare in diretta serve l\'accesso a fotocamera e microfono",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Riprendi video",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "ID stanza copiato",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Colorito roseo"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Scrivi qualcosa…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage(
      "Invia un regalo",
    ),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Levigatura"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage("Vai in diretta"),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage("Avvio…"),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Cambia fotocamera",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Ricarica"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage(
      "Spegni torcia",
    ),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage(
      "Accendi torcia",
    ),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Passa a una fotocamera posteriore che supporta la torcia",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage("Riattiva audio"),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "Video non disponibile. Le altre funzioni live restano attive.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "In attesa del video…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Posizione lunga"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Mercato"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Metodo"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage("Saldo minimo"),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "Il trasferimento di NFT non è supportato",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "Nessun mercato disponibile",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "Nessun dato di tendenza",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "Nessun account wallet trovato per questa catena",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Telefono"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Scegli file"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage(
      "In attesa del risultato",
    ),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "Richiedi rimborso",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Chiuso"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Riscatta vincite",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("Risolvi"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Recupero della ricevuta non riuscito",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "Non verrà più mostrato in questo portafoglio. I tuoi asset on-chain non saranno influenzati.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "Rimuovere questa ricerca recente?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "Impossibile verificare il blocco genesi dell\'RPC. La rete non è stata aggiunta.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "URL RPC non configurato",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage(
      "Cerca una moneta",
    ),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Ricerca non riuscita",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Vendi"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Invio non riuscito. Riprova.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Posizione corta"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "La configurazione di firma del wallet è cambiata",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "La chiave di firma non corrisponde all\'indirizzo del mittente",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Questo indirizzo somiglia a quello di un destinatario recente, ma è diverso.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Fonte: cronologia invii locale, verificata ora. È un avviso di somiglianza, non una prova di frode.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Controlla l\'indirizzo completo del destinatario",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Deposita"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("APY deposito"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Deposito inviato",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Token selezionato"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Aggiunto correttamente",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Già presente",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del contratto del token non valido",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "L\'indirizzo del contratto del token è obbligatorio",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Disattiva"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "La configurazione salvata verrà rimossa. Per riattivarla dovrai configurarla di nuovo.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "Disattivare questa verifica?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "Transazione non trovata",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Sconosciuto"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Aggiorna email dell\'account",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Disponibilità"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "I dati del token sul sito differiscono da quelli del contratto. I valori mostrati sono stati letti dal contratto.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("Stato WS"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Prestito Aave V3",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage(
      "Email del conto",
    ),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Aggiungere questo asset richiede una commissione di rete. Tocca Aggiungi per continuare.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Chiedi informazioni sull\'saldio, sul portafoglio, sulla commissione di rete",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Torna al codice"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage("Torna alla email"),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Crea e Salva Backup",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "Nessun portafoglio trovato nel file di backup",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Il tuo backup è crittografato con AES-256 + PBKDF2. Solo la password corretta può ripristinarlo.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password del backup",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Esporta Backup Cloud",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile creare il backup. Riprova.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage("File di Backup"),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "Impossibile accedere al file selezionato",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Importa Backup Cloud",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile ripristinare il backup. Verifica la password e il file di backup, quindi riprova.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Importa Portafogli",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "Non è un file di backup N42Wallet valido",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "Nessun file selezionato",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "Nessun portafoglio valido selezionato per il salvataggio",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Password di Salvataggio",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Imposta una password di salvataggio sicura (minimo 8 caratteri)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "La password deve contenere almeno 8 caratteri",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Inserisci nuovamente la password di salvataggio",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "Ripristina i tuoi portafogli da un backup crittografato memorizzato su iCloud Drive o Google Drive.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "Nessun portafoglio può essere ripristinato da questo backup",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Inserisci la password usata durante la creazione del backup",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Seleziona prima un file di backup",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Seleziona almeno un portafoglio da salvare",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Seleziona i Portafogli da Salvare",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "Backup N42Wallet",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Questo backup contiene le tue chiavi private / mnemonici, le password dei portafogli e le impostazioni dei portafogli. Conserva il file di backup e la password in sicurezza. Non condividerle mai con nessuno.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "Acquista N tramite protocollo N42",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage(
      "Calldata (esadecimale)",
    ),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "È richiesta l\'autorizzazione alla fotocamera per scansionare un codice.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage("Annulla ordine"),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage("Cambia Email"),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Verifica approvazione...",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage(
      "Appunti vuoti",
    ),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare le monete. Riprova.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Conferma Password",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Conferma aggiornamento",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Informazioni sul contratto",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage(
      "Crea portafoglio",
    ),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "Nessuna riga di dati trovata (solo intestazione rilevata).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "Nessun dato trovato dopo aver rimosso i commenti.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage(
      "Tag personalizzato...",
    ),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage(
      "Tag di destinazione",
    ),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Scambia token tramite Uniswap / 1inch / Jupiter",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Codice di verifica accettato",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Richiesta di codice di verifica inviata",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare i prezzi di rinnovo ENS. Riprova.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "Il rinnovo ENS è fallito. Riprova.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage(
      "Prezzo di ingresso",
    ),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Scade tra:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("Paura & Gola"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile aprire il selettore file. Riprova.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile leggere il file selezionato. Riprova.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Disponibile"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Previsione gas del prossimo blocco",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Inserisci un indirizzo email valido",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Problemi:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Keystone collegato correttamente",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Ordini a limite",
    ),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Prezzo limite"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Prezzo di liquidazione",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage("Utilizzo"),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Nota"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("Mempool"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Messaggio"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Portafoglio mnemonico",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Accedi con il tuo account sociale per creare un portafoglio MPC sicuro. La tua chiave privata viene suddivisa in parti crittografate — nessuna frase seed da perdere.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "Nessuna frase seed necessaria",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "Funziona con MPC-TSS. La tua chiave viene suddivisa in 3 parti crittografate distribuite sul tuo dispositivo, sui nostri server e su un backup di recupero.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage(
      "Nuovo indirizzo email",
    ),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "Nessuna email memorizzata su questo dispositivo",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage(
      "Nessun gettone ancora",
    ),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("Nessun DApp"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Nessun ordine a limite",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage(
      "Nessun ordine aperto",
    ),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Nessuna posizione aperta",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Nessun portafoglio ancora",
    ),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("Opzionale"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "Annullamento fallito",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage(
      "Ordine annullato",
    ),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Creazione dell\'ordine fallita",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Ordine a limite creato",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("Eseguito"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Piazza ordine a limite",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("Attivato"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile caricare gli ordini a limite",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Le password non corrispondono",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Incolla il link di connessione",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "In attesa (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Token popolari",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Dimensione"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Portafoglio chiave privata",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Solo lettura"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("ID Stanza"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "Salvataggio fallito. Riprova.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Invia codice"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "Invio richiesta...",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage(
      "Seleziona modalità scambio",
    ),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Tag"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Modello copiato",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Contratto del token (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Ricerca informazioni sul token...",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Token non trovato nell\'elenco — inserisci simbolo e decimali manualmente",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile eliminare lo scambio. Riprova.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "Impossibile salvare lo scambio. Riprova.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage(
      "Stato sconosciuto",
    ),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Aggiorna"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage("Aggiorna email"),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Problemi di convalida",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Codice di verifica",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage("Verifica codice"),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Visualizza dati di mercato",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("Volume 24h"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("IA del wallet"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Crea o importa un portafoglio per iniziare",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Caricamento del portafoglio fallito",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Caricamento del portafoglio...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Più tardi"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "L\'saldio non può essere aggiornato",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Valore totale",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Prezzo"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "Wallet HD · Mnemonico",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Singola catena · Importato",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage("Fissa token"),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Prezzi salvati",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Aggiornato ora",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Prezzi parziali",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Prezzi non disponibili",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del destinatario",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Indirizzo del mittente",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage(
      "Crescente",
    ),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage(
      "Decrescente",
    ),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Senza ordine"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage(
      "Rimuovi token dai fissati",
    ),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Connessione persa. Si prega di riconnettersi.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "La DApp si è disconnessa",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage(
      "Disconnetti tutto",
    ),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "Disconnettersi da tutte le DApp?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "Disconnettersi da questa DApp?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Nessuna connessione attiva",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Scansiona un codice QR per connetterti a una DApp",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "La richiesta di connessione è scaduta",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "La sessione è scaduta",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("DApp connesse"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Di solito richiesto per l’invio a un exchange",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(Facoltativo)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Collega",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage(
      "Avviso importante",
    ),
    "login_email": MessageLookupByLibrary.simpleMessage("E-mail"),
    "login_password": MessageLookupByLibrary.simpleMessage("Parola d\'ordine"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage(
      "Verifica dei blocchi",
    ),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Tutti"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage(
      "Richiede attenzione",
    ),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Automatico (consigliato)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage(
      "Verifica media",
    ),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "In pausa in background",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage(
      "Hash del blocco",
    ),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Blocchi certificati",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Certificato",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("Scegli un nodo"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage(
      "Connessione in corso",
    ),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Connessione interrotta",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Hash del blocco copiato",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Copia hash del blocco",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage(
      "Durata della sessione",
    ),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Avvia il mining per vedere i blocchi verificati e i certificati.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Il tuo primo blocco inizia qui",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Ultimo problema segnalato",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage(
      "Verifica non riuscita",
    ),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Nessun blocco corrisponde a questo filtro.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "Su iOS, la verifica si interrompe in background e riprende al tuo ritorno. Viene conteggiato solo il tempo attivo.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage(
      "Tempo di verifica",
    ),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Mostra altri blocchi",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage("Nodo di verifica"),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Connettiti a un nodo per iniziare a verificare i blocchi.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage(
      "Metti in pausa il mining",
    ),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Metti in pausa il mining per cambiare nodo.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage("Mining in pausa"),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "In attesa del certificato",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage(
      "Pronto per il mining",
    ),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage(
      "Radice delle ricevute",
    ),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage(
      "Blocchi recenti",
    ),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Attività osservata di recente in questa sessione",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Attivazione del dispositivo",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "La connessione del mining verrà ristabilita automaticamente.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage(
      "Riconnessione in corso",
    ),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage(
      "Ricompense di mining",
    ),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "Non sono disponibili dati confermati sulle ricompense.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Questo nodo segnala le verifiche dei blocchi e i certificati, ma non fornisce gli importi delle ricompense. Il numero di blocchi verificati non rappresenta un saldo dei guadagni.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Non comunicato",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Salva nodo"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "Impossibile salvare il nodo. Riprova.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage(
      "Impostazioni del mining",
    ),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("Configura mining"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Firmatari del certificato",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Avvia mining"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Scegli un altro nodo e riprova.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Verifiche riuscite",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Ora registrata"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Mining"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "Transazioni",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage(
      "Non certificato",
    ),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage(
      "Blocchi verificati",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Avanti"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Modifica profilo",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Fotografia"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Inserisci l\'indirizzo",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Questo dispositivo limita le app in background, quindi potresti perdere messaggi di chat e avvisi sui trasferimenti quando l\'app è in background o chiusa.\n\nTocca \"Vai alle impostazioni\" per consentire l\'attività in background, quindi abilita l\'avvio automatico per questa app.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "La consegna in background potrebbe essere limitata",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "Non ricordare più",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage(
      "Più tardi",
    ),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Vai alle impostazioni",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Le notifiche push sono disabilitate. Potresti perdere messaggi in chat e avvisi di trasferimento.\n\nAbilita le notifiche per questa app nelle impostazioni di sistema.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Notifiche disabilitate",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage(
      "Reinserisci la password",
    ),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Scegli una password (8~18 caratteri)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Conferma password",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("Informazioni sull\'app"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Sicurezza"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("Transazione"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Lingua"),
    "search": MessageLookupByLibrary.simpleMessage("Cerca"),
    "verification": MessageLookupByLibrary.simpleMessage("verifica"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Se perdo la mia frase segreta, i miei fondi saranno persi per sempre.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Se rivelo o condivido la mia frase di recupero con qualcuno, i miei fondi possono essere rubati.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "È mia responsabilità mantenere la mia frase di recupero al sicuro.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage(
      "Frase di recupero errata.",
    ),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "Inserisci la frase di recupero del portafoglio che vuoi importare.",
    ),
  };
}
