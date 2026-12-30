// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es_ES locale. All the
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
  String get localeName => 'es_ES';

  static String m0(deviceName, os) =>
      "Su cuenta acaba de iniciar sesión en ${deviceName} (${os}). Si no fue usted, le recomendamos cambiar su contraseña.";

  static String m1(price) => "Precio actual: \$${price}";

  static String m2(symbol) => "Alerta de precio · ${symbol}";

  static String m3(s) => "Reenviar en ${s}s";

  static String m4(message) => "Compra fallida: ${message}";

  static String m5(productId) => "Compra exitosa: ${productId}";

  static String m6(productId) => "Restaurado: ${productId}";

  static String m7(value) => "Cantidad mayor a ${value}.";

  static String m8(value) =>
      "La billetera ya existe, el nombre de la billetera es \"${value}\"";

  static String m9(value) => "Ingrese una cantidad mayor que ${value}";

  static String m10(value) => "Dirección duplicada en fila ${value}";

  static String m11(value) =>
      "Saldo insuficiente: el monto total excedería el disponible ${value}";

  static String m12(value) => "Dirección inválida en fila ${value}";

  static String m13(value) => "Monto inválido en fila ${value}";

  static String m14(value) => "Máximo ${value} destinatarios";

  static String m15(token) => "Aprobar ${token} para continuar";

  static String m16(impact) =>
      "¡Alto impacto en el precio (${impact})! Proceda con precaución.";

  static String m17(secs) => "La cotización vence en ${secs}s";

  static String m18(value) => "Gana hasta ${value}% APY";

  static String m19(value) => "Actualización automática cada ${value} segundos";

  static String m20(address) => "Cuenta ${address} añadida";

  static String m21(address, network) =>
      "¿Desea rastrear esta cuenta de hardware wallet?\n\nDirección: ${address}\nRed: ${network}";

  static String m22(app) => "Aplicación actual: ${app}";

  static String m23(days) => "${days} hace días";

  static String m24(value) => "No se pudo importar la cuenta: ${value}";

  static String m25(date) => "Última conexión: ${date}";

  static String m26(app) =>
      "Asegúrese de que la aplicación ${app} esté abierta en su Ledger";

  static String m27(name) =>
      "¿Está seguro de que desea eliminar \"${name}\" de los dispositivos guardados?";

  static String m28(value) => "Gana ${value} puntos";

  static String m29(amount, symbol, network) =>
      "Solicitar ${amount} ${symbol} en ${network}";

  static String m30(value) =>
      "¿Eliminar red personalizada ${value}? Los saldos en esta red ya no se mostrarán. Sus activos en la cadena no se verán afectados.";

  static String m31(max) =>
      "La nota es demasiado larga. El límite es de ${max} bytes (un carácter chino ocupa 3 bytes).";

  static String m32(value) => "Est. gas: ~${value} unidades";

  static String m33(reason) => "Razón: ${reason}";

  static String m34(value) => "${value}d no unido";

  static String m35(value) => "${value} días restantes";

  static String m36(value) =>
      "Quitar el stake tarda ${value} días. Tus tokens estarán bloqueados durante este período.";

  static String m37(value) => "No tienes suficiente \"${value}\"";

  static String m38(value) => "Error al obtener la cuenta\"${value}\" account";

  static String m39(value) =>
      "Mínimo ${value} XRP para la primera transferencia";

  static String m40(count) => "Agregar (${count})";

  static String m41(count) =>
      "${Intl.plural(count, one: '1 token nuevo detectado', other: '${count} nuevos tokens detectados')} — toque para revisar";

  static String m42(symbol, amount) =>
      "Para enviar ${symbol}, esta cartera debe tener al menos ${amount} TON para pagar las comisiones de red. Se devolverán los TON sobrantes.";

  static String m43(value) => "No se agregó ninguna cadena de ${value}";

  static String m44(value) =>
      "${value} tiene transacciones sin finalizar, inténtelo nuevamente más tarde.";

  static String m45(value) => "No se encontró ninguna dirección para ${value}.";

  static String m46(value) => "Saldo insuficiente de ${value}.";

  static String m47(value, value1) =>
      "Cada cuenta XRP debe reservar ${value} XRP (${value1} drops) como mínimo base, el cual no se puede gastar.";

  static String m48(value, value1) =>
      "Por cada objeto que posee la cuenta, se agregan ${value} XRP (${value1} drops) a la reserva.";

  static String m49(value, value1) =>
      "Esta cuenta posee ${value} objetos, lo que significa que se reservan ${value1} XRP adicionales.";

  static String m50(message) => "Error al entrar a la sala\n${message}";

  static String m51(value) => "Patrón incorrecto, quedan ${value} intentos";

  static String m52(value) => "Patrón incorrecto, queda ${value} intento";

  static String m53(value) =>
      "Has configurado correctamente un ${value} y comenzarás a verificar con N42Wallet.";

  static String m54(value) =>
      "¡Únase a mi grupo ${value} en @N42Wallet para ser uno de los primeros mineros de una cadena de Capa 1 y obtenga criptomonedas en su teléfono!";

  static String m55(value, value1) =>
      "¿Está seguro de que desea bloquear ${value} N hasta ${value1} para ejecutar un nodo?";

  static String m56(value) => "Error en la importación::${value}";

  static String m57(value) =>
      "Se requiere un saldo de staking de al menos ${value} para obtener recompensas.";

  static String m58(value, value1) =>
      "${value} N por cada ${value1} bloques minados";

  static String m59(value) => "Debe tener ${value} caracteres";

  static String m60(symbol) => "Importe (${symbol})";

  static String m61(amount, symbol) => "Saldo: ${amount} ${symbol}";

  static String m62(label) =>
      "¿Declarar “${label}” ganador y liquidar? No se puede deshacer.";

  static String m63(n) => "${n} min";

  static String m64(n) => "Resultado ${n}";

  static String m65(label, pct) => "${label} gana (${pct}%)";

  static String m66(shares, avg, after) =>
      "Est. ${shares} part. · prom ${avg}% · después ${after}%";

  static String m67(reason) => "Error al canjear: ${reason}";

  static String m68(label) => "Resultado: ${label}";

  static String m69(n) => "Vender ${n}";

  static String m70(value) => "${value} Saldo insuficiente.";

  static String m71(value) => "${value} entrante...";

  static String m72(value) =>
      "El ${value} intercambiado en la aplicación se distribuirá en breve a tu Wallet y no se puede vender a través de este proceso. Se puede usar para ejecutar un nodo.";

  static String m73(value) => "Máximo ${value} caracteres";

  static String m74(value) => "¡La aplicación ${value} chain ya es compatible!";

  static String m75(value) =>
      "La aplicación ${value} chain ya es compatible, ¿quieres agregarla?";

  static String m76(value) =>
      "¡El enlace de prueba de dirección ${value} falló!";

  static String m77(value) =>
      "El RPC reporta el ID de cadena ${value}, que no coincide con el valor que introdujo.";

  static String m78(address, asset) =>
      "La dirección del destinatario ${address} no ha activado el activo ${asset} y no puede recibirlo.";

  static String m79(spender, token) =>
      "¿Revocar el permiso de ${spender} para gastar tus ${token}? Se enviará una transacción con una comisión de gas.";

  static String m80(action) => "Aprobar ${action}";

  static String m81(name) => "${name} · Visualización del activo";

  static String m82(index) =>
      "Operación #${index}: dirección o importe no válidos";

  static String m83(amount, count) =>
      "Hay ${amount} BTC en otras ${count} direcciones de esta cartera, como direcciones de cambio creadas por otra aplicación. Esta aplicación solo gestiona la primera dirección.";

  static String m84(action) => "Confirmar ${action}";

  static String m85(key) => "Clave pública: ${key}";

  static String m86(count) => "${count} dispositivo(s) encontrado(s)";

  static String m87(name) => "Filtro ${name}";

  static String m88(name, gift) => "${name} envió ${gift}";

  static String m89(reason) => "Error al cargar: ${reason}";

  static String m90(name) => "${name} se unió";

  static String m91(count) => "${count} espectadores";

  static String m92(value) => "Falta la cadena principal de ${value}";

  static String m93(time) => "Cierra en ${time}";

  static String m94(shares) => "En posesión: ${shares}";

  static String m95(amount, symbol) => "Volumen ${amount} ${symbol}";

  static String m96(name) => "¿Quitar ${name}?";

  static String m97(host) =>
      "Nombre de host RPC internacionalizado: ${host}\\nEste nombre puede parecerse al de otro servicio. Verifica por tu cuenta el nombre de host ASCII.";

  static String m98(amount, symbol, protocol) =>
      "¿Hacer staking de ${amount} ${symbol} con ${protocol}? Se enviará una transacción en cadena desde tu monedero.";

  static String m99(name, decimals) => "${name} · ${decimals} decimales";

  static String m100(asset, contract, address) =>
      "El activo ${asset} (${contract}) no ha sido añadido a la cuenta ${address}.";

  static String m101(imported, skipped) =>
      "Carteras importadas: ${imported}. Ommitidas: ${skipped}.";

  static String m102(value) => "Saldo: ${value}";

  static String m103(value) => "Tarifa base: ${value} Gwei";

  static String m104(value) =>
      "Portapapeles se borra automáticamente en ${value}s";

  static String m105(value) => "Fila ${value}: campos faltantes";

  static String m106(value) => "${value}d";

  static String m107(value) => "Conectado a ${value}";

  static String m108(value) => "Gas: ${value}";

  static String m109(value) => "${value}h";

  static String m110(value) => "Destinatarios válidos importados (${value})";

  static String m111(quote, base) => "Precio límite (${quote} por ${base})";

  static String m112(value) => "Límite ${value}";

  static String m113(value) => "Mercados (${value})";

  static String m114(value) => "Saldo mínimo: ${value}";

  static String m115(value) => "Órdenes (${value})";

  static String m116(value) => "Posiciones (${value})";

  static String m117(value) => "Destinatarios: ${value}";

  static String m118(value) => "Token encontrado: ${value}";

  static String m119(value) => "Token: ${value}";

  static String m120(value) => "Transacción: ${value}";

  static String m121(valid, issues) =>
      "Válidos: ${valid}. Problemas: ${issues}.";

  static String m122(value) => "… y ${value} más problemas";

  static String m123(volume, interest) =>
      "Vol.: ${volume} · Interés abierto: ${interest}";

  static String m124(value) => "Cartera ${value}";

  static String m125(value) => "Actualizado hace ${value}h";

  static String m126(value) => "Actualizado hace ${value}m";

  static String m127(number) => "Bloque n.º ${number}";

  static String m128(index) => "Dispositivo ${index}";

  static String m129(value) => "${value} ms";

  static String m130(count) => "${count} transacciones";

  static String m131(value) => "0~${value} caracteres";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "Edit": MessageLookupByLibrary.simpleMessage("Editar"),
    "Verification": MessageLookupByLibrary.simpleMessage("Verificación"),
    "address_Information": MessageLookupByLibrary.simpleMessage(
      "Información de dirección",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copiado exitosamente"),
    "copyAddress": MessageLookupByLibrary.simpleMessage("Copiar dirección"),
    "descO": MessageLookupByLibrary.simpleMessage("Descripción (Opcional)"),
    "device_login_change_password": MessageLookupByLibrary.simpleMessage(
      "Cambiar contraseña",
    ),
    "device_login_dismiss": MessageLookupByLibrary.simpleMessage("Entendido"),
    "device_login_message": m0,
    "device_login_title": MessageLookupByLibrary.simpleMessage(
      "Nuevo inicio de sesión",
    ),
    "falcon_alternate": MessageLookupByLibrary.simpleMessage(
      "Verifique con otro servidor RPC.",
    ),
    "falcon_broadcast": MessageLookupByLibrary.simpleMessage(
      "Transmitir transferencia firmada",
    ),
    "falcon_challenge": MessageLookupByLibrary.simpleMessage(
      "Nuevo desafío (5 min)",
    ),
    "falcon_check_network": MessageLookupByLibrary.simpleMessage(
      "Comprobar compatibilidad de red",
    ),
    "falcon_consumed": MessageLookupByLibrary.simpleMessage(
      "Nonce usado. Registro eliminado. Verifique el pago antes de repetirlo.",
    ),
    "falcon_invalid": MessageLookupByLibrary.simpleMessage(
      "Prueba o firma no válida o caducada",
    ),
    "falcon_limits": MessageLookupByLibrary.simpleMessage(
      "Solo N42 con Falcon activo. Puede perder fondos en otras redes. Sin personal_sign, EIP-712 ni permit.",
    ),
    "falcon_proof": MessageLookupByLibrary.simpleMessage("Prueba de dirección"),
    "falcon_replay": MessageLookupByLibrary.simpleMessage(
      "Reenviar la misma transacción firmada",
    ),
    "falcon_sign_challenge": MessageLookupByLibrary.simpleMessage(
      "Firmar desafío",
    ),
    "falcon_verified": MessageLookupByLibrary.simpleMessage("Firma verificada"),
    "falcon_verify_proof": MessageLookupByLibrary.simpleMessage(
      "Verificar prueba de dirección",
    ),
    "falcon_verify_transfer": MessageLookupByLibrary.simpleMessage(
      "Verificar transferencia firmada",
    ),
    "file": MessageLookupByLibrary.simpleMessage("Archivo"),
    "g_a11y_add_path": MessageLookupByLibrary.simpleMessage(
      "Añadir ruta de derivación",
    ),
    "g_a11y_clear": MessageLookupByLibrary.simpleMessage("Borrar"),
    "g_a11y_clear_search": MessageLookupByLibrary.simpleMessage(
      "Borrar búsqueda",
    ),
    "g_a11y_clear_text": MessageLookupByLibrary.simpleMessage("Borrar texto"),
    "g_a11y_close": MessageLookupByLibrary.simpleMessage("Cerrar"),
    "g_a11y_export_key": MessageLookupByLibrary.simpleMessage("Exportar clave"),
    "g_a11y_flashlight": MessageLookupByLibrary.simpleMessage("Linterna"),
    "g_a11y_forward": MessageLookupByLibrary.simpleMessage("Adelante"),
    "g_a11y_group_by_collection": MessageLookupByLibrary.simpleMessage(
      "Agrupar por colección",
    ),
    "g_a11y_hide_password": MessageLookupByLibrary.simpleMessage(
      "Ocultar contraseña",
    ),
    "g_a11y_new_tab": MessageLookupByLibrary.simpleMessage("Nueva pestaña"),
    "g_a11y_previous": MessageLookupByLibrary.simpleMessage("Anterior"),
    "g_a11y_reverse_tokens": MessageLookupByLibrary.simpleMessage(
      "Invertir tokens",
    ),
    "g_a11y_scroll_to_bottom": MessageLookupByLibrary.simpleMessage(
      "Desplazarse abajo",
    ),
    "g_a11y_scroll_to_top": MessageLookupByLibrary.simpleMessage(
      "Desplazarse arriba",
    ),
    "g_a11y_show_password": MessageLookupByLibrary.simpleMessage(
      "Mostrar contraseña",
    ),
    "g_a11y_stop": MessageLookupByLibrary.simpleMessage("Detener"),
    "g_a11y_swap_direction": MessageLookupByLibrary.simpleMessage(
      "Invertir dirección",
    ),
    "g_a11y_tabs": MessageLookupByLibrary.simpleMessage("Pestañas"),
    "g_aggregate_cached_balance": MessageLookupByLibrary.simpleMessage(
      "Saldo guardado · falló la actualización",
    ),
    "g_aggregate_known_balance": MessageLookupByLibrary.simpleMessage(
      "Saldo conocido",
    ),
    "g_aggregate_mainnet_note": MessageLookupByLibrary.simpleMessage(
      "Solo saldos de mainnet. Las consultas de red fallidas o faltantes no se cuentan como cero.",
    ),
    "g_aggregate_network_balances": MessageLookupByLibrary.simpleMessage(
      "Saldos por red",
    ),
    "g_aggregate_no_mainnet": MessageLookupByLibrary.simpleMessage(
      "No hay cuenta principal activa para esta red",
    ),
    "g_aggregate_not_loaded": MessageLookupByLibrary.simpleMessage(
      "Saldo no cargado",
    ),
    "g_aggregate_open_network": MessageLookupByLibrary.simpleMessage(
      "Abrir red",
    ),
    "g_aggregate_unavailable": MessageLookupByLibrary.simpleMessage(
      "Este activo ya no está disponible en la cartera seleccionada. Vuelva a la cartera para elegir un activo.",
    ),
    "g_alert_above": MessageLookupByLibrary.simpleMessage("Va arriba ↑"),
    "g_alert_below": MessageLookupByLibrary.simpleMessage("Cae por debajo ↓"),
    "g_alert_current_price": m1,
    "g_alert_direction": MessageLookupByLibrary.simpleMessage(
      "Avisarme cuando el precio",
    ),
    "g_alert_enable": MessageLookupByLibrary.simpleMessage(
      "Habilitar esta alerta",
    ),
    "g_alert_invalid_price": MessageLookupByLibrary.simpleMessage(
      "Por favor introduce un precio válido mayor que 0",
    ),
    "g_alert_remove": MessageLookupByLibrary.simpleMessage("Quitar"),
    "g_alert_set": MessageLookupByLibrary.simpleMessage("Establecer alerta"),
    "g_alert_target_price": MessageLookupByLibrary.simpleMessage(
      "Precio objetivo (USD)",
    ),
    "g_alert_title": m2,
    "g_alert_update": MessageLookupByLibrary.simpleMessage(
      "Alerta de actualización",
    ),
    "g_app_share_key_1": MessageLookupByLibrary.simpleMessage(
      "Los tokens solo se pueden enviar dentro de la misma red. El envío desde otras redes puede provocar pérdidas.",
    ),
    "g_app_share_key_2": MessageLookupByLibrary.simpleMessage(
      "Escanear para recibir",
    ),
    "g_audit_aa_history_external": MessageLookupByLibrary.simpleMessage(
      "Abrir el explorador de bloques para ver la actividad en cadena de esta cuenta inteligente.",
    ),
    "g_audit_about_desc": MessageLookupByLibrary.simpleMessage(
      "Versión, sitio web y soporte",
    ),
    "g_audit_activity_error": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar el historial de transacciones.",
    ),
    "g_audit_activity_local": MessageLookupByLibrary.simpleMessage(
      "Historial de transacciones locales en todas tus carteras. Abre un activo para sincronizar su actividad más reciente.",
    ),
    "g_audit_all": MessageLookupByLibrary.simpleMessage("Todos"),
    "g_audit_approval_spender": MessageLookupByLibrary.simpleMessage(
      "Permiso de gasto para",
    ),
    "g_audit_approval_token": MessageLookupByLibrary.simpleMessage(
      "Contrato de token",
    ),
    "g_audit_batch": MessageLookupByLibrary.simpleMessage(
      "Transferencia por lotes",
    ),
    "g_audit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Enviar a múltiples destinatarios o importar un archivo CSV",
    ),
    "g_audit_biometrics": MessageLookupByLibrary.simpleMessage(
      "Autenticación biométrica",
    ),
    "g_audit_biometrics_desc": MessageLookupByLibrary.simpleMessage(
      "Configuración de Face ID / huella digital",
    ),
    "g_audit_connections_desc": MessageLookupByLibrary.simpleMessage(
      "Gestionar sesiones; desconectar no revoca los permisos de tokens.",
    ),
    "g_audit_currency": MessageLookupByLibrary.simpleMessage(
      "Moneda de visualización",
    ),
    "g_audit_currency_usd": MessageLookupByLibrary.simpleMessage(
      "Los valores del portafolio se muestran actualmente en dólares estadounidenses.",
    ),
    "g_audit_defi_error": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar las posiciones DeFi. Toca para reintentar.",
    ),
    "g_audit_defi_loading": MessageLookupByLibrary.simpleMessage(
      "Cargando posiciones DeFi...",
    ),
    "g_audit_defi_positions": MessageLookupByLibrary.simpleMessage(
      "Posiciones DeFi",
    ),
    "g_audit_display_language": MessageLookupByLibrary.simpleMessage(
      "Idioma de visualización de la aplicación",
    ),
    "g_audit_encrypted_backup": MessageLookupByLibrary.simpleMessage(
      "Exportar una copia de seguridad cifrada de la cartera",
    ),
    "g_audit_funding": MessageLookupByLibrary.simpleMessage(
      "Tasa de financiamiento actual",
    ),
    "g_audit_gas": MessageLookupByLibrary.simpleMessage("Seguimiento de gas"),
    "g_audit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Comisiones de red y alertas de precios",
    ),
    "g_audit_hardware": MessageLookupByLibrary.simpleMessage(
      "Cartera de hardware",
    ),
    "g_audit_load_more": MessageLookupByLibrary.simpleMessage("Cargar más"),
    "g_audit_mainnet": MessageLookupByLibrary.simpleMessage("Red principal"),
    "g_audit_manage_settings": MessageLookupByLibrary.simpleMessage(
      "Gestiona tu cartera y preferencias",
    ),
    "g_audit_manage_wallets": MessageLookupByLibrary.simpleMessage(
      "Crear, importar y gestionar carteras",
    ),
    "g_audit_mark_price": MessageLookupByLibrary.simpleMessage(
      "Precio de marcado",
    ),
    "g_audit_max_leverage": MessageLookupByLibrary.simpleMessage(
      "Leverage máximo",
    ),
    "g_audit_network_desc": MessageLookupByLibrary.simpleMessage(
      "Gestionar redes y puntos finales RPC",
    ),
    "g_audit_open_interest": MessageLookupByLibrary.simpleMessage(
      "Interés abierto",
    ),
    "g_audit_oracle_price": MessageLookupByLibrary.simpleMessage(
      "Precio de oráculo",
    ),
    "g_audit_protect_wallet": MessageLookupByLibrary.simpleMessage(
      "Autenticación y protección de cartera",
    ),
    "g_audit_quote_changed": MessageLookupByLibrary.simpleMessage(
      "La oferta de precio de intercambio cambió o expiró. Revise la última oferta de precio de intercambio antes de confirmar.",
    ),
    "g_audit_rate": MessageLookupByLibrary.simpleMessage("Calificar N42"),
    "g_audit_rate_desc": MessageLookupByLibrary.simpleMessage(
      "Abrir la tienda de aplicaciones",
    ),
    "g_audit_saved_addresses": MessageLookupByLibrary.simpleMessage(
      "Direcciones de destinatario guardadas",
    ),
    "g_audit_show_less": MessageLookupByLibrary.simpleMessage("Mostrar menos"),
    "g_audit_testnet": MessageLookupByLibrary.simpleMessage("Red de prueba"),
    "g_audit_theme_desc": MessageLookupByLibrary.simpleMessage(
      "Apariencia y modo de visualización",
    ),
    "g_audit_volume": MessageLookupByLibrary.simpleMessage("Volumen 24h (USD)"),
    "g_audit_wallet_management": MessageLookupByLibrary.simpleMessage(
      "Gestión de carteras",
    ),
    "g_browser_auto_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Conectar automáticamente solo DApps verificadas. Cada firma requiere confirmación.",
    ),
    "g_browser_clear_data_desc": MessageLookupByLibrary.simpleMessage(
      "Elige qué datos del navegador borrar",
    ),
    "g_browser_clear_data_title": MessageLookupByLibrary.simpleMessage(
      "Borrar datos de navegación",
    ),
    "g_browser_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Revisar y revocar el acceso de los sitios",
    ),
    "g_browser_connections_section": MessageLookupByLibrary.simpleMessage(
      "Conexiones y seguridad",
    ),
    "g_browser_data_cache": MessageLookupByLibrary.simpleMessage(
      "Archivos en caché",
    ),
    "g_browser_data_cookies": MessageLookupByLibrary.simpleMessage(
      "Cookies y almacenamiento de sitios",
    ),
    "g_browser_data_search_history": MessageLookupByLibrary.simpleMessage(
      "Historial de búsquedas",
    ),
    "g_browser_in_browser_sites": MessageLookupByLibrary.simpleMessage(
      "Sitios del navegador",
    ),
    "g_browser_key1": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa la URL",
    ),
    "g_browser_key10": MessageLookupByLibrary.simpleMessage(
      "Ingresa una descripción",
    ),
    "g_browser_key11": MessageLookupByLibrary.simpleMessage("Navegador"),
    "g_browser_key12": MessageLookupByLibrary.simpleMessage(
      "Borrar caché del navegador",
    ),
    "g_browser_key13": MessageLookupByLibrary.simpleMessage(
      "Conectar DApp automáticamente",
    ),
    "g_browser_key16": MessageLookupByLibrary.simpleMessage("Cerrar todo"),
    "g_browser_key17": MessageLookupByLibrary.simpleMessage("Hecho"),
    "g_browser_key18": MessageLookupByLibrary.simpleMessage("Historial"),
    "g_browser_key19": MessageLookupByLibrary.simpleMessage(
      "Borrar todo el historial",
    ),
    "g_browser_key20": MessageLookupByLibrary.simpleMessage(
      "¿Borrar todo el historial de navegación?",
    ),
    "g_browser_key21": MessageLookupByLibrary.simpleMessage(
      "Historial borrado",
    ),
    "g_browser_key22": MessageLookupByLibrary.simpleMessage("Hoy"),
    "g_browser_key23": MessageLookupByLibrary.simpleMessage("Ayer"),
    "g_browser_key24": MessageLookupByLibrary.simpleMessage("Descubrir DApps"),
    "g_browser_key25": MessageLookupByLibrary.simpleMessage("populares"),
    "g_browser_key26": MessageLookupByLibrary.simpleMessage("DEX"),
    "g_browser_key27": MessageLookupByLibrary.simpleMessage("DeFi"),
    "g_browser_key28": MessageLookupByLibrary.simpleMessage("NFT"),
    "g_browser_key29": MessageLookupByLibrary.simpleMessage("puente"),
    "g_browser_key3": MessageLookupByLibrary.simpleMessage("Marcadores"),
    "g_browser_key30": MessageLookupByLibrary.simpleMessage("Herramientas"),
    "g_browser_key4": MessageLookupByLibrary.simpleMessage(
      "Aún no se han agregado marcadores",
    ),
    "g_browser_key5": MessageLookupByLibrary.simpleMessage("xMarcador"),
    "g_browser_key6": MessageLookupByLibrary.simpleMessage("Nombre"),
    "g_browser_key7": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa el nombre",
    ),
    "g_browser_key8": MessageLookupByLibrary.simpleMessage("URL"),
    "g_browser_key9": MessageLookupByLibrary.simpleMessage("Descripción"),
    "g_browser_no_connections": MessageLookupByLibrary.simpleMessage(
      "No hay DApps conectadas",
    ),
    "g_browser_privacy_section": MessageLookupByLibrary.simpleMessage(
      "Privacidad y datos",
    ),
    "g_browser_revoke_all_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Revocar el acceso de todos los sitios conectados en el navegador?",
    ),
    "g_browser_revoke_origin_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Revocar el acceso de este sitio? Tendrá que volver a pedir permiso para ver la dirección de tu cartera.",
    ),
    "g_browser_select_data_hint": MessageLookupByLibrary.simpleMessage(
      "Selecciona al menos un elemento para borrar",
    ),
    "g_chat_key_50": MessageLookupByLibrary.simpleMessage("De acuerdo "),
    "g_chat_key_67": MessageLookupByLibrary.simpleMessage(
      "El mensaje ha sido eliminado",
    ),
    "g_coin_key_1": MessageLookupByLibrary.simpleMessage("Transacciones"),
    "g_connect_key1": MessageLookupByLibrary.simpleMessage("Conectar"),
    "g_connect_key11": MessageLookupByLibrary.simpleMessage(
      "Redes disponibles",
    ),
    "g_connect_key12": MessageLookupByLibrary.simpleMessage("Signo de mensaje"),
    "g_connect_key13": MessageLookupByLibrary.simpleMessage("Conectando"),
    "g_connect_key14": MessageLookupByLibrary.simpleMessage(
      "Se está emparejando, por favor espere.",
    ),
    "g_connect_key2": MessageLookupByLibrary.simpleMessage("Desconectar"),
    "g_connect_key3": MessageLookupByLibrary.simpleMessage("Rechazar"),
    "g_dapp_security_blocked": MessageLookupByLibrary.simpleMessage(
      "Bloqueado",
    ),
    "g_dapp_security_caution": MessageLookupByLibrary.simpleMessage(
      "Precaución",
    ),
    "g_dapp_security_safe": MessageLookupByLibrary.simpleMessage("Seguro"),
    "g_dapp_security_verified": MessageLookupByLibrary.simpleMessage(
      "Verificado",
    ),
    "g_dex_account_unavailable": MessageLookupByLibrary.simpleMessage(
      "Seleccione una cartera principal con fondos disponibles para esta red. Las cuentas de solo visualización no pueden firmar intercambios.",
    ),
    "g_dex_execution_invalid": MessageLookupByLibrary.simpleMessage(
      "Los parámetros de la transacción son inválidos o la ejecución falló. Actualice la oferta de precio de intercambio y vuelva a intentarlo.",
    ),
    "g_dex_history_record_failed": MessageLookupByLibrary.simpleMessage(
      "El intercambio se envió, pero no se pudo actualizar el historial. No lo envíe de nuevo.",
    ),
    "g_dex_smart_account_fees": MessageLookupByLibrary.simpleMessage(
      "Las tarifas de red se pagan desde esta cuenta inteligente.",
    ),
    "g_dex_spending_account": MessageLookupByLibrary.simpleMessage(
      "Cuenta de gasto",
    ),
    "g_dex_use_smart_account": MessageLookupByLibrary.simpleMessage(
      "Usar cuenta inteligente",
    ),
    "g_drawer_chat_id": MessageLookupByLibrary.simpleMessage("ID de chat"),
    "g_drawer_chat_invite_hint": MessageLookupByLibrary.simpleMessage(
      "Comparte tu ID de chat para que tus amigos te encuentren.",
    ),
    "g_email_resend": MessageLookupByLibrary.simpleMessage("Reenviar código"),
    "g_email_resend_countdown": m3,
    "g_face_1": MessageLookupByLibrary.simpleMessage(
      "Consejos para el escaneo biométrico",
    ),
    "g_face_10": MessageLookupByLibrary.simpleMessage(
      "Escanea tu huella digital o tu rostro para autenticación.",
    ),
    "g_face_3": MessageLookupByLibrary.simpleMessage("Consejos"),
    "g_face_5": MessageLookupByLibrary.simpleMessage("Para configurar"),
    "g_face_7": MessageLookupByLibrary.simpleMessage(
      "Escanea tu rostro o huella digital para continuar.",
    ),
    "g_face_8": MessageLookupByLibrary.simpleMessage("Regresar"),
    "g_google_auth_key1": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator",
    ),
    "g_google_auth_key2": MessageLookupByLibrary.simpleMessage(
      "Escanea el código QR con la aplicación Google Authenticator",
    ),
    "g_google_auth_key3": MessageLookupByLibrary.simpleMessage(
      "O introduce la clave manualmente:",
    ),
    "g_google_auth_key4": MessageLookupByLibrary.simpleMessage(
      "Introduce el código de verificación de 6 dígitos",
    ),
    "g_google_auth_key5": MessageLookupByLibrary.simpleMessage(
      "Se requiere Google Authenticator para confirmar cada transferencia.",
    ),
    "g_google_auth_key6": MessageLookupByLibrary.simpleMessage(
      "Código incorrecto, inténtalo de nuevo",
    ),
    "g_google_auth_key7": MessageLookupByLibrary.simpleMessage(
      "Google Authenticator no configurado",
    ),
    "g_google_auth_key8": MessageLookupByLibrary.simpleMessage(
      "Vinculación exitosa",
    ),
    "g_history_clear_dates": MessageLookupByLibrary.simpleMessage(
      "Borrar fechas",
    ),
    "g_history_export_all": MessageLookupByLibrary.simpleMessage(
      "Exportar registros locales coincidentes (CSV)",
    ),
    "g_history_export_error": MessageLookupByLibrary.simpleMessage(
      "No se pudo exportar el historial de transacciones. Inténtelo de nuevo.",
    ),
    "g_history_local_scope": MessageLookupByLibrary.simpleMessage(
      "Los filtros y la exportación CSV incluyen todos los registros coincidentes guardados en este dispositivo. Abra el activo para sincronizar actividades recientes en la cadena.",
    ),
    "g_home_key1": MessageLookupByLibrary.simpleMessage("Perfil"),
    "g_home_key2": MessageLookupByLibrary.simpleMessage("Noticias"),
    "g_home_key3": MessageLookupByLibrary.simpleMessage("Verificación"),
    "g_home_key9": MessageLookupByLibrary.simpleMessage("Invitar a un amigo"),
    "g_home_market": MessageLookupByLibrary.simpleMessage("Mercados"),
    "g_iap_cancelled": MessageLookupByLibrary.simpleMessage("Cancelado"),
    "g_iap_check_network": MessageLookupByLibrary.simpleMessage(
      "Comprueba tu conexión de red e inténtalo de nuevo",
    ),
    "g_iap_failed": m4,
    "g_iap_no_products": MessageLookupByLibrary.simpleMessage(
      "No hay productos disponibles",
    ),
    "g_iap_purchased": m5,
    "g_iap_restore": MessageLookupByLibrary.simpleMessage("Restaurar compras"),
    "g_iap_restored": m6,
    "g_iap_restoring": MessageLookupByLibrary.simpleMessage(
      "Restaurando compras…",
    ),
    "g_iap_retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "g_iap_store_unavailable": MessageLookupByLibrary.simpleMessage(
      "Tienda no disponible",
    ),
    "g_iap_title": MessageLookupByLibrary.simpleMessage("Comprar"),
    "g_key_1": MessageLookupByLibrary.simpleMessage("¡Error al eliminar!"),
    "g_key_101": MessageLookupByLibrary.simpleMessage("Límite de gas"),
    "g_key_105": MessageLookupByLibrary.simpleMessage("No más"),
    "g_key_106": MessageLookupByLibrary.simpleMessage("Cargando "),
    "g_key_108": MessageLookupByLibrary.simpleMessage("Libreta de Direcciones"),
    "g_key_11": MessageLookupByLibrary.simpleMessage("Importar wallet"),
    "g_key_110": MessageLookupByLibrary.simpleMessage("Administrar"),
    "g_key_112": MessageLookupByLibrary.simpleMessage("Nueva Dirección"),
    "g_key_113": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "g_key_115": MessageLookupByLibrary.simpleMessage("Guardar"),
    "g_key_119": MessageLookupByLibrary.simpleMessage("Copiar"),
    "g_key_12": MessageLookupByLibrary.simpleMessage("Crear/Importar wallet"),
    "g_key_126": MessageLookupByLibrary.simpleMessage("Tema"),
    "g_key_127": MessageLookupByLibrary.simpleMessage("Sistema"),
    "g_key_128": MessageLookupByLibrary.simpleMessage("Luz"),
    "g_key_129": MessageLookupByLibrary.simpleMessage("Oscuridad"),
    "g_key_13": MessageLookupByLibrary.simpleMessage("Lista de billeteras"),
    "g_key_132": MessageLookupByLibrary.simpleMessage("Sin datos"),
    "g_key_134": MessageLookupByLibrary.simpleMessage("Cantidad no válida"),
    "g_key_135": m7,
    "g_key_14": MessageLookupByLibrary.simpleMessage("Monedero principal"),
    "g_key_140": MessageLookupByLibrary.simpleMessage(
      "Transacción realizada con éxito",
    ),
    "g_key_146": MessageLookupByLibrary.simpleMessage("Contraseña Incorrecta"),
    "g_key_147": MessageLookupByLibrary.simpleMessage("Red de prueba"),
    "g_key_148": MessageLookupByLibrary.simpleMessage("Red principal"),
    "g_key_149": MessageLookupByLibrary.simpleMessage("Idioma del sistema"),
    "g_key_15": MessageLookupByLibrary.simpleMessage(
      "Establecer como billetera principal",
    ),
    "g_key_155": MessageLookupByLibrary.simpleMessage("Dirección de la Wallet"),
    "g_key_156": MessageLookupByLibrary.simpleMessage(
      "Escanear para copiar la dirección",
    ),
    "g_key_159": MessageLookupByLibrary.simpleMessage("Agregar"),
    "g_key_16": MessageLookupByLibrary.simpleMessage(
      "Seleccionar billetera de verificación",
    ),
    "g_key_163": MessageLookupByLibrary.simpleMessage("Símbolo"),
    "g_key_166": MessageLookupByLibrary.simpleMessage("Pegar"),
    "g_key_17": MessageLookupByLibrary.simpleMessage("Elija Cadena"),
    "g_key_175": MessageLookupByLibrary.simpleMessage("La transacción falló"),
    "g_key_179": MessageLookupByLibrary.simpleMessage(
      "Esta es la dirección de la Wallet",
    ),
    "g_key_181": MessageLookupByLibrary.simpleMessage("Otro"),
    "g_key_185": MessageLookupByLibrary.simpleMessage("Guardado exitosamente"),
    "g_key_191": MessageLookupByLibrary.simpleMessage("Éxito"),
    "g_key_192": MessageLookupByLibrary.simpleMessage(
      "¿Estás seguro de que deseas eliminar la Wallet?",
    ),
    "g_key_193": MessageLookupByLibrary.simpleMessage("Activo"),
    "g_key_195": MessageLookupByLibrary.simpleMessage(
      "Sin permiso para acceder a la cámara.",
    ),
    "g_key_196": MessageLookupByLibrary.simpleMessage("Explorador"),
    "g_key_197": MessageLookupByLibrary.simpleMessage("Máximo"),
    "g_key_198": MessageLookupByLibrary.simpleMessage("Activos"),
    "g_key_2": MessageLookupByLibrary.simpleMessage(
      "¡El libro mayor está vacío!",
    ),
    "g_key_202": MessageLookupByLibrary.simpleMessage(
      "Resumen de la transacción",
    ),
    "g_key_203": MessageLookupByLibrary.simpleMessage(
      "Error de enlace, escanee el código QR de nuevo, por favor. ",
    ),
    "g_key_206": MessageLookupByLibrary.simpleMessage("Editar contraseña"),
    "g_key_207": MessageLookupByLibrary.simpleMessage("Contraseña anterior"),
    "g_key_208": MessageLookupByLibrary.simpleMessage(
      "Sincronizando saldos...",
    ),
    "g_key_209": MessageLookupByLibrary.simpleMessage("Clave privada"),
    "g_key_21": MessageLookupByLibrary.simpleMessage(
      "Ingrese la contraseña de la Wallet.",
    ),
    "g_key_210": MessageLookupByLibrary.simpleMessage("Error de clave privada"),
    "g_key_213": MessageLookupByLibrary.simpleMessage(
      "Información del mercado",
    ),
    "g_key_214": m8,
    "g_key_25": MessageLookupByLibrary.simpleMessage(
      "La contraseña no coincide.",
    ),
    "g_key_29": MessageLookupByLibrary.simpleMessage("Saldo"),
    "g_key_3": MessageLookupByLibrary.simpleMessage("¡Error al agregar!"),
    "g_key_33": MessageLookupByLibrary.simpleMessage("Recibir"),
    "g_key_37": MessageLookupByLibrary.simpleMessage("Transferir"),
    "g_key_38": MessageLookupByLibrary.simpleMessage("Para"),
    "g_key_4": MessageLookupByLibrary.simpleMessage("Escanear código QR"),
    "g_key_41": MessageLookupByLibrary.simpleMessage(
      "Ingrese la dirección de la Wallet",
    ),
    "g_key_43": MessageLookupByLibrary.simpleMessage("Saldo disponible"),
    "g_key_44": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "g_key_46": m9,
    "g_key_47": MessageLookupByLibrary.simpleMessage("Fondos insuficientes"),
    "g_key_48": MessageLookupByLibrary.simpleMessage("Enviar"),
    "g_key_5": MessageLookupByLibrary.simpleMessage("¡Error al cargar!"),
    "g_key_6": MessageLookupByLibrary.simpleMessage("Cartera"),
    "g_key_7": MessageLookupByLibrary.simpleMessage("Privado y Seguro"),
    "g_key_75": MessageLookupByLibrary.simpleMessage("De"),
    "g_key_78": MessageLookupByLibrary.simpleMessage("Confirmar"),
    "g_key_79": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "g_key_9": MessageLookupByLibrary.simpleMessage("Todos los tokens"),
    "g_key_94": MessageLookupByLibrary.simpleMessage("Configuración"),
    "g_key_aa_account_created": MessageLookupByLibrary.simpleMessage(
      "Cuenta creada exitosamente",
    ),
    "g_key_aa_account_details": MessageLookupByLibrary.simpleMessage(
      "Detalles de la cuenta",
    ),
    "g_key_aa_account_name": MessageLookupByLibrary.simpleMessage(
      "Nombre de cuenta",
    ),
    "g_key_aa_account_name_hint": MessageLookupByLibrary.simpleMessage(
      "Introduzca el nombre de la cuenta",
    ),
    "g_key_aa_account_type": MessageLookupByLibrary.simpleMessage(
      "Tipo de cuenta",
    ),
    "g_key_aa_active": MessageLookupByLibrary.simpleMessage("Activo"),
    "g_key_aa_add_first_operation": MessageLookupByLibrary.simpleMessage(
      "Añade tu primera operación",
    ),
    "g_key_aa_add_operation": MessageLookupByLibrary.simpleMessage(
      "Agregar operación",
    ),
    "g_key_aa_address_calculating": MessageLookupByLibrary.simpleMessage(
      "Calculando dirección...",
    ),
    "g_key_aa_address_error": MessageLookupByLibrary.simpleMessage(
      "Error al calcular la dirección. Por favor, inténtelo de nuevo.",
    ),
    "g_key_aa_approve": MessageLookupByLibrary.simpleMessage("Aprobar"),
    "g_key_aa_batch": MessageLookupByLibrary.simpleMessage("lote"),
    "g_key_aa_batch_atomic": MessageLookupByLibrary.simpleMessage(
      "Ejecución atómica",
    ),
    "g_key_aa_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Ejecutar múltiples operaciones a la vez",
    ),
    "g_key_aa_batch_description": MessageLookupByLibrary.simpleMessage(
      "Envía múltiples transacciones en una sola operación",
    ),
    "g_key_aa_batch_failed": MessageLookupByLibrary.simpleMessage(
      "La ejecución por lotes falló",
    ),
    "g_key_aa_batch_no_templates": MessageLookupByLibrary.simpleMessage(
      "No hay plantillas guardadas",
    ),
    "g_key_aa_batch_operations": MessageLookupByLibrary.simpleMessage(
      "Operaciones por lotes",
    ),
    "g_key_aa_batch_save_gas": MessageLookupByLibrary.simpleMessage(
      "Ahorre gasolina",
    ),
    "g_key_aa_batch_save_template": MessageLookupByLibrary.simpleMessage(
      "Guardar como plantilla",
    ),
    "g_key_aa_batch_submitting": MessageLookupByLibrary.simpleMessage(
      "Enviando...",
    ),
    "g_key_aa_batch_success": MessageLookupByLibrary.simpleMessage(
      "Lote enviado exitosamente",
    ),
    "g_key_aa_batch_template_load": MessageLookupByLibrary.simpleMessage(
      "Cargar plantilla",
    ),
    "g_key_aa_batch_template_name": MessageLookupByLibrary.simpleMessage(
      "Nombre de la plantilla",
    ),
    "g_key_aa_batch_template_name_hint": MessageLookupByLibrary.simpleMessage(
      "Introduzca el nombre de la plantilla",
    ),
    "g_key_aa_batch_template_saved": MessageLookupByLibrary.simpleMessage(
      "Plantilla guardada",
    ),
    "g_key_aa_batch_templates": MessageLookupByLibrary.simpleMessage(
      "Plantillas",
    ),
    "g_key_aa_batch_transaction": MessageLookupByLibrary.simpleMessage(
      "Transacción por lotes",
    ),
    "g_key_aa_benefit_batch_desc": MessageLookupByLibrary.simpleMessage(
      "Apruebe e intercambie en una sola transacción: no más confirmaciones de dos pasos",
    ),
    "g_key_aa_benefit_batch_title": MessageLookupByLibrary.simpleMessage(
      "Acciones por lotes con un clic",
    ),
    "g_key_aa_benefit_gas_desc": MessageLookupByLibrary.simpleMessage(
      "Patrocine transacciones o pague tarifas con tokens ERC-20 en lugar de ETH",
    ),
    "g_key_aa_benefit_gas_title": MessageLookupByLibrary.simpleMessage(
      "Pague gasolina con cualquier token",
    ),
    "g_key_aa_benefit_recovery_desc": MessageLookupByLibrary.simpleMessage(
      "Recupere el acceso a través de contactos de confianza si pierde su clave privada",
    ),
    "g_key_aa_benefit_recovery_title": MessageLookupByLibrary.simpleMessage(
      "Recuperación Social",
    ),
    "g_key_aa_biconomy_desc": MessageLookupByLibrary.simpleMessage(
      "Cuenta inteligente ERC-7579 modular con soporte para transacciones sin gas",
    ),
    "g_key_aa_by": MessageLookupByLibrary.simpleMessage("por"),
    "g_key_aa_chain": MessageLookupByLibrary.simpleMessage("cadena"),
    "g_key_aa_chain_id": MessageLookupByLibrary.simpleMessage("ID de cadena"),
    "g_key_aa_change": MessageLookupByLibrary.simpleMessage("Cambiar"),
    "g_key_aa_check_status": MessageLookupByLibrary.simpleMessage(
      "Verificar estado",
    ),
    "g_key_aa_coming_soon": MessageLookupByLibrary.simpleMessage(
      "Próximamente",
    ),
    "g_key_aa_counterfactual_note": MessageLookupByLibrary.simpleMessage(
      "Esta es una dirección contrafactual. Se implementará en su primera transacción.",
    ),
    "g_key_aa_create_account": MessageLookupByLibrary.simpleMessage(
      "Crear cuenta inteligente",
    ),
    "g_key_aa_create_first": MessageLookupByLibrary.simpleMessage(
      "Crea tu primera cuenta inteligente",
    ),
    "g_key_aa_create_session": MessageLookupByLibrary.simpleMessage(
      "Crear clave de sesión",
    ),
    "g_key_aa_created": MessageLookupByLibrary.simpleMessage("Creado"),
    "g_key_aa_custom": MessageLookupByLibrary.simpleMessage("personalizado"),
    "g_key_aa_deploy_auto_note": MessageLookupByLibrary.simpleMessage(
      "La cuenta se implementará automáticamente en su primera transacción",
    ),
    "g_key_aa_deployed": MessageLookupByLibrary.simpleMessage("Implementado"),
    "g_key_aa_deploying": MessageLookupByLibrary.simpleMessage(
      "Implementando...",
    ),
    "g_key_aa_deployment_note": MessageLookupByLibrary.simpleMessage(
      "La implementación se producirá automáticamente con su primera transacción.",
    ),
    "g_key_aa_description": MessageLookupByLibrary.simpleMessage(
      "Experimente la próxima generación de cuentas Ethereum con funciones mejoradas",
    ),
    "g_key_aa_details": MessageLookupByLibrary.simpleMessage("Detalles"),
    "g_key_aa_eip7702_desc": MessageLookupByLibrary.simpleMessage(
      "EOA híbrido/Cuenta inteligente: no se necesita implementación",
    ),
    "g_key_aa_error": MessageLookupByLibrary.simpleMessage("error"),
    "g_key_aa_estimated_gas": MessageLookupByLibrary.simpleMessage(
      "Gasolina estimada",
    ),
    "g_key_aa_execute_batch": MessageLookupByLibrary.simpleMessage(
      "Ejecutar lote",
    ),
    "g_key_aa_expired": MessageLookupByLibrary.simpleMessage("Caducado"),
    "g_key_aa_expires": MessageLookupByLibrary.simpleMessage("Vence"),
    "g_key_aa_factory": MessageLookupByLibrary.simpleMessage("Fábrica"),
    "g_key_aa_free": MessageLookupByLibrary.simpleMessage("GRATIS"),
    "g_key_aa_gas_estimate_failed": MessageLookupByLibrary.simpleMessage(
      "La estimación de gas falló, utilizando el valor predeterminado",
    ),
    "g_key_aa_gas_payment": MessageLookupByLibrary.simpleMessage(
      "Pago de gasolina",
    ),
    "g_key_aa_gas_payment_options": MessageLookupByLibrary.simpleMessage(
      "Opciones de pago de gasolina",
    ),
    "g_key_aa_gas_sponsored": MessageLookupByLibrary.simpleMessage(
      "Patrocinado por gasolina",
    ),
    "g_key_aa_gasless": MessageLookupByLibrary.simpleMessage("Sin gas"),
    "g_key_aa_gasless_transactions": MessageLookupByLibrary.simpleMessage(
      "Transacciones sin gas y operaciones por lotes",
    ),
    "g_key_aa_kernel_desc": MessageLookupByLibrary.simpleMessage(
      "Cuenta modular con soporte para complementos de ZeroDev",
    ),
    "g_key_aa_label": MessageLookupByLibrary.simpleMessage("Etiqueta"),
    "g_key_aa_last_activity": MessageLookupByLibrary.simpleMessage(
      "Última actividad",
    ),
    "g_key_aa_my_accounts": MessageLookupByLibrary.simpleMessage(
      "Mis cuentas inteligentes",
    ),
    "g_key_aa_no_accounts": MessageLookupByLibrary.simpleMessage(
      "Aún no hay cuentas inteligentes",
    ),
    "g_key_aa_no_accounts_filter": MessageLookupByLibrary.simpleMessage(
      "Ninguna cuenta coincide con tu filtro",
    ),
    "g_key_aa_no_operations": MessageLookupByLibrary.simpleMessage(
      "No se agregaron operaciones",
    ),
    "g_key_aa_no_session_keys": MessageLookupByLibrary.simpleMessage(
      "Sin claves de sesión",
    ),
    "g_key_aa_not_deployed": MessageLookupByLibrary.simpleMessage(
      "No implementado",
    ),
    "g_key_aa_onboard_step1": MessageLookupByLibrary.simpleMessage(
      "Cree una cuenta inteligente (gratis, no se necesita ETH)",
    ),
    "g_key_aa_onboard_step2": MessageLookupByLibrary.simpleMessage(
      "Financiarlo: reciba cualquier token EVM",
    ),
    "g_key_aa_onboard_step3": MessageLookupByLibrary.simpleMessage(
      "Realice transacciones sin gas con Paymaster",
    ),
    "g_key_aa_operations": MessageLookupByLibrary.simpleMessage("Operaciones"),
    "g_key_aa_owner": MessageLookupByLibrary.simpleMessage("propietario"),
    "g_key_aa_pay_gas_with_token": MessageLookupByLibrary.simpleMessage(
      "Pagar gasolina con token",
    ),
    "g_key_aa_pay_gas_yourself": MessageLookupByLibrary.simpleMessage(
      "Paga gasolina con tu ETH",
    ),
    "g_key_aa_pay_with": MessageLookupByLibrary.simpleMessage("Paga con"),
    "g_key_aa_pay_with_eth": MessageLookupByLibrary.simpleMessage(
      "Paga con ETH",
    ),
    "g_key_aa_paymaster_chains_supported": MessageLookupByLibrary.simpleMessage(
      "cadenas compatibles",
    ),
    "g_key_aa_paymaster_checking": MessageLookupByLibrary.simpleMessage(
      "Verificando disponibilidad...",
    ),
    "g_key_aa_paymaster_coverage": MessageLookupByLibrary.simpleMessage(
      "Cobertura de cadena",
    ),
    "g_key_aa_paymaster_description": MessageLookupByLibrary.simpleMessage(
      "Elija cómo desea pagar las tarifas de transacción de gas",
    ),
    "g_key_aa_paymaster_est_cost": MessageLookupByLibrary.simpleMessage(
      "Costo est.",
    ),
    "g_key_aa_paymaster_load_failed": MessageLookupByLibrary.simpleMessage(
      "Error al cargar opciones de gas",
    ),
    "g_key_aa_paymaster_retry": MessageLookupByLibrary.simpleMessage(
      "Reintentar",
    ),
    "g_key_aa_paymaster_unavailable": MessageLookupByLibrary.simpleMessage(
      "El patrocinio de gas aún no está disponible. Por favor, pague el gas con el saldo de su cuenta.",
    ),
    "g_key_aa_pending": MessageLookupByLibrary.simpleMessage("Pendiente"),
    "g_key_aa_permission": MessageLookupByLibrary.simpleMessage("Permiso"),
    "g_key_aa_preview_address": MessageLookupByLibrary.simpleMessage(
      "Vista previa de dirección",
    ),
    "g_key_aa_ready": MessageLookupByLibrary.simpleMessage("Listo"),
    "g_key_aa_receive_address": MessageLookupByLibrary.simpleMessage(
      "Recibir dirección",
    ),
    "g_key_aa_retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "g_key_aa_revoke": MessageLookupByLibrary.simpleMessage("Revocar"),
    "g_key_aa_revoke_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Está seguro de que desea revocar esta clave de sesión? La DApp autorizada ya no podrá ejecutar transacciones.",
    ),
    "g_key_aa_revoke_session": MessageLookupByLibrary.simpleMessage(
      "Revocar clave de sesión",
    ),
    "g_key_aa_revoked": MessageLookupByLibrary.simpleMessage(
      "Registro local de sesión revocado",
    ),
    "g_key_aa_revoked_status": MessageLookupByLibrary.simpleMessage("Revocado"),
    "g_key_aa_revoking": MessageLookupByLibrary.simpleMessage(
      "Revocando clave de sesión...",
    ),
    "g_key_aa_safe_desc": MessageLookupByLibrary.simpleMessage(
      "Cuenta multifirma con funciones de seguridad avanzadas",
    ),
    "g_key_aa_saved": MessageLookupByLibrary.simpleMessage("salvado"),
    "g_key_aa_select_chain": MessageLookupByLibrary.simpleMessage(
      "Seleccionar cadena",
    ),
    "g_key_aa_select_paymaster": MessageLookupByLibrary.simpleMessage(
      "Seleccione Pagador",
    ),
    "g_key_aa_selected": MessageLookupByLibrary.simpleMessage("Seleccionado"),
    "g_key_aa_send_desc": MessageLookupByLibrary.simpleMessage(
      "Envía tokens usando tu cuenta inteligente",
    ),
    "g_key_aa_send_failed": MessageLookupByLibrary.simpleMessage(
      "La transacción falló",
    ),
    "g_key_aa_session_1d": MessageLookupByLibrary.simpleMessage("1 día"),
    "g_key_aa_session_1h": MessageLookupByLibrary.simpleMessage("1 hora"),
    "g_key_aa_session_30d": MessageLookupByLibrary.simpleMessage("30 días"),
    "g_key_aa_session_7d": MessageLookupByLibrary.simpleMessage("7 días"),
    "g_key_aa_session_amount_hint": MessageLookupByLibrary.simpleMessage(
      "ej. 100.00",
    ),
    "g_key_aa_session_amount_limit": MessageLookupByLibrary.simpleMessage(
      "Monto máximo",
    ),
    "g_key_aa_session_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Entiendo los permisos de esta clave",
    ),
    "g_key_aa_session_contract_can": MessageLookupByLibrary.simpleMessage(
      "Interactuar con contratos DApp aprobados",
    ),
    "g_key_aa_session_create_failed": MessageLookupByLibrary.simpleMessage(
      "Error al crear la clave de sesión",
    ),
    "g_key_aa_session_create_success": MessageLookupByLibrary.simpleMessage(
      "Registro local de sesión guardado",
    ),
    "g_key_aa_session_dapp_hint": MessageLookupByLibrary.simpleMessage(
      "ej. Uniswap, Aave...",
    ),
    "g_key_aa_session_dapp_label": MessageLookupByLibrary.simpleMessage(
      "Etiqueta / Nombre DApp",
    ),
    "g_key_aa_session_details": MessageLookupByLibrary.simpleMessage(
      "Detalles clave de la sesión",
    ),
    "g_key_aa_session_expiry": MessageLookupByLibrary.simpleMessage(
      "Válido por",
    ),
    "g_key_aa_session_full_warning": MessageLookupByLibrary.simpleMessage(
      "Alto riesgo — solo DApps verificadas",
    ),
    "g_key_aa_session_keys": MessageLookupByLibrary.simpleMessage(
      "Claves de sesión",
    ),
    "g_key_aa_session_keys_desc": MessageLookupByLibrary.simpleMessage(
      "Solo registros locales. Los permisos en la cadena no cambian.",
    ),
    "g_key_aa_session_preset_contract": MessageLookupByLibrary.simpleMessage(
      "Acceso DApp",
    ),
    "g_key_aa_session_preset_full": MessageLookupByLibrary.simpleMessage(
      "Control total",
    ),
    "g_key_aa_session_preset_transfer": MessageLookupByLibrary.simpleMessage(
      "Solo enviar",
    ),
    "g_key_aa_session_risk_high": MessageLookupByLibrary.simpleMessage(
      "Riesgo alto",
    ),
    "g_key_aa_session_risk_low": MessageLookupByLibrary.simpleMessage(
      "Riesgo bajo",
    ),
    "g_key_aa_session_risk_medium": MessageLookupByLibrary.simpleMessage(
      "Riesgo medio",
    ),
    "g_key_aa_session_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Revisa los permisos antes de confirmar",
    ),
    "g_key_aa_session_select_preset": MessageLookupByLibrary.simpleMessage(
      "Elegir nivel de permiso",
    ),
    "g_key_aa_session_transfer_can": MessageLookupByLibrary.simpleMessage(
      "Transferir tokens dentro del límite",
    ),
    "g_key_aa_simple_desc": MessageLookupByLibrary.simpleMessage(
      "Cuenta inteligente básica con un único propietario: recomendada para la mayoría de los usuarios",
    ),
    "g_key_aa_smart_accounts": MessageLookupByLibrary.simpleMessage(
      "Cuentas inteligentes",
    ),
    "g_key_aa_smart_wallet": MessageLookupByLibrary.simpleMessage(
      "Cartera inteligente",
    ),
    "g_key_aa_spending_limit": MessageLookupByLibrary.simpleMessage(
      "Límite de gasto",
    ),
    "g_key_aa_sponsored": MessageLookupByLibrary.simpleMessage(
      "Patrocinado (Gratis)",
    ),
    "g_key_aa_title": MessageLookupByLibrary.simpleMessage(
      "Cuenta inteligente",
    ),
    "g_key_aa_total_gas": MessageLookupByLibrary.simpleMessage(
      "Gasolina Total",
    ),
    "g_key_aa_transactions": MessageLookupByLibrary.simpleMessage(
      "Transacciones",
    ),
    "g_key_aa_view_all": MessageLookupByLibrary.simpleMessage("Ver todo"),
    "g_key_address": MessageLookupByLibrary.simpleMessage("Dirección"),
    "g_key_address_1": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa un nombre",
    ),
    "g_key_address_2": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa la dirección",
    ),
    "g_key_address_3": MessageLookupByLibrary.simpleMessage(
      "Por favor seleccione un tipo de moneda",
    ),
    "g_key_address_4": MessageLookupByLibrary.simpleMessage("Editar dirección"),
    "g_key_address_5": MessageLookupByLibrary.simpleMessage(
      "Eliminado exitosamente",
    ),
    "g_key_address_6": MessageLookupByLibrary.simpleMessage("Elegir monedas"),
    "g_key_address_7": MessageLookupByLibrary.simpleMessage("Buscar monedas"),
    "g_key_advanced_features": MessageLookupByLibrary.simpleMessage(
      "Funciones avanzadas",
    ),
    "g_key_airdrop_active": MessageLookupByLibrary.simpleMessage("Activo"),
    "g_key_airdrop_discover": MessageLookupByLibrary.simpleMessage("Descubrir"),
    "g_key_airdrop_distribute": MessageLookupByLibrary.simpleMessage(
      "Distribuir",
    ),
    "g_key_airdrop_expired": MessageLookupByLibrary.simpleMessage("Finalizado"),
    "g_key_airdrop_no_airdrops": MessageLookupByLibrary.simpleMessage(
      "No hay campañas verificadas disponibles",
    ),
    "g_key_airdrop_pending": MessageLookupByLibrary.simpleMessage("Pendiente"),
    "g_key_airdrop_sources": MessageLookupByLibrary.simpleMessage("Fuentes"),
    "g_key_airdrop_sources_hint": MessageLookupByLibrary.simpleMessage(
      "Abre Fuentes para explorar directorios de campañas mantenidos por proveedores.",
    ),
    "g_key_airdrop_thirdparty_warning": MessageLookupByLibrary.simpleMessage(
      "Las campañas de terceros pueden ser maliciosas. Verifica el dominio del proyecto y los detalles de la transacción antes de firmar.",
    ),
    "g_key_airdrop_title": MessageLookupByLibrary.simpleMessage("Airdrops"),
    "g_key_airdrop_upcoming": MessageLookupByLibrary.simpleMessage(
      "Próximamente",
    ),
    "g_key_badge_hot": MessageLookupByLibrary.simpleMessage("CALIENTE"),
    "g_key_badge_live": MessageLookupByLibrary.simpleMessage("EN VIVO"),
    "g_key_batch_add_recipient": MessageLookupByLibrary.simpleMessage(
      "Agregar Destinatario",
    ),
    "g_key_batch_broadcasting": MessageLookupByLibrary.simpleMessage(
      "Transmitiendo...",
    ),
    "g_key_batch_clear_all": MessageLookupByLibrary.simpleMessage(
      "Limpiar Todo",
    ),
    "g_key_batch_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Confirmar transferencia por lotes",
    ),
    "g_key_batch_continue": MessageLookupByLibrary.simpleMessage("Continuar"),
    "g_key_batch_csv_format": MessageLookupByLibrary.simpleMessage(
      "Formato CSV: dirección,monto,etiqueta",
    ),
    "g_key_batch_done": MessageLookupByLibrary.simpleMessage("hecho"),
    "g_key_batch_duplicate_address": m10,
    "g_key_batch_estimating_gas": MessageLookupByLibrary.simpleMessage(
      "Estimando Gas...",
    ),
    "g_key_batch_evm_only": MessageLookupByLibrary.simpleMessage(
      "La transferencia por lotes solo admite cadenas EVM",
    ),
    "g_key_batch_export_csv": MessageLookupByLibrary.simpleMessage(
      "Exportar CSV",
    ),
    "g_key_batch_help_title": MessageLookupByLibrary.simpleMessage(
      "Ayuda para transferencia por lotes",
    ),
    "g_key_batch_import_csv": MessageLookupByLibrary.simpleMessage(
      "Importar CSV",
    ),
    "g_key_batch_insufficient_balance": m11,
    "g_key_batch_invalid_address": m12,
    "g_key_batch_invalid_amount": m13,
    "g_key_batch_max_recipients": m14,
    "g_key_batch_memo_optional": MessageLookupByLibrary.simpleMessage(
      "La nota es opcional",
    ),
    "g_key_batch_multicall_tip": MessageLookupByLibrary.simpleMessage(
      "Utilice Multicall3 para obtener tarifas de gas más bajas",
    ),
    "g_key_batch_no_supported": MessageLookupByLibrary.simpleMessage(
      "No hay tokens compatibles",
    ),
    "g_key_batch_recipients": MessageLookupByLibrary.simpleMessage(
      "Destinatarios",
    ),
    "g_key_batch_select_token": MessageLookupByLibrary.simpleMessage(
      "Seleccionar Token",
    ),
    "g_key_batch_send_multiple": MessageLookupByLibrary.simpleMessage(
      "Envía tokens a múltiples direcciones en una transacción",
    ),
    "g_key_batch_signing": MessageLookupByLibrary.simpleMessage("Firmando..."),
    "g_key_batch_swipe_remove": MessageLookupByLibrary.simpleMessage(
      "Desliza hacia la izquierda para eliminar un destinatario",
    ),
    "g_key_batch_title": MessageLookupByLibrary.simpleMessage(
      "Transferencia por Lotes",
    ),
    "g_key_batch_total_amount": MessageLookupByLibrary.simpleMessage(
      "Monto Total",
    ),
    "g_key_block_explorer_optional": MessageLookupByLibrary.simpleMessage(
      "URL del explorador de bloques (opcional)",
    ),
    "g_key_bridge_chain_not_supported": MessageLookupByLibrary.simpleMessage(
      "Cadena no compatible",
    ),
    "g_key_bridge_cheapest": MessageLookupByLibrary.simpleMessage("Más Barato"),
    "g_key_bridge_estimated_receive": MessageLookupByLibrary.simpleMessage(
      "Recibirás (estimado)",
    ),
    "g_key_bridge_fastest": MessageLookupByLibrary.simpleMessage("Más Rápido"),
    "g_key_bridge_get_quote": MessageLookupByLibrary.simpleMessage(
      "Obtener Cotización",
    ),
    "g_key_bridge_history": MessageLookupByLibrary.simpleMessage(
      "Historial de Puente",
    ),
    "g_key_bridge_no_routes": MessageLookupByLibrary.simpleMessage(
      "No hay rutas disponibles",
    ),
    "g_key_bridge_recommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado",
    ),
    "g_key_bridge_refresh": MessageLookupByLibrary.simpleMessage("Actualizar"),
    "g_key_bridge_route": MessageLookupByLibrary.simpleMessage("Ruta"),
    "g_key_bridge_search_chain": MessageLookupByLibrary.simpleMessage(
      "Buscar cadena...",
    ),
    "g_key_bridge_select": MessageLookupByLibrary.simpleMessage("Seleccionar"),
    "g_key_bridge_select_token": MessageLookupByLibrary.simpleMessage(
      "Seleccionar Token",
    ),
    "g_key_bridge_slippage": MessageLookupByLibrary.simpleMessage(
      "Deslizamiento",
    ),
    "g_key_bridge_status_completed": MessageLookupByLibrary.simpleMessage(
      "Completado",
    ),
    "g_key_bridge_status_failed": MessageLookupByLibrary.simpleMessage(
      "Fallido",
    ),
    "g_key_bridge_status_in_progress": MessageLookupByLibrary.simpleMessage(
      "En progreso",
    ),
    "g_key_bridge_status_pending": MessageLookupByLibrary.simpleMessage(
      "Pendiente",
    ),
    "g_key_bridge_title": MessageLookupByLibrary.simpleMessage("Puente"),
    "g_key_bridge_tx_failed": MessageLookupByLibrary.simpleMessage(
      "Puente Fallido",
    ),
    "g_key_bridge_tx_pending": MessageLookupByLibrary.simpleMessage(
      "Transacción Pendiente",
    ),
    "g_key_bridge_tx_success": MessageLookupByLibrary.simpleMessage(
      "Puente Exitoso",
    ),
    "g_key_btc_redeem_locked_until": MessageLookupByLibrary.simpleMessage(
      "Bloqueado hasta",
    ),
    "g_key_btc_redeem_reminder": MessageLookupByLibrary.simpleMessage(
      "Verifica que el período de bloqueo haya expirado antes de enviar el canje.",
    ),
    "g_key_btc_redeem_still_locked": MessageLookupByLibrary.simpleMessage(
      "BTC aún bloqueado",
    ),
    "g_key_btc_redeem_title": MessageLookupByLibrary.simpleMessage(
      "Canjear vBTC",
    ),
    "g_key_btc_redeem_unlocked": MessageLookupByLibrary.simpleMessage(
      "Desbloqueado — listo para canjear",
    ),
    "g_key_btc_stake_acknowledge": MessageLookupByLibrary.simpleMessage(
      "Entiendo los riesgos y deseo continuar",
    ),
    "g_key_btc_stake_continue": MessageLookupByLibrary.simpleMessage(
      "Continuar al Staking",
    ),
    "g_key_btc_stake_how_it_works": MessageLookupByLibrary.simpleMessage(
      "Cómo Funciona",
    ),
    "g_key_btc_stake_reminder": MessageLookupByLibrary.simpleMessage(
      "El BTC quedará bloqueado hasta que expire el bloqueo temporal. Completa el proceso en la interfaz.",
    ),
    "g_key_btc_stake_risk1": MessageLookupByLibrary.simpleMessage(
      "El BTC queda bloqueado durante todo el período de staking. No es posible retirar antes.",
    ),
    "g_key_btc_stake_risk2": MessageLookupByLibrary.simpleMessage(
      "El bloqueo es aplicado por Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) y no puede evitarse.",
    ),
    "g_key_btc_stake_risk3": MessageLookupByLibrary.simpleMessage(
      "Riesgo de contrato inteligente: aunque auditado, ningún protocolo es completamente seguro.",
    ),
    "g_key_btc_stake_risk4": MessageLookupByLibrary.simpleMessage(
      "Mínimo staking: 0.001 BTC. Período mínimo de bloqueo: 0.125 días (~3 horas).",
    ),
    "g_key_btc_stake_risk_warning": MessageLookupByLibrary.simpleMessage(
      "Advertencia de Riesgo",
    ),
    "g_key_btc_stake_step1_desc": MessageLookupByLibrary.simpleMessage(
      "Tu BTC queda bloqueado en un multifirma 2-de-2 con bloqueo temporal (CLTV), asegurado por tu clave y la clave del canister N42.",
    ),
    "g_key_btc_stake_step1_title": MessageLookupByLibrary.simpleMessage(
      "Bloquea tu BTC",
    ),
    "g_key_btc_stake_step2_desc": MessageLookupByLibrary.simpleMessage(
      "Tras la confirmación en cadena, se acuña vBTC en tu cartera en proporción 1:1.",
    ),
    "g_key_btc_stake_step2_title": MessageLookupByLibrary.simpleMessage(
      "Acuña vBTC",
    ),
    "g_key_btc_stake_step3_desc": MessageLookupByLibrary.simpleMessage(
      "Mantén vBTC para ganar recompensas. vBTC también es usable en protocolos DeFi.",
    ),
    "g_key_btc_stake_step3_title": MessageLookupByLibrary.simpleMessage(
      "Gana Recompensas",
    ),
    "g_key_btc_stake_step4_desc": MessageLookupByLibrary.simpleMessage(
      "Cuando expire el período de bloqueo, quema tu vBTC para recibir el BTC original.",
    ),
    "g_key_btc_stake_step4_title": MessageLookupByLibrary.simpleMessage(
      "Canjea al Desbloquear",
    ),
    "g_key_btc_stake_title": MessageLookupByLibrary.simpleMessage(
      "Staking BTC Autocustodio",
    ),
    "g_key_burn_got_it": MessageLookupByLibrary.simpleMessage("Entendido"),
    "g_key_burn_nft_step1": MessageLookupByLibrary.simpleMessage(
      "1. Selecciona un token con soporte NFT",
    ),
    "g_key_burn_nft_step2": MessageLookupByLibrary.simpleMessage(
      "2. Ve a la pestaña NFT",
    ),
    "g_key_burn_nft_step3": MessageLookupByLibrary.simpleMessage(
      "3. Selecciona el NFT que quieres quemar",
    ),
    "g_key_burn_nft_step4": MessageLookupByLibrary.simpleMessage(
      "4. Toca el botón \"Quemar\"",
    ),
    "g_key_burn_nft_steps": MessageLookupByLibrary.simpleMessage("Pasos:"),
    "g_key_burn_nft_tip": MessageLookupByLibrary.simpleMessage(
      "Para quemar un NFT, ve a la página de detalles del NFT y toca el botón \"Quemar\".",
    ),
    "g_key_chain_presets": MessageLookupByLibrary.simpleMessage(
      "Redes populares (toca para completar)",
    ),
    "g_key_chain_transfer_not_supported": MessageLookupByLibrary.simpleMessage(
      "Esta cadena aún no admite transferencias, estad atentos",
    ),
    "g_key_coin_list_all_hidden": MessageLookupByLibrary.simpleMessage(
      "Todos los activos están por debajo de \$1",
    ),
    "g_key_coin_list_separator": MessageLookupByLibrary.simpleMessage(
      "Otros activos",
    ),
    "g_key_coin_list_show_all": MessageLookupByLibrary.simpleMessage(
      "Toca para mostrar todo",
    ),
    "g_key_coin_search_recent": MessageLookupByLibrary.simpleMessage(
      "Reciente",
    ),
    "g_key_dapp_connect_account": MessageLookupByLibrary.simpleMessage(
      "Cuenta",
    ),
    "g_key_dapp_connect_desc": MessageLookupByLibrary.simpleMessage(
      "Este sitio solicita ver su dirección de cartera y sugerir transacciones. No puede mover fondos sin su aprobación.",
    ),
    "g_key_dapp_connect_title": MessageLookupByLibrary.simpleMessage(
      "Conectar cartera",
    ),
    "g_key_device_security_warning_message":
        MessageLookupByLibrary.simpleMessage(
          "Este dispositivo parece estar rooteado o tener jailbreak. Usar una cartera en un dispositivo comprometido aumenta el riesgo de robo de claves y acceso no autorizado. Proceda con precaución.",
        ),
    "g_key_device_security_warning_title": MessageLookupByLibrary.simpleMessage(
      "Advertencia de seguridad del dispositivo",
    ),
    "g_key_dex_approval_success": MessageLookupByLibrary.simpleMessage(
      "¡Aprobado! Toca Intercambiar para continuar.",
    ),
    "g_key_dex_approve_exact": MessageLookupByLibrary.simpleMessage(
      "Monto Exacto",
    ),
    "g_key_dex_approve_required": m15,
    "g_key_dex_approve_unlimited": MessageLookupByLibrary.simpleMessage(
      "Ilimitado",
    ),
    "g_key_dex_approve_unlimited_info": MessageLookupByLibrary.simpleMessage(
      "Aprobación ilimitada: el enrutador puede gastar este token en cualquier momento. Es estándar, pero conlleva riesgos si el contrato es comprometido.",
    ),
    "g_key_dex_approving": MessageLookupByLibrary.simpleMessage("Aprobando…"),
    "g_key_dex_best_route": MessageLookupByLibrary.simpleMessage("Mejor Ruta"),
    "g_key_dex_best_source": MessageLookupByLibrary.simpleMessage(
      "Mejor Fuente",
    ),
    "g_key_dex_chain": MessageLookupByLibrary.simpleMessage("Cadena"),
    "g_key_dex_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Confirmar Swap",
    ),
    "g_key_dex_gas_estimate": MessageLookupByLibrary.simpleMessage(
      "Estimación de Gas",
    ),
    "g_key_dex_history_title": MessageLookupByLibrary.simpleMessage(
      "Historial DEX",
    ),
    "g_key_dex_min_received": MessageLookupByLibrary.simpleMessage(
      "Mín. Recibido",
    ),
    "g_key_dex_no_tokens": MessageLookupByLibrary.simpleMessage("Sin tokens"),
    "g_key_dex_no_tokens_found": MessageLookupByLibrary.simpleMessage(
      "No se encontraron tokens",
    ),
    "g_key_dex_price_chart": MessageLookupByLibrary.simpleMessage(
      "Gráfico de precio",
    ),
    "g_key_dex_price_impact": MessageLookupByLibrary.simpleMessage(
      "Impacto del Precio",
    ),
    "g_key_dex_price_impact_high": m16,
    "g_key_dex_quote_expires": m17,
    "g_key_dex_quote_failed": MessageLookupByLibrary.simpleMessage(
      "Cotización fallida",
    ),
    "g_key_dex_quote_unavailable": MessageLookupByLibrary.simpleMessage(
      "El servicio de oferta de precio de intercambio está temporalmente no disponible. Inténtelo de nuevo más tarde.",
    ),
    "g_key_dex_search_hint": MessageLookupByLibrary.simpleMessage(
      "Buscar símbolo / nombre / dirección",
    ),
    "g_key_dex_select_token": MessageLookupByLibrary.simpleMessage(
      "Seleccionar",
    ),
    "g_key_dex_slippage_label": MessageLookupByLibrary.simpleMessage(
      "Deslizamiento máximo",
    ),
    "g_key_dex_status_confirmed": MessageLookupByLibrary.simpleMessage(
      "Confirmado",
    ),
    "g_key_dex_status_failed": MessageLookupByLibrary.simpleMessage("Fallido"),
    "g_key_dex_status_pending": MessageLookupByLibrary.simpleMessage(
      "Pendiente",
    ),
    "g_key_dex_status_quoted": MessageLookupByLibrary.simpleMessage("Cotizado"),
    "g_key_dex_swap_btn": MessageLookupByLibrary.simpleMessage("Intercambiar"),
    "g_key_dex_swap_success": MessageLookupByLibrary.simpleMessage(
      "Swap enviado con éxito",
    ),
    "g_key_dex_tokens_offline": MessageLookupByLibrary.simpleMessage(
      "El servicio de tokens no está disponible. Mostrando una lista limitada sin conexión.",
    ),
    "g_key_dex_untrusted_router": MessageLookupByLibrary.simpleMessage(
      "Intercambio bloqueado: la dirección del router no está reconocida. Por su seguridad, esta transacción se ha cancelado.",
    ),
    "g_key_dex_you_pay": MessageLookupByLibrary.simpleMessage("Pagas"),
    "g_key_dex_you_receive": MessageLookupByLibrary.simpleMessage("Recibes"),
    "g_key_earn_active_products": MessageLookupByLibrary.simpleMessage(
      "Productos Activos",
    ),
    "g_key_earn_batch": MessageLookupByLibrary.simpleMessage("Transferencia"),
    "g_key_earn_best_apy": MessageLookupByLibrary.simpleMessage("Mejor APY"),
    "g_key_earn_burn": MessageLookupByLibrary.simpleMessage("Quemar"),
    "g_key_earn_buy_n": MessageLookupByLibrary.simpleMessage("Comprar N"),
    "g_key_earn_buy_n_desc": MessageLookupByLibrary.simpleMessage(
      "Compra N con el protocolo N42",
    ),
    "g_key_earn_claim_free": MessageLookupByLibrary.simpleMessage(
      "Encuentra campañas de terceros verificadas",
    ),
    "g_key_earn_cross_chain": MessageLookupByLibrary.simpleMessage(
      "Transferencia entre cadenas",
    ),
    "g_key_earn_daily_bonus": MessageLookupByLibrary.simpleMessage(
      "Puntos diarios en cadena",
    ),
    "g_key_earn_dex_swap": MessageLookupByLibrary.simpleMessage(
      "Intercambio DEX",
    ),
    "g_key_earn_gas": MessageLookupByLibrary.simpleMessage("gasolina"),
    "g_key_earn_go_staking": MessageLookupByLibrary.simpleMessage(
      "Comenzar Staking",
    ),
    "g_key_earn_ledger": MessageLookupByLibrary.simpleMessage("Ledger"),
    "g_key_earn_loading_apy": MessageLookupByLibrary.simpleMessage(
      "Cargando APY...",
    ),
    "g_key_earn_mining": MessageLookupByLibrary.simpleMessage("Minería"),
    "g_key_earn_more": MessageLookupByLibrary.simpleMessage("Ganar Más"),
    "g_key_earn_native_sol": MessageLookupByLibrary.simpleMessage(
      "Staking nativo de Solana",
    ),
    "g_key_earn_no_positions": MessageLookupByLibrary.simpleMessage(
      "Sin posiciones activas",
    ),
    "g_key_earn_node_mining_desc": MessageLookupByLibrary.simpleMessage(
      "Gana recompensas participando en la minería de nodos",
    ),
    "g_key_earn_perps": MessageLookupByLibrary.simpleMessage(
      "Futuros perpetuos",
    ),
    "g_key_earn_quick_tools": MessageLookupByLibrary.simpleMessage(
      "Herramientas Rápidas",
    ),
    "g_key_earn_recommended": MessageLookupByLibrary.simpleMessage(
      "Recomendado",
    ),
    "g_key_earn_select_swap": MessageLookupByLibrary.simpleMessage(
      "Seleccionar Tipo de Intercambio",
    ),
    "g_key_earn_stablecoin_deposit": MessageLookupByLibrary.simpleMessage(
      "Depositar",
    ),
    "g_key_earn_stablecoin_desc": MessageLookupByLibrary.simpleMessage(
      "Gane rendimiento diario sobre USDC / USDT / DAI",
    ),
    "g_key_earn_stablecoin_empty": MessageLookupByLibrary.simpleMessage(
      "Actualmente no hay mercados de stablecoin disponibles",
    ),
    "g_key_earn_stablecoin_title": MessageLookupByLibrary.simpleMessage(
      "Rendimiento en moneda estable",
    ),
    "g_key_earn_stake_eth_lido": MessageLookupByLibrary.simpleMessage(
      "Stake ETH con Lido",
    ),
    "g_key_earn_swap": MessageLookupByLibrary.simpleMessage("Intercambiar"),
    "g_key_earn_title": MessageLookupByLibrary.simpleMessage("Ganar"),
    "g_key_earn_total_earnings": MessageLookupByLibrary.simpleMessage(
      "Ganancias Totales",
    ),
    "g_key_earn_up_to_apy": m18,
    "g_key_earn_view_all": MessageLookupByLibrary.simpleMessage("Ver Todo"),
    "g_key_ens_address_updated": MessageLookupByLibrary.simpleMessage(
      "Dirección resuelta actualizada",
    ),
    "g_key_ens_advanced": MessageLookupByLibrary.simpleMessage("Avanzado"),
    "g_key_ens_annual_fee": MessageLookupByLibrary.simpleMessage("Cuota Anual"),
    "g_key_ens_available": MessageLookupByLibrary.simpleMessage("Disponible"),
    "g_key_ens_base_price": MessageLookupByLibrary.simpleMessage("Precio base"),
    "g_key_ens_checking": MessageLookupByLibrary.simpleMessage(
      "Comprobando disponibilidad...",
    ),
    "g_key_ens_commit": MessageLookupByLibrary.simpleMessage("comprometerse"),
    "g_key_ens_commit_failed": MessageLookupByLibrary.simpleMessage(
      "La confirmación falló",
    ),
    "g_key_ens_commitment_expired_msg": MessageLookupByLibrary.simpleMessage(
      "El compromiso de registro ha expirado. Por favor, reinicie el proceso de registro.",
    ),
    "g_key_ens_committing": MessageLookupByLibrary.simpleMessage(
      "Comprometiéndose...",
    ),
    "g_key_ens_confirm_renew": MessageLookupByLibrary.simpleMessage(
      "Confirmar renovación",
    ),
    "g_key_ens_confirm_send": MessageLookupByLibrary.simpleMessage(
      "Confirmar y Enviar",
    ),
    "g_key_ens_confirm_title": MessageLookupByLibrary.simpleMessage(
      "Confirmar Resolución ENS",
    ),
    "g_key_ens_copy_address": MessageLookupByLibrary.simpleMessage(
      "Dirección copiada",
    ),
    "g_key_ens_current_expiry": MessageLookupByLibrary.simpleMessage(
      "Vencimiento actual",
    ),
    "g_key_ens_days_left": MessageLookupByLibrary.simpleMessage("quedan días"),
    "g_key_ens_description": MessageLookupByLibrary.simpleMessage(
      "Registre y administre sus nombres de dominio .eth",
    ),
    "g_key_ens_detected": MessageLookupByLibrary.simpleMessage(
      "Nombre ENS Detectado",
    ),
    "g_key_ens_expired": MessageLookupByLibrary.simpleMessage("Caducado"),
    "g_key_ens_expires": MessageLookupByLibrary.simpleMessage("Vence"),
    "g_key_ens_extend_period": MessageLookupByLibrary.simpleMessage(
      "Ampliar el período de registro",
    ),
    "g_key_ens_failed": MessageLookupByLibrary.simpleMessage("Fallido"),
    "g_key_ens_finalizing": MessageLookupByLibrary.simpleMessage(
      "Finalizando registro",
    ),
    "g_key_ens_get_started": MessageLookupByLibrary.simpleMessage(
      "Comience con ENS",
    ),
    "g_key_ens_get_your_name": MessageLookupByLibrary.simpleMessage(
      "Obtenga su nombre .eth",
    ),
    "g_key_ens_invalid_address": MessageLookupByLibrary.simpleMessage(
      "Dirección no válida (debe ser 0x + 40 caracteres hexadecimales)",
    ),
    "g_key_ens_invalid_name": MessageLookupByLibrary.simpleMessage(
      "Nombre ENS inválido",
    ),
    "g_key_ens_is_yours": MessageLookupByLibrary.simpleMessage(
      "¡Ahora es tuyo!",
    ),
    "g_key_ens_keep_app_open": MessageLookupByLibrary.simpleMessage(
      "Mantenga la aplicación abierta durante el registro.",
    ),
    "g_key_ens_manage_your_identity": MessageLookupByLibrary.simpleMessage(
      "Administre su identidad Web3",
    ),
    "g_key_ens_min_length": MessageLookupByLibrary.simpleMessage(
      "Mínimo 3 caracteres",
    ),
    "g_key_ens_my_domains": MessageLookupByLibrary.simpleMessage(
      "Mis Dominios",
    ),
    "g_key_ens_name": MessageLookupByLibrary.simpleMessage("Nombre ENS"),
    "g_key_ens_new_expiry": MessageLookupByLibrary.simpleMessage(
      "Nuevo vencimiento",
    ),
    "g_key_ens_new_owner": MessageLookupByLibrary.simpleMessage(
      "Dirección del nuevo propietario",
    ),
    "g_key_ens_no_domains": MessageLookupByLibrary.simpleMessage(
      "Aún no hay dominios",
    ),
    "g_key_ens_owner": MessageLookupByLibrary.simpleMessage("propietario"),
    "g_key_ens_please_wait": MessageLookupByLibrary.simpleMessage(
      "Por favor espera",
    ),
    "g_key_ens_premium_name": MessageLookupByLibrary.simpleMessage(
      "Nombre premium",
    ),
    "g_key_ens_price_breakdown": MessageLookupByLibrary.simpleMessage(
      "Desglose de precios",
    ),
    "g_key_ens_primary": MessageLookupByLibrary.simpleMessage("Primaria"),
    "g_key_ens_primary_set": MessageLookupByLibrary.simpleMessage(
      "Nombre principal configurado correctamente",
    ),
    "g_key_ens_processing": MessageLookupByLibrary.simpleMessage(
      "Procesando...",
    ),
    "g_key_ens_purchase_title": MessageLookupByLibrary.simpleMessage(
      "Registrarse ENS",
    ),
    "g_key_ens_register": MessageLookupByLibrary.simpleMessage("Registrarse"),
    "g_key_ens_register_description": MessageLookupByLibrary.simpleMessage(
      "Tu identidad descentralizada en Ethereum",
    ),
    "g_key_ens_register_failed": MessageLookupByLibrary.simpleMessage(
      "Registro fallido",
    ),
    "g_key_ens_register_now": MessageLookupByLibrary.simpleMessage(
      "Regístrese ahora",
    ),
    "g_key_ens_registering": MessageLookupByLibrary.simpleMessage(
      "Registrando...",
    ),
    "g_key_ens_registration_info": MessageLookupByLibrary.simpleMessage(
      "Información de registro",
    ),
    "g_key_ens_registration_period": MessageLookupByLibrary.simpleMessage(
      "Período de registro",
    ),
    "g_key_ens_reminder_enable": MessageLookupByLibrary.simpleMessage(
      "Activar recordatorio de vencimiento",
    ),
    "g_key_ens_reminder_hint": MessageLookupByLibrary.simpleMessage(
      "Notificar 30, 7 y 1 día antes del vencimiento",
    ),
    "g_key_ens_renew": MessageLookupByLibrary.simpleMessage("Renovar"),
    "g_key_ens_renew_desc": MessageLookupByLibrary.simpleMessage(
      "Amplíe el registro de su dominio",
    ),
    "g_key_ens_renew_success": MessageLookupByLibrary.simpleMessage(
      "Renovación exitosa",
    ),
    "g_key_ens_resolved_address": MessageLookupByLibrary.simpleMessage(
      "Dirección Resuelta",
    ),
    "g_key_ens_resolving": MessageLookupByLibrary.simpleMessage(
      "Resolviendo ENS...",
    ),
    "g_key_ens_search": MessageLookupByLibrary.simpleMessage("Buscar"),
    "g_key_ens_search_desc": MessageLookupByLibrary.simpleMessage(
      "Encuentra nombres .eth disponibles",
    ),
    "g_key_ens_search_hint": MessageLookupByLibrary.simpleMessage(
      "Buscar un nombre .eth",
    ),
    "g_key_ens_search_prompt": MessageLookupByLibrary.simpleMessage(
      "Introduzca un nombre de ENS para buscar",
    ),
    "g_key_ens_search_register": MessageLookupByLibrary.simpleMessage(
      "Buscar y registrarse",
    ),
    "g_key_ens_search_title": MessageLookupByLibrary.simpleMessage(
      "Buscar ENS",
    ),
    "g_key_ens_self_transfer": MessageLookupByLibrary.simpleMessage(
      "No puedes enviarte a ti mismo",
    ),
    "g_key_ens_service": MessageLookupByLibrary.simpleMessage(
      "Servicio de nombres de Ethereum",
    ),
    "g_key_ens_set_primary": MessageLookupByLibrary.simpleMessage(
      "Establecer como principal",
    ),
    "g_key_ens_standard_name": MessageLookupByLibrary.simpleMessage(
      "Nombre estándar",
    ),
    "g_key_ens_start_registration": MessageLookupByLibrary.simpleMessage(
      "Iniciar registro",
    ),
    "g_key_ens_step_1": MessageLookupByLibrary.simpleMessage("Paso 1"),
    "g_key_ens_step_2": MessageLookupByLibrary.simpleMessage("Paso 2"),
    "g_key_ens_step_3": MessageLookupByLibrary.simpleMessage("Paso 3"),
    "g_key_ens_subdomain_create": MessageLookupByLibrary.simpleMessage(
      "Crear subdominio",
    ),
    "g_key_ens_subdomain_created": MessageLookupByLibrary.simpleMessage(
      "Subdominio creado",
    ),
    "g_key_ens_subdomain_delete": MessageLookupByLibrary.simpleMessage(
      "Eliminar subdominio",
    ),
    "g_key_ens_subdomain_delete_confirm": MessageLookupByLibrary.simpleMessage(
      "Este subdominio se eliminará permanentemente.",
    ),
    "g_key_ens_subdomain_deleted": MessageLookupByLibrary.simpleMessage(
      "Subdominio eliminado",
    ),
    "g_key_ens_subdomain_empty": MessageLookupByLibrary.simpleMessage(
      "Aún no hay subdominios",
    ),
    "g_key_ens_subdomain_invalid_label": MessageLookupByLibrary.simpleMessage(
      "Utilice únicamente letras, números y guiones.",
    ),
    "g_key_ens_subdomain_label": MessageLookupByLibrary.simpleMessage(
      "Etiqueta de subdominio",
    ),
    "g_key_ens_subdomain_label_hint": MessageLookupByLibrary.simpleMessage(
      "por ej. blog, correo, aplicación",
    ),
    "g_key_ens_subdomain_owner": MessageLookupByLibrary.simpleMessage(
      "Dirección del propietario",
    ),
    "g_key_ens_subdomain_owner_hint": MessageLookupByLibrary.simpleMessage(
      "Déjelo vacío para usar la billetera actual",
    ),
    "g_key_ens_subdomains": MessageLookupByLibrary.simpleMessage("Subdominios"),
    "g_key_ens_success": MessageLookupByLibrary.simpleMessage("¡Éxito!"),
    "g_key_ens_suggestions": MessageLookupByLibrary.simpleMessage(
      "Sugerencias",
    ),
    "g_key_ens_text_records": MessageLookupByLibrary.simpleMessage(
      "Registros de texto",
    ),
    "g_key_ens_title": MessageLookupByLibrary.simpleMessage("Gerente ENS"),
    "g_key_ens_total": MessageLookupByLibrary.simpleMessage("totales"),
    "g_key_ens_transfer": MessageLookupByLibrary.simpleMessage("Transferir"),
    "g_key_ens_transfer_desc": MessageLookupByLibrary.simpleMessage(
      "Transferir la propiedad a otra dirección",
    ),
    "g_key_ens_transfer_success": MessageLookupByLibrary.simpleMessage(
      "Transferencia exitosa",
    ),
    "g_key_ens_transfer_warning": MessageLookupByLibrary.simpleMessage(
      "La transferencia es irreversible. Asegúrese de que la dirección del nuevo propietario sea correcta.",
    ),
    "g_key_ens_try_another": MessageLookupByLibrary.simpleMessage(
      "Prueba con otro nombre",
    ),
    "g_key_ens_two_step_process": MessageLookupByLibrary.simpleMessage(
      "El registro en ENS es un proceso de dos pasos",
    ),
    "g_key_ens_unavailable": MessageLookupByLibrary.simpleMessage(
      "No disponible",
    ),
    "g_key_ens_wait": MessageLookupByLibrary.simpleMessage("espera"),
    "g_key_ens_wait_explanation": MessageLookupByLibrary.simpleMessage(
      "El período de espera previene ataques adelantados",
    ),
    "g_key_ens_wait_time_info": MessageLookupByLibrary.simpleMessage(
      "Un período de espera impide el avance",
    ),
    "g_key_ens_waiting": MessageLookupByLibrary.simpleMessage("Esperando..."),
    "g_key_ens_warning": MessageLookupByLibrary.simpleMessage(
      "Por favor verifica la dirección resuelta antes de continuar. Los nombres ENS pueden ser transferidos o cambiados por su propietario.",
    ),
    "g_key_ens_year": MessageLookupByLibrary.simpleMessage("año"),
    "g_key_ens_years": MessageLookupByLibrary.simpleMessage("años"),
    "g_key_ens_your_identity": MessageLookupByLibrary.simpleMessage(
      "Tu identidad",
    ),
    "g_key_error_1": MessageLookupByLibrary.simpleMessage(
      "¡Error al analizar los datos de respuesta!",
    ),
    "g_key_error_10": MessageLookupByLibrary.simpleMessage("Error dado"),
    "g_key_error_11": MessageLookupByLibrary.simpleMessage(
      "Error de sintaxis de la solicitud",
    ),
    "g_key_error_12": MessageLookupByLibrary.simpleMessage(
      "No autorizado, inicia sesión",
    ),
    "g_key_error_13": MessageLookupByLibrary.simpleMessage("Acceso denegado"),
    "g_key_error_14": MessageLookupByLibrary.simpleMessage("Acceso denegado"),
    "g_key_error_15": MessageLookupByLibrary.simpleMessage(
      "Se agotó el tiempo de espera de la solicitud",
    ),
    "g_key_error_16": MessageLookupByLibrary.simpleMessage("Servidor anormal"),
    "g_key_error_17": MessageLookupByLibrary.simpleMessage(
      "Servicio no implementado",
    ),
    "g_key_error_18": MessageLookupByLibrary.simpleMessage(
      "Error de puerta de enlace",
    ),
    "g_key_error_19": MessageLookupByLibrary.simpleMessage(
      "El servicio no está disponible",
    ),
    "g_key_error_20": MessageLookupByLibrary.simpleMessage(
      "Tiempo de espera de la puerta de enlace",
    ),
    "g_key_error_21": MessageLookupByLibrary.simpleMessage(
      "La versión HTTP no es compatible",
    ),
    "g_key_error_22": MessageLookupByLibrary.simpleMessage(
      "La solicitud falló, código de error:",
    ),
    "g_key_error_23": MessageLookupByLibrary.simpleMessage(
      "El sistema está ocupado, inténtelo de nuevo más tarde",
    ),
    "g_key_error_24": MessageLookupByLibrary.simpleMessage(
      "La frecuencia de solicitud es demasiado rápida",
    ),
    "g_key_error_25": MessageLookupByLibrary.simpleMessage(
      "Error de decodificación",
    ),
    "g_key_error_26": MessageLookupByLibrary.simpleMessage(
      "La transacción ya está en la cadena",
    ),
    "g_key_error_27": MessageLookupByLibrary.simpleMessage(
      "¡Error de configuración del certificado!",
    ),
    "g_key_error_28": MessageLookupByLibrary.simpleMessage(
      "¡Error de configuración del código de estado!",
    ),
    "g_key_error_3": MessageLookupByLibrary.simpleMessage(
      "¡Error desconocido!",
    ),
    "g_key_error_4": MessageLookupByLibrary.simpleMessage(
      "¡Se agotó el tiempo de conexión de red, verifique la configuración de red!",
    ),
    "g_key_error_5": MessageLookupByLibrary.simpleMessage(
      "El servidor es anormal. ¡Vuelve a intentarlo más tarde!",
    ),
    "g_key_error_8": MessageLookupByLibrary.simpleMessage(
      "¡Se canceló la solicitud, vuelva a solicitarla!",
    ),
    "g_key_ex_keystore": MessageLookupByLibrary.simpleMessage(
      "Exportar almacén de claves",
    ),
    "g_key_ex_keystore_1": MessageLookupByLibrary.simpleMessage(
      "Consejos para realizar copias de seguridad",
    ),
    "g_key_ex_keystore_10": MessageLookupByLibrary.simpleMessage(
      "Usa una herramienta de administración de contraseñas para almacenar.",
    ),
    "g_key_ex_keystore_11": MessageLookupByLibrary.simpleMessage("Copiado"),
    "g_key_ex_keystore_12": MessageLookupByLibrary.simpleMessage(
      " Copia cancelada ",
    ),
    "g_key_ex_keystore_13": MessageLookupByLibrary.simpleMessage(
      " Identidad de la Wallet",
    ),
    "g_key_ex_keystore_15": MessageLookupByLibrary.simpleMessage(
      "Archivo de clave privada cifrado.",
    ),
    "g_key_ex_keystore_16": MessageLookupByLibrary.simpleMessage(
      " Método de importación",
    ),
    "g_key_ex_keystore_17": MessageLookupByLibrary.simpleMessage(
      "Archivo de almacén de claves",
    ),
    "g_key_ex_keystore_18": MessageLookupByLibrary.simpleMessage(
      "Por favor ingrese la información del almacén de claves.",
    ),
    "g_key_ex_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Exportar clave privada",
    ),
    "g_key_ex_keystore_2": MessageLookupByLibrary.simpleMessage(
      "Obtener el almacén de claves y la contraseña le dará al titular control total sobre los activos de la Wallet.",
    ),
    "g_key_ex_keystore_3": MessageLookupByLibrary.simpleMessage(
      "Grábalo cuidadosamente y guárdalo en un lugar seguro. Mantener varias copias físicas es el método de almacenamiento más seguro.",
    ),
    "g_key_ex_keystore_4": MessageLookupByLibrary.simpleMessage(
      "Si pierde su clave privada, no podrá recuperarla. Haga una copia de seguridad física y guárdela de forma segura.",
    ),
    "g_key_ex_keystore_5": MessageLookupByLibrary.simpleMessage(
      "Guardar sin conexión",
    ),
    "g_key_ex_keystore_6": MessageLookupByLibrary.simpleMessage(
      "No guarde en ningún buzón, bloc de notas, unidad de red o software de chat que no sea seguro.",
    ),
    "g_key_ex_keystore_7": MessageLookupByLibrary.simpleMessage(
      "No lo envíes por la red",
    ),
    "g_key_ex_keystore_8": MessageLookupByLibrary.simpleMessage(
      "Nunca lo envíes con herramientas de red. Si los hackers lo obtienen, la pérdida es irrecuperable.",
    ),
    "g_key_ex_keystore_9": MessageLookupByLibrary.simpleMessage(
      "Usar herramientas de guardado",
    ),
    "g_key_ex_keystore_confirm_risk": MessageLookupByLibrary.simpleMessage(
      "Entiendo que cualquiera que obtenga este archivo y la contraseña tiene control total sobre mis fondos: la pérdida es permanente e irrecuperable",
    ),
    "g_key_ex_keystore_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Ingresa la contraseña de la billetera para confirmar la exportación",
    ),
    "g_key_ex_pk_pwd_title": MessageLookupByLibrary.simpleMessage(
      "Ingresa la contraseña de la billetera para ver la clave privada",
    ),
    "g_key_filter": MessageLookupByLibrary.simpleMessage("Filtrar"),
    "g_key_gas_alert": MessageLookupByLibrary.simpleMessage("Alerta de Gas"),
    "g_key_gas_alert_above": MessageLookupByLibrary.simpleMessage(
      "Alertar si sube de",
    ),
    "g_key_gas_alert_below": MessageLookupByLibrary.simpleMessage(
      "Alertar si baja de",
    ),
    "g_key_gas_alert_save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "g_key_gas_alert_threshold": MessageLookupByLibrary.simpleMessage(
      "Umbral (Gwei)",
    ),
    "g_key_gas_auto_refresh": m19,
    "g_key_gas_base_fee": MessageLookupByLibrary.simpleMessage("Tarifa Base"),
    "g_key_gas_custom": MessageLookupByLibrary.simpleMessage("Personalizado"),
    "g_key_gas_fast": MessageLookupByLibrary.simpleMessage("Rápido"),
    "g_key_gas_footer": MessageLookupByLibrary.simpleMessage(
      "Los precios del gas fluctúan según la demanda de la red. Menos gas = confirmación más lenta, más gas = confirmación más rápida.",
    ),
    "g_key_gas_max_fee": MessageLookupByLibrary.simpleMessage("Tarifa Máxima"),
    "g_key_gas_network_busy": MessageLookupByLibrary.simpleMessage(
      "Red congestionada",
    ),
    "g_key_gas_network_idle": MessageLookupByLibrary.simpleMessage("Red libre"),
    "g_key_gas_network_normal": MessageLookupByLibrary.simpleMessage(
      "Red normal",
    ),
    "g_key_gas_price_trend": MessageLookupByLibrary.simpleMessage(
      "Tendencia de Precio",
    ),
    "g_key_gas_priority_fee": MessageLookupByLibrary.simpleMessage(
      "Tarifa Prioritaria",
    ),
    "g_key_gas_realtime_prices": MessageLookupByLibrary.simpleMessage(
      "Precios de Gas en Tiempo Real",
    ),
    "g_key_gas_settings": MessageLookupByLibrary.simpleMessage(
      "Configuración de Gas",
    ),
    "g_key_gas_slow": MessageLookupByLibrary.simpleMessage("Lento"),
    "g_key_gas_standard": MessageLookupByLibrary.simpleMessage("Estándar"),
    "g_key_gas_tracker": MessageLookupByLibrary.simpleMessage(
      "Rastreador de Gas",
    ),
    "g_key_hw_account_added": m20,
    "g_key_hw_account_already_imported": MessageLookupByLibrary.simpleMessage(
      "Cuenta ya importada",
    ),
    "g_key_hw_add": MessageLookupByLibrary.simpleMessage("Añadir"),
    "g_key_hw_add_account": MessageLookupByLibrary.simpleMessage(
      "Agregar Cuenta",
    ),
    "g_key_hw_add_account_content": m21,
    "g_key_hw_address_copied": MessageLookupByLibrary.simpleMessage(
      "Dirección copiada",
    ),
    "g_key_hw_ble_hint": MessageLookupByLibrary.simpleMessage(
      "Asegúrese de que su dispositivo esté desbloqueado y que Bluetooth esté habilitado antes de conectarse.",
    ),
    "g_key_hw_check_app": MessageLookupByLibrary.simpleMessage(
      "Verificar aplicación",
    ),
    "g_key_hw_connect_new_device": MessageLookupByLibrary.simpleMessage(
      "Conectar nuevo dispositivo",
    ),
    "g_key_hw_connect_new_keystone": MessageLookupByLibrary.simpleMessage(
      "Conectar Keystone (QR)",
    ),
    "g_key_hw_connect_new_ledger": MessageLookupByLibrary.simpleMessage(
      "Conectar Ledger (Bluetooth)",
    ),
    "g_key_hw_connect_new_trezor": MessageLookupByLibrary.simpleMessage(
      "Conectar Trezor (USB)",
    ),
    "g_key_hw_connected": MessageLookupByLibrary.simpleMessage("Conectado"),
    "g_key_hw_connecting": MessageLookupByLibrary.simpleMessage(
      "Conectando...",
    ),
    "g_key_hw_current_app_label": m22,
    "g_key_hw_days_ago": m23,
    "g_key_hw_disconnect": MessageLookupByLibrary.simpleMessage("Desconectar"),
    "g_key_hw_go_back": MessageLookupByLibrary.simpleMessage("Volver"),
    "g_key_hw_import_failed": m24,
    "g_key_hw_keystone_connect_title": MessageLookupByLibrary.simpleMessage(
      "Conectar Keystone",
    ),
    "g_key_hw_keystone_scan_request_hint": MessageLookupByLibrary.simpleMessage(
      "Escanea este código QR con tu dispositivo Keystone para firmar la transacción",
    ),
    "g_key_hw_keystone_scan_response_hint": MessageLookupByLibrary.simpleMessage(
      "Apunte su cámara al código QR que se muestra en su dispositivo Keystone",
    ),
    "g_key_hw_keystone_scan_response_title":
        MessageLookupByLibrary.simpleMessage("Escanear firma Keystone"),
    "g_key_hw_keystone_scan_xpub_hint": MessageLookupByLibrary.simpleMessage(
      "Escanee el código QR desde su dispositivo Keystone para importar cuentas",
    ),
    "g_key_hw_keystone_tap_to_scan": MessageLookupByLibrary.simpleMessage(
      "Toque para escanear la respuesta Keystone",
    ),
    "g_key_hw_last_connected": m25,
    "g_key_hw_load_more": MessageLookupByLibrary.simpleMessage("Cargar más"),
    "g_key_hw_loading_accounts": MessageLookupByLibrary.simpleMessage(
      "Cargando cuentas...",
    ),
    "g_key_hw_loading_hint": MessageLookupByLibrary.simpleMessage(
      "Por favor, confirme en su dispositivo si se le solicita",
    ),
    "g_key_hw_no_accounts_found": MessageLookupByLibrary.simpleMessage(
      "No se encontraron cuentas",
    ),
    "g_key_hw_no_app_open": MessageLookupByLibrary.simpleMessage(
      "No hay ninguna aplicación abierta actualmente",
    ),
    "g_key_hw_not_connected": MessageLookupByLibrary.simpleMessage(
      "Dispositivo no conectado",
    ),
    "g_key_hw_not_connected_label": MessageLookupByLibrary.simpleMessage(
      "No conectado",
    ),
    "g_key_hw_open_ledger_app_hint": m26,
    "g_key_hw_remove": MessageLookupByLibrary.simpleMessage("Quitar"),
    "g_key_hw_remove_device": MessageLookupByLibrary.simpleMessage(
      "Quitar dispositivo",
    ),
    "g_key_hw_remove_device_confirm": m27,
    "g_key_hw_saved_devices": MessageLookupByLibrary.simpleMessage(
      "Dispositivos guardados",
    ),
    "g_key_hw_supported_devices": MessageLookupByLibrary.simpleMessage(
      "Dispositivos compatibles",
    ),
    "g_key_hw_today": MessageLookupByLibrary.simpleMessage("hoy"),
    "g_key_hw_trezor_connect_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo conectar con Trezor. Asegúrese de que el USB esté conectado.",
    ),
    "g_key_hw_trezor_connect_title": MessageLookupByLibrary.simpleMessage(
      "Conectar Trezor",
    ),
    "g_key_hw_trezor_connected": MessageLookupByLibrary.simpleMessage(
      "Trezor se conectó exitosamente",
    ),
    "g_key_hw_trezor_connecting": MessageLookupByLibrary.simpleMessage(
      "Conectándose a Trezor...",
    ),
    "g_key_hw_trezor_usb_hint": MessageLookupByLibrary.simpleMessage(
      "Conecte su dispositivo Trezor mediante un cable USB y desbloquéelo",
    ),
    "g_key_hw_view_accounts": MessageLookupByLibrary.simpleMessage(
      "Ver cuentas",
    ),
    "g_key_hw_wallet_accounts": MessageLookupByLibrary.simpleMessage(
      "Cuentas de Cartera",
    ),
    "g_key_hw_yesterday": MessageLookupByLibrary.simpleMessage("ayer"),
    "g_key_keystore_19": MessageLookupByLibrary.simpleMessage(
      "Ya existe una wallet de moneda actual.",
    ),
    "g_key_keystore_21": MessageLookupByLibrary.simpleMessage(
      "No se pudo leer el almacén de claves",
    ),
    "g_key_keystore_22": MessageLookupByLibrary.simpleMessage(
      "Almacén de claves",
    ),
    "g_key_login": MessageLookupByLibrary.simpleMessage("Iniciar Sesión"),
    "g_key_logout": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "g_key_logout_sure": MessageLookupByLibrary.simpleMessage(
      "¿Estás seguro de que quieres salir de la aplicación?",
    ),
    "g_key_loyalty_available_points": MessageLookupByLibrary.simpleMessage(
      "Puntos disponibles",
    ),
    "g_key_loyalty_checked_today": MessageLookupByLibrary.simpleMessage(
      "Registrado hoy",
    ),
    "g_key_loyalty_checkin_btn": MessageLookupByLibrary.simpleMessage(
      "Registrar",
    ),
    "g_key_loyalty_checkin_done": MessageLookupByLibrary.simpleMessage("hecho"),
    "g_key_loyalty_checkin_failed": MessageLookupByLibrary.simpleMessage(
      "El registro falló",
    ),
    "g_key_loyalty_checkin_success": MessageLookupByLibrary.simpleMessage(
      "Registro confirmado en N42",
    ),
    "g_key_loyalty_copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "g_key_loyalty_daily_checkin": MessageLookupByLibrary.simpleMessage(
      "Registro diario",
    ),
    "g_key_loyalty_earn_points": m28,
    "g_key_loyalty_empty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "La clasificación está vacía",
    ),
    "g_key_loyalty_history": MessageLookupByLibrary.simpleMessage("Historial"),
    "g_key_loyalty_invite_description": MessageLookupByLibrary.simpleMessage(
      "Comparte tu código de invitación",
    ),
    "g_key_loyalty_invite_friends": MessageLookupByLibrary.simpleMessage(
      "Invita amigos",
    ),
    "g_key_loyalty_leaderboard": MessageLookupByLibrary.simpleMessage(
      "Clasificación",
    ),
    "g_key_loyalty_no_history": MessageLookupByLibrary.simpleMessage(
      "Sin historial de puntos",
    ),
    "g_key_loyalty_no_referrals": MessageLookupByLibrary.simpleMessage(
      "Aún no tienes invitaciones. Comparte tu código para comenzar.",
    ),
    "g_key_loyalty_no_rewards": MessageLookupByLibrary.simpleMessage(
      "No hay recompensas disponibles",
    ),
    "g_key_loyalty_no_tasks": MessageLookupByLibrary.simpleMessage(
      "No hay tareas disponibles",
    ),
    "g_key_loyalty_no_wallet": MessageLookupByLibrary.simpleMessage(
      "No hay cartera activa",
    ),
    "g_key_loyalty_offchain": MessageLookupByLibrary.simpleMessage(
      "Puntos fuera de la cadena",
    ),
    "g_key_loyalty_referral": MessageLookupByLibrary.simpleMessage(
      "Invitaciones",
    ),
    "g_key_loyalty_rewards": MessageLookupByLibrary.simpleMessage(
      "Recompensas",
    ),
    "g_key_loyalty_tasks": MessageLookupByLibrary.simpleMessage("Tareas"),
    "g_key_loyalty_title": MessageLookupByLibrary.simpleMessage("Puntos"),
    "g_key_loyalty_total_earned": MessageLookupByLibrary.simpleMessage(
      "Total ganado",
    ),
    "g_key_loyalty_unavailable": MessageLookupByLibrary.simpleMessage(
      "Servicio no disponible",
    ),
    "g_key_loyalty_used": MessageLookupByLibrary.simpleMessage("Usado"),
    "g_key_m_10": MessageLookupByLibrary.simpleMessage("facebook"),
    "g_key_m_11": MessageLookupByLibrary.simpleMessage("Gorjeo"),
    "g_key_m_14": MessageLookupByLibrary.simpleMessage("Reddit"),
    "g_key_m_15": MessageLookupByLibrary.simpleMessage("Navegador"),
    "g_key_m_16": MessageLookupByLibrary.simpleMessage("telegrama"),
    "g_key_m_17": MessageLookupByLibrary.simpleMessage("discordia"),
    "g_key_m_18": MessageLookupByLibrary.simpleMessage("youtube"),
    "g_key_m_19": MessageLookupByLibrary.simpleMessage("Instagram"),
    "g_key_m_2": MessageLookupByLibrary.simpleMessage("Capacidad de mercado"),
    "g_key_m_3": MessageLookupByLibrary.simpleMessage("Volumen de operaciones"),
    "g_key_m_4": MessageLookupByLibrary.simpleMessage("Suministro total"),
    "g_key_m_5": MessageLookupByLibrary.simpleMessage("En circulación"),
    "g_key_m_6": MessageLookupByLibrary.simpleMessage("Acerca de"),
    "g_key_m_7": MessageLookupByLibrary.simpleMessage("Más"),
    "g_key_m_8": MessageLookupByLibrary.simpleMessage("Enlaces"),
    "g_key_m_9": MessageLookupByLibrary.simpleMessage("Sitio Web"),
    "g_key_manage_chains": MessageLookupByLibrary.simpleMessage(
      "Administrar cadenas",
    ),
    "g_key_mining_available": MessageLookupByLibrary.simpleMessage(
      "Disponible",
    ),
    "g_key_mining_requires_staking": MessageLookupByLibrary.simpleMessage(
      "Requiere apostar",
    ),
    "g_key_mnemonic": MessageLookupByLibrary.simpleMessage(
      "Por favor, introduzca la frase semilla",
    ),
    "g_key_msgsign_btn": MessageLookupByLibrary.simpleMessage("Firmar"),
    "g_key_msgsign_empty": MessageLookupByLibrary.simpleMessage(
      "Por favor, ingrese un mensaje primero",
    ),
    "g_key_msgsign_failed": MessageLookupByLibrary.simpleMessage(
      "La firma falló",
    ),
    "g_key_msgsign_input_hint": MessageLookupByLibrary.simpleMessage(
      "Ingrese el mensaje para firmar",
    ),
    "g_key_msgsign_result": MessageLookupByLibrary.simpleMessage("Firma"),
    "g_key_msgsign_title": MessageLookupByLibrary.simpleMessage(
      "Firmar mensaje",
    ),
    "g_key_msgsign_unsupported": MessageLookupByLibrary.simpleMessage(
      "La firma de mensajes aún no está disponible para esta cadena",
    ),
    "g_key_msgsign_warning": MessageLookupByLibrary.simpleMessage(
      "Firme solo mensajes en los que confíe plenamente. Un mensaje malicioso podría utilizarse para autorizar acciones en su nombre.",
    ),
    "g_key_nft_141": MessageLookupByLibrary.simpleMessage("totales"),
    "g_key_nft_2": MessageLookupByLibrary.simpleMessage("Nombre"),
    "g_key_nft_220": MessageLookupByLibrary.simpleMessage("Volver"),
    "g_key_nft_41": MessageLookupByLibrary.simpleMessage("Transacción enviada"),
    "g_key_nft_address_invalid": MessageLookupByLibrary.simpleMessage(
      "Dirección de billetera no válida",
    ),
    "g_key_nft_balance": MessageLookupByLibrary.simpleMessage("Saldo"),
    "g_key_nft_burn_confirm": MessageLookupByLibrary.simpleMessage(
      "Esta acción es irreversible. El NFT se enviará a la dirección de quema.",
    ),
    "g_key_nft_burn_title": MessageLookupByLibrary.simpleMessage("Quemar NFT"),
    "g_key_nft_collection": MessageLookupByLibrary.simpleMessage("Colección"),
    "g_key_nft_contract": MessageLookupByLibrary.simpleMessage("Contrato"),
    "g_key_nft_description": MessageLookupByLibrary.simpleMessage(
      "Descripción",
    ),
    "g_key_nft_error_retry": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar los NFT. Toca para volver a intentarlo.",
    ),
    "g_key_nft_filter_all": MessageLookupByLibrary.simpleMessage("Todos"),
    "g_key_nft_filter_video": MessageLookupByLibrary.simpleMessage("Vídeo"),
    "g_key_nft_floor_price": MessageLookupByLibrary.simpleMessage("piso"),
    "g_key_nft_gallery": MessageLookupByLibrary.simpleMessage("Galería NFT"),
    "g_key_nft_hide_spam": MessageLookupByLibrary.simpleMessage("Ocultar spam"),
    "g_key_nft_inscription": MessageLookupByLibrary.simpleMessage(
      "Inscripción #",
    ),
    "g_key_nft_no_items": MessageLookupByLibrary.simpleMessage(
      "No se encontraron NFT",
    ),
    "g_key_nft_no_url": MessageLookupByLibrary.simpleMessage(
      "No hay ningún enlace del explorador disponible",
    ),
    "g_key_nft_no_video_support": MessageLookupByLibrary.simpleMessage(
      "No se admite la reproducción de vídeo",
    ),
    "g_key_nft_ordinals": MessageLookupByLibrary.simpleMessage("Ordinales"),
    "g_key_nft_ordinals_unsupported": MessageLookupByLibrary.simpleMessage(
      "Las transferencias de ordinales aún no son compatibles",
    ),
    "g_key_nft_quantity": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "g_key_nft_search_hint": MessageLookupByLibrary.simpleMessage(
      "Buscar por nombre o colección",
    ),
    "g_key_nft_send": MessageLookupByLibrary.simpleMessage("Enviar NFT"),
    "g_key_nft_send_sol_unsupported": MessageLookupByLibrary.simpleMessage(
      "Las transferencias de Solana NFT llegarán pronto",
    ),
    "g_key_nft_token_id": MessageLookupByLibrary.simpleMessage("ID de token"),
    "g_key_nft_type": MessageLookupByLibrary.simpleMessage("Tipo"),
    "g_key_nft_uncategorized": MessageLookupByLibrary.simpleMessage("Otros"),
    "g_key_passwords_not_match": MessageLookupByLibrary.simpleMessage(
      "Las contraseñas no coinciden",
    ),
    "g_key_perps_read_only": MessageLookupByLibrary.simpleMessage(
      "Datos de mercado de solo lectura. No se admite la colocación de órdenes en esta versión.",
    ),
    "g_key_personal_1": MessageLookupByLibrary.simpleMessage(
      "Seleccionar de la galería del teléfono",
    ),
    "g_key_pubkey": MessageLookupByLibrary.simpleMessage("Clave pública"),
    "g_key_receive_payment_request": MessageLookupByLibrary.simpleMessage(
      "Solicitud de pago",
    ),
    "g_key_receive_request_line": m29,
    "g_key_remove_network": MessageLookupByLibrary.simpleMessage(
      "Eliminar red",
    ),
    "g_key_remove_network_confirm": m30,
    "g_key_reset": MessageLookupByLibrary.simpleMessage("Reiniciar"),
    "g_key_retry": MessageLookupByLibrary.simpleMessage("Reintentar"),
    "g_key_scan_pay_unsupported": MessageLookupByLibrary.simpleMessage(
      "El token o la cadena de la solicitud de pago no están en esta cartera",
    ),
    "g_key_security_goplus_caution": MessageLookupByLibrary.simpleMessage(
      "Tenga precaución",
    ),
    "g_key_security_goplus_checking": MessageLookupByLibrary.simpleMessage(
      "Comprobando la seguridad del contrato...",
    ),
    "g_key_security_goplus_danger": MessageLookupByLibrary.simpleMessage(
      "Alto riesgo detectado",
    ),
    "g_key_security_goplus_powered_by": MessageLookupByLibrary.simpleMessage(
      "GoPlus",
    ),
    "g_key_security_goplus_safe": MessageLookupByLibrary.simpleMessage(
      "Contrato verificado seguro",
    ),
    "g_key_send_memo_hint": MessageLookupByLibrary.simpleMessage(
      "Memorándum/Nota",
    ),
    "g_key_send_memo_label": MessageLookupByLibrary.simpleMessage(
      "Memo/Nota (opcional)",
    ),
    "g_key_send_memo_too_long": m31,
    "g_key_share_code": MessageLookupByLibrary.simpleMessage(
      "Compartir código QR",
    ),
    "g_key_share_link": MessageLookupByLibrary.simpleMessage(
      "Compartir enlace",
    ),
    "g_key_share_method": MessageLookupByLibrary.simpleMessage(
      "Método compartir",
    ),
    "g_key_sim_balance_changes": MessageLookupByLibrary.simpleMessage(
      "Cambios estimados en el saldo",
    ),
    "g_key_sim_gas_estimate": m32,
    "g_key_sim_reverted": MessageLookupByLibrary.simpleMessage(
      "Es probable que la transacción falle",
    ),
    "g_key_sim_reverted_reason": m33,
    "g_key_sim_simulating": MessageLookupByLibrary.simpleMessage(
      "Simulando transacción…",
    ),
    "g_key_sim_success": MessageLookupByLibrary.simpleMessage(
      "Simulación de transacción aprobada",
    ),
    "g_key_sim_unavailable": MessageLookupByLibrary.simpleMessage(
      "Simulación no disponible para esta red",
    ),
    "g_key_squad": MessageLookupByLibrary.simpleMessage("Charla"),
    "g_key_stake_active": MessageLookupByLibrary.simpleMessage("Activo"),
    "g_key_stake_active_positions": MessageLookupByLibrary.simpleMessage(
      "Posiciones activas",
    ),
    "g_key_stake_amount": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "g_key_stake_amount_unstake": MessageLookupByLibrary.simpleMessage(
      "Monto a descontar",
    ),
    "g_key_stake_apy": MessageLookupByLibrary.simpleMessage("APY"),
    "g_key_stake_avg_apy": MessageLookupByLibrary.simpleMessage("APY promedio"),
    "g_key_stake_broadcast_unsupported": MessageLookupByLibrary.simpleMessage(
      "La transacción se ha creado, pero aún no se admite la transmisión desde la cartera para esta cadena.",
    ),
    "g_key_stake_commission": MessageLookupByLibrary.simpleMessage("Comisión"),
    "g_key_stake_d_unbond": m34,
    "g_key_stake_days_remaining": m35,
    "g_key_stake_estimated_daily": MessageLookupByLibrary.simpleMessage(
      "Est. Recompensa diaria",
    ),
    "g_key_stake_estimated_yearly": MessageLookupByLibrary.simpleMessage(
      "Est. Recompensa anual",
    ),
    "g_key_stake_go_to_swap": MessageLookupByLibrary.simpleMessage(
      "Ir a intercambiar",
    ),
    "g_key_stake_liquid_staking_label": MessageLookupByLibrary.simpleMessage(
      "Estaca líquida",
    ),
    "g_key_stake_liquid_tag": MessageLookupByLibrary.simpleMessage("Líquido"),
    "g_key_stake_liquid_unstake_desc": MessageLookupByLibrary.simpleMessage(
      "Su token líquido se puede negociar directamente en DEX. Utilice Swap para cambiarlo por el activo nativo.",
    ),
    "g_key_stake_min_stake": MessageLookupByLibrary.simpleMessage(
      "Apuesta Mínima",
    ),
    "g_key_stake_no_active_positions": MessageLookupByLibrary.simpleMessage(
      "No hay posiciones activas para quitar la apuesta",
    ),
    "g_key_stake_no_lock": MessageLookupByLibrary.simpleMessage(
      "sin cerradura",
    ),
    "g_key_stake_no_positions_yet": MessageLookupByLibrary.simpleMessage(
      "Aún no hay posiciones de apuesta",
    ),
    "g_key_stake_no_validators": MessageLookupByLibrary.simpleMessage(
      "No se encontraron validadores",
    ),
    "g_key_stake_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Dirección de billetera no disponible",
    ),
    "g_key_stake_overview": MessageLookupByLibrary.simpleMessage(
      "Descripción general de la apuesta total",
    ),
    "g_key_stake_positions": MessageLookupByLibrary.simpleMessage(
      "Mis Posiciones",
    ),
    "g_key_stake_protocols": MessageLookupByLibrary.simpleMessage("Protocolos"),
    "g_key_stake_rewards": MessageLookupByLibrary.simpleMessage("Recompensas"),
    "g_key_stake_search_validator": MessageLookupByLibrary.simpleMessage(
      "Buscar validadores...",
    ),
    "g_key_stake_select_a_validator": MessageLookupByLibrary.simpleMessage(
      "Seleccione un validador",
    ),
    "g_key_stake_select_position": MessageLookupByLibrary.simpleMessage(
      "Seleccione una posición para quitar la apuesta",
    ),
    "g_key_stake_select_validator": MessageLookupByLibrary.simpleMessage(
      "Seleccionar Validador",
    ),
    "g_key_stake_sort_by": MessageLookupByLibrary.simpleMessage("Ordenar por"),
    "g_key_stake_stake": MessageLookupByLibrary.simpleMessage("Apostar"),
    "g_key_stake_staked": MessageLookupByLibrary.simpleMessage("apostado"),
    "g_key_stake_start_staking": MessageLookupByLibrary.simpleMessage(
      "Empezar a apostar",
    ),
    "g_key_stake_submitted": MessageLookupByLibrary.simpleMessage(
      "Transacción de replantear enviada",
    ),
    "g_key_stake_title": MessageLookupByLibrary.simpleMessage("Replantear"),
    "g_key_stake_tx_prepared": MessageLookupByLibrary.simpleMessage(
      "Transacción preparada exitosamente",
    ),
    "g_key_stake_unbonding": MessageLookupByLibrary.simpleMessage(
      "Desvinculando",
    ),
    "g_key_stake_unbonding_warning": m36,
    "g_key_stake_unstake": MessageLookupByLibrary.simpleMessage(
      "Retirar Apuesta",
    ),
    "g_key_stake_updating": MessageLookupByLibrary.simpleMessage(
      "Actualizando...",
    ),
    "g_key_stake_validator": MessageLookupByLibrary.simpleMessage("Validador"),
    "g_key_stake_you_receive": MessageLookupByLibrary.simpleMessage(
      "Recibirás",
    ),
    "g_key_t_1": MessageLookupByLibrary.simpleMessage("Completado"),
    "g_key_t_15": MessageLookupByLibrary.simpleMessage("Precio del gas"),
    "g_key_t_16": MessageLookupByLibrary.simpleMessage("Tarifa máxima de gas"),
    "g_key_t_17": MessageLookupByLibrary.simpleMessage("Tarifa máxima por gas"),
    "g_key_t_2": MessageLookupByLibrary.simpleMessage("Pendiente"),
    "g_key_t_29": m37,
    "g_key_t_3": MessageLookupByLibrary.simpleMessage("Error"),
    "g_key_t_31": MessageLookupByLibrary.simpleMessage("Continuar"),
    "g_key_t_32": MessageLookupByLibrary.simpleMessage(
      "Contraseña de la Wallet",
    ),
    "g_key_t_34": MessageLookupByLibrary.simpleMessage(
      "Contraseña de Wallet incorrecta",
    ),
    "g_key_t_35": MessageLookupByLibrary.simpleMessage(
      "Por favor ingresa la contraseña de la Wallet",
    ),
    "g_key_t_36": MessageLookupByLibrary.simpleMessage(
      "Precio de la tarifa de gas",
    ),
    "g_key_t_37": MessageLookupByLibrary.simpleMessage(
      "El promedio de la tarifa de gas del último bloque",
    ),
    "g_key_t_4": MessageLookupByLibrary.simpleMessage("Trasferencia"),
    "g_key_t_43": MessageLookupByLibrary.simpleMessage(
      "Ingrese un número entero mayor que 0.",
    ),
    "g_key_t_44": MessageLookupByLibrary.simpleMessage(
      "Error al obtener datos",
    ),
    "g_key_t_45": m38,
    "g_key_t_46": MessageLookupByLibrary.simpleMessage(
      "Verificar la dirección de recepción de la cuenta",
    ),
    "g_key_t_47": MessageLookupByLibrary.simpleMessage("Buscar"),
    "g_key_t_49": MessageLookupByLibrary.simpleMessage("Sin cuenta"),
    "g_key_t_5": MessageLookupByLibrary.simpleMessage("Transferencia"),
    "g_key_t_50": MessageLookupByLibrary.simpleMessage("Dirección no válida"),
    "g_key_t_51": MessageLookupByLibrary.simpleMessage(
      "Verificación de cuenta exitosa",
    ),
    "g_key_t_52": m39,
    "g_key_t_6": MessageLookupByLibrary.simpleMessage("Gas usado"),
    "g_key_t_7": MessageLookupByLibrary.simpleMessage("gasolina"),
    "g_key_token_discovery_add": MessageLookupByLibrary.simpleMessage("Añadir"),
    "g_key_token_discovery_add_selected": m40,
    "g_key_token_discovery_added": MessageLookupByLibrary.simpleMessage(
      "Ficha agregada",
    ),
    "g_key_token_discovery_banner": m41,
    "g_key_token_discovery_deselect_all": MessageLookupByLibrary.simpleMessage(
      "Deseleccionar todo",
    ),
    "g_key_token_discovery_empty": MessageLookupByLibrary.simpleMessage(
      "No se encontraron nuevos tokens",
    ),
    "g_key_token_discovery_ignore": MessageLookupByLibrary.simpleMessage(
      "ignorar",
    ),
    "g_key_token_discovery_select_all": MessageLookupByLibrary.simpleMessage(
      "Seleccionar todo",
    ),
    "g_key_token_discovery_title": MessageLookupByLibrary.simpleMessage(
      "Fichas descubiertas",
    ),
    "g_key_ton_jetton_fee_needed": m42,
    "g_key_ton_recipient_is_jetton_wallet":
        MessageLookupByLibrary.simpleMessage(
          "Esta dirección pertenece a un contrato de cartera Jetton. Los tokens que se envíen allí no se podrán recuperar. Introduce la dirección de la cartera TON del destinatario.",
        ),
    "g_key_tran_1": MessageLookupByLibrary.simpleMessage(
      "Historial de transacciones",
    ),
    "g_key_tran_4": MessageLookupByLibrary.simpleMessage(
      "Detalle de transacción",
    ),
    "g_key_tran_6": MessageLookupByLibrary.simpleMessage(
      "Por favor, vea los recibos de transacciones en el historial",
    ),
    "g_key_tran_7": MessageLookupByLibrary.simpleMessage("Monto gastado"),
    "g_key_tran_8": MessageLookupByLibrary.simpleMessage("Obtener monto"),
    "g_key_tx_filter_date_from": MessageLookupByLibrary.simpleMessage(
      "Fecha de inicio",
    ),
    "g_key_tx_filter_date_range": MessageLookupByLibrary.simpleMessage(
      "Rango de fechas",
    ),
    "g_key_tx_filter_date_to": MessageLookupByLibrary.simpleMessage(
      "Fecha de finalización",
    ),
    "g_key_tx_filter_direction": MessageLookupByLibrary.simpleMessage(
      "Dirección",
    ),
    "g_key_tx_no_results": MessageLookupByLibrary.simpleMessage(
      "Ninguna transacción coincide con su filtro",
    ),
    "g_key_uuid": MessageLookupByLibrary.simpleMessage("UUID"),
    "g_key_v_k1": MessageLookupByLibrary.simpleMessage(
      "Encontrar la última versión",
    ),
    "g_key_v_k2": MessageLookupByLibrary.simpleMessage(
      "Actualizar inmediatamente",
    ),
    "g_key_v_k3": MessageLookupByLibrary.simpleMessage(
      "Nueva versión encontrada",
    ),
    "g_key_v_k4": MessageLookupByLibrary.simpleMessage("Ya la última versión"),
    "g_key_wallet_c10": MessageLookupByLibrary.simpleMessage(
      "Ver frase inicial",
    ),
    "g_key_wallet_c12": MessageLookupByLibrary.simpleMessage(
      "Ahora intenta poner tu frase inicial nuevamente.",
    ),
    "g_key_wallet_c13": MessageLookupByLibrary.simpleMessage("Importar cuenta"),
    "g_key_wallet_c14": MessageLookupByLibrary.simpleMessage("Crear cuenta"),
    "g_key_wallet_c15": MessageLookupByLibrary.simpleMessage("¡Ya terminaste!"),
    "g_key_wallet_c16": MessageLookupByLibrary.simpleMessage(
      "Ahora puedes disfrutar plenamente de tu billetera.",
    ),
    "g_key_wallet_c17": MessageLookupByLibrary.simpleMessage("Comenzar"),
    "g_key_wallet_c18": MessageLookupByLibrary.simpleMessage(
      "Saltar por ahora",
    ),
    "g_key_wallet_c19": MessageLookupByLibrary.simpleMessage(
      "Puede omitir la copia de seguridad de la frase inicial por ahora y volver a hacerlo en Configuración en cualquier momento si lo necesita.",
    ),
    "g_key_wallet_c21": MessageLookupByLibrary.simpleMessage(
      "Crear directamente",
    ),
    "g_key_wallet_c22": MessageLookupByLibrary.simpleMessage(
      "Creación exitosa",
    ),
    "g_key_wallet_c23": MessageLookupByLibrary.simpleMessage(
      "Si deseas verificar los detalles de tu billetera o exportar el almacén de claves, puedes ir a la barra lateral > Administrar billetera",
    ),
    "g_key_wallet_c24": MessageLookupByLibrary.simpleMessage(
      "Exportar mi almacén de claves",
    ),
    "g_key_wallet_c25": MessageLookupByLibrary.simpleMessage(
      "Asegura tu billetera haciendo una copia de seguridad",
    ),
    "g_key_wallet_c26": MessageLookupByLibrary.simpleMessage(
      "Un almacén de claves es un depósito de certificados de seguridad y claves privadas asociadas.",
    ),
    "g_key_wallet_c27": MessageLookupByLibrary.simpleMessage(
      "Paso 1: Ve a Administrar Monedero.",
    ),
    "g_key_wallet_c28": MessageLookupByLibrary.simpleMessage(
      "Paso 2: Seleccione la dirección de la billetera.",
    ),
    "g_key_wallet_c29": MessageLookupByLibrary.simpleMessage(
      "Paso 3: Presione Exportar almacén de claves.",
    ),
    "g_key_wallet_c30": MessageLookupByLibrary.simpleMessage(
      "Ir a Administrar Cartera",
    ),
    "g_key_wallet_c31": MessageLookupByLibrary.simpleMessage(
      "Volver a la página de inicio",
    ),
    "g_key_wallet_c32": MessageLookupByLibrary.simpleMessage(
      "Agregar billetera",
    ),
    "g_key_wallet_c33": MessageLookupByLibrary.simpleMessage(
      "Crear una billetera usando una frase inicial.",
    ),
    "g_key_wallet_c34": MessageLookupByLibrary.simpleMessage(
      "Ingrese un nombre de billetera",
    ),
    "g_key_wallet_c35": MessageLookupByLibrary.simpleMessage(
      "¡No ha realizado una copia de seguridad de la frase inicial de su billetera!",
    ),
    "g_key_wallet_c36": MessageLookupByLibrary.simpleMessage(
      "Realizar copia de seguridad ahora",
    ),
    "g_key_wallet_c37": MessageLookupByLibrary.simpleMessage(
      "Establecer contraseña de billetera",
    ),
    "g_key_wallet_c38": MessageLookupByLibrary.simpleMessage(
      "Realizar copia de seguridad de billetera",
    ),
    "g_key_wallet_c39": MessageLookupByLibrary.simpleMessage(
      "Registre la siguiente frase inicial",
    ),
    "g_key_wallet_c4": MessageLookupByLibrary.simpleMessage("Iniciar"),
    "g_key_wallet_c40": MessageLookupByLibrary.simpleMessage(
      "Los dispositivos conectados a Internet pueden exponer su información. Le recomendamos que anote la frase inicial y la guarde de forma segura.",
    ),
    "g_key_wallet_c41": MessageLookupByLibrary.simpleMessage(
      "Advertencia: No revele su frase inicial a nadie. N42Wallet nunca le solicitará esta información. Tenga cuidado. Tenga mucho cuidado y guárdela de forma segura sin conexión. Si su frase inicial queda expuesta, puede perder todos sus activos y no poder recuperarlos.",
    ),
    "g_key_wallet_c42": MessageLookupByLibrary.simpleMessage(
      "Advertencia: la frase inicial es la única forma de recuperar los activos de su billetera.",
    ),
    "g_key_wallet_c43": MessageLookupByLibrary.simpleMessage("Siguiente paso"),
    "g_key_wallet_c44": MessageLookupByLibrary.simpleMessage(
      "Haga clic para ver la frase inicial",
    ),
    "g_key_wallet_c45": MessageLookupByLibrary.simpleMessage(
      "Asegúrese de que no haya otras personas ni cámaras cerca",
    ),
    "g_key_wallet_c46": MessageLookupByLibrary.simpleMessage(
      "Confirmar frase inicial",
    ),
    "g_key_wallet_c47": MessageLookupByLibrary.simpleMessage(
      "Información de la billetera",
    ),
    "g_key_wallet_c48": MessageLookupByLibrary.simpleMessage(
      "Nombre de la billetera",
    ),
    "g_key_wallet_c49": MessageLookupByLibrary.simpleMessage(
      "¡Primero haga una copia de seguridad de la frase inicial de su billetera!",
    ),
    "g_key_wallet_c6": MessageLookupByLibrary.simpleMessage(
      "Comprobar frase inicial",
    ),
    "g_key_wallet_c7": MessageLookupByLibrary.simpleMessage(
      "Ahora ingresa tu frase inicial.",
    ),
    "g_key_wallet_c8": MessageLookupByLibrary.simpleMessage("Establecer frase"),
    "g_key_wallet_c9": MessageLookupByLibrary.simpleMessage(
      "Asegúrese de registrar su frase inicial y almacenarla de forma segura. La necesitará para importar o recuperar su billetera de criptomonedas.",
    ),
    "g_key_wallet_edit": MessageLookupByLibrary.simpleMessage("Editar Wallet"),
    "g_key_wallet_k25": MessageLookupByLibrary.simpleMessage("Hora"),
    "g_key_wallet_k33": MessageLookupByLibrary.simpleMessage("Resultado"),
    "g_key_wallet_k37": MessageLookupByLibrary.simpleMessage(
      "Hash de transacción",
    ),
    "g_key_wallet_k47": MessageLookupByLibrary.simpleMessage("Agregar"),
    "g_key_wallet_k53": MessageLookupByLibrary.simpleMessage("Ruta"),
    "g_key_wallet_k54": MessageLookupByLibrary.simpleMessage("Bloquear"),
    "g_key_wallet_k55": MessageLookupByLibrary.simpleMessage("Valor"),
    "g_key_wallet_k56": MessageLookupByLibrary.simpleMessage("Mientras tanto"),
    "g_key_wallet_k57": MessageLookupByLibrary.simpleMessage("Acelerar"),
    "g_key_wallet_k58": MessageLookupByLibrary.simpleMessage("Nota"),
    "g_key_wallet_m1": m43,
    "g_key_wallet_m19": m44,
    "g_key_wallet_m2": MessageLookupByLibrary.simpleMessage(
      "El token actual no ha sido agregado.",
    ),
    "g_key_wallet_m21": MessageLookupByLibrary.simpleMessage(
      "Ingresa tu frase semilla con palabras separadas por espacios",
    ),
    "g_key_wallet_m22": MessageLookupByLibrary.simpleMessage("Importar Wallet"),
    "g_key_wallet_m3": m45,
    "g_key_wallet_m4": MessageLookupByLibrary.simpleMessage(
      "El saldo actual de tokens es insuficiente.",
    ),
    "g_key_wallet_m5": m46,
    "g_key_wallet_m6": MessageLookupByLibrary.simpleMessage("Error de firma"),
    "g_key_wallet_manage": MessageLookupByLibrary.simpleMessage(
      "Administrar Wallet",
    ),
    "g_key_wallet_tx_replace_hint": MessageLookupByLibrary.simpleMessage(
      "Se transmitirá una transacción de reemplazo con el mismo nonce y aproximadamente un 20 % más de gas. Solo surtirá efecto mientras la original aún esté pendiente.",
    ),
    "g_key_wallet_tx_replace_submitted": MessageLookupByLibrary.simpleMessage(
      "Se ha enviado la transacción de reemplazo",
    ),
    "g_key_wallet_tx_speedup": MessageLookupByLibrary.simpleMessage("Acelerar"),
    "g_key_watch_address_hint": MessageLookupByLibrary.simpleMessage(
      "Ingrese la dirección de Ethereum (0x...)",
    ),
    "g_key_watch_only_cant_send": MessageLookupByLibrary.simpleMessage(
      "La billetera de solo reloj no puede enviar ni firmar transacciones",
    ),
    "g_key_watch_wallet": MessageLookupByLibrary.simpleMessage(
      "Cartera de reloj",
    ),
    "g_key_watch_wallet_desc": MessageLookupByLibrary.simpleMessage(
      "Realice un seguimiento de cualquier dirección EVM sin clave privada",
    ),
    "g_key_xml_0": MessageLookupByLibrary.simpleMessage("Reservado"),
    "g_key_xml_1": MessageLookupByLibrary.simpleMessage("Reserva base"),
    "g_key_xml_11": m47,
    "g_key_xml_2": MessageLookupByLibrary.simpleMessage("Reserva incremental"),
    "g_key_xml_22": m48,
    "g_key_xml_3": MessageLookupByLibrary.simpleMessage(
      "Cantidad de objetos poseídos",
    ),
    "g_key_xml_33": m49,
    "g_key_xml_4": MessageLookupByLibrary.simpleMessage(
      "Cómo calcular el monto total reservado",
    ),
    "g_key_xml_44": MessageLookupByLibrary.simpleMessage(
      "Reserva total = Reserva base + (Cantidad de objetos poseídos × Reserva incremental)",
    ),
    "g_live_ended": MessageLookupByLibrary.simpleMessage(
      "La transmisión en vivo ha finalizado",
    ),
    "g_live_enter_room_failed": m50,
    "g_live_follow": MessageLookupByLibrary.simpleMessage("Seguir"),
    "g_live_follow_wip": MessageLookupByLibrary.simpleMessage(
      "Función de seguir próximamente",
    ),
    "g_lock_key1": MessageLookupByLibrary.simpleMessage("Touch ID y Face ID"),
    "g_lock_key16": MessageLookupByLibrary.simpleMessage("Contraseña gestual"),
    "g_lock_key17": MessageLookupByLibrary.simpleMessage(
      "Establecer contraseña gestual",
    ),
    "g_lock_key18": MessageLookupByLibrary.simpleMessage(
      "Dibuja tu patrón gestual",
    ),
    "g_lock_key19": MessageLookupByLibrary.simpleMessage(
      "Confirma tu patrón gestual",
    ),
    "g_lock_key20": MessageLookupByLibrary.simpleMessage(
      "Dibuja el patrón gestual actual",
    ),
    "g_lock_key21": m51,
    "g_lock_key22": MessageLookupByLibrary.simpleMessage(
      "Restablecer contraseña gestual",
    ),
    "g_lock_key23": MessageLookupByLibrary.simpleMessage(
      "Demasiados intentos fallidos, inténtalo de nuevo",
    ),
    "g_lock_key24": MessageLookupByLibrary.simpleMessage(
      "¿Agregar contraseña de billetera?",
    ),
    "g_lock_key25": m52,
    "g_lock_key26": MessageLookupByLibrary.simpleMessage(
      "Verificación de transferencia",
    ),
    "g_lock_key27": MessageLookupByLibrary.simpleMessage(
      "Requiere autenticación biométrica (Face ID / huella dactilar) para confirmar cada transferencia de cartera.",
    ),
    "g_lock_key28": MessageLookupByLibrary.simpleMessage(
      "Contraseña gestual no establecida",
    ),
    "g_lock_key29": MessageLookupByLibrary.simpleMessage(
      "Se requiere autenticación gestual para confirmar cada transferencia.",
    ),
    "g_lock_key5": MessageLookupByLibrary.simpleMessage("Exitoso"),
    "g_lock_key6": MessageLookupByLibrary.simpleMessage("Error"),
    "g_lock_key7": MessageLookupByLibrary.simpleMessage(
      "El reconocimiento biométrico no está habilitado",
    ),
    "g_lock_key8": MessageLookupByLibrary.simpleMessage(
      "¿Agregar verificación biométrica?",
    ),
    "g_market_30d_change": MessageLookupByLibrary.simpleMessage("Cambio 30D"),
    "g_market_7d_change": MessageLookupByLibrary.simpleMessage("Cambio 7D"),
    "g_market_ath": MessageLookupByLibrary.simpleMessage("ATH"),
    "g_market_atl": MessageLookupByLibrary.simpleMessage("ATL"),
    "g_market_depth": MessageLookupByLibrary.simpleMessage(
      "Profundidad del mercado",
    ),
    "g_market_empty_watchlist": MessageLookupByLibrary.simpleMessage(
      "Aún no hay lista de seguimiento",
    ),
    "g_market_fdv": MessageLookupByLibrary.simpleMessage("FDV"),
    "g_market_high_24h": MessageLookupByLibrary.simpleMessage("Alta 24H"),
    "g_market_liquidity_score": MessageLookupByLibrary.simpleMessage(
      "Puntuación de liquidez",
    ),
    "g_market_low_24h": MessageLookupByLibrary.simpleMessage("Bajo 24H"),
    "g_market_news": MessageLookupByLibrary.simpleMessage("Noticias"),
    "g_market_no_chart": MessageLookupByLibrary.simpleMessage(
      "Sin datos del gráfico",
    ),
    "g_market_no_results": MessageLookupByLibrary.simpleMessage(
      "Sin resultados",
    ),
    "g_market_rank": MessageLookupByLibrary.simpleMessage("Rango"),
    "g_market_search": MessageLookupByLibrary.simpleMessage("Buscar"),
    "g_market_search_hint": MessageLookupByLibrary.simpleMessage(
      "Buscar monedas...",
    ),
    "g_market_trending": MessageLookupByLibrary.simpleMessage("Tendencia"),
    "g_market_watchlist": MessageLookupByLibrary.simpleMessage(
      "Lista de seguimiento",
    ),
    "g_memo_pending_dismiss": MessageLookupByLibrary.simpleMessage(
      "Dejar de esperar",
    ),
    "g_memo_pending_dismissed": MessageLookupByLibrary.simpleMessage(
      "Ya puedes volver a enviar. La transacción anterior se sigue comprobando.",
    ),
    "g_memo_pending_keep_waiting": MessageLookupByLibrary.simpleMessage(
      "Seguir esperando",
    ),
    "g_memo_pending_unknown_body": MessageLookupByLibrary.simpleMessage(
      "Una transferencia anterior desde esta dirección no se ha confirmado y todavía no se puede determinar su resultado, por lo que las nuevas transferencias están bloqueadas. Si dejas de esperarla, seguirá en tu historial como pendiente y se seguirá comprobando. Advertencia: aún puede completarse en la cadena, así que si vuelves a enviar podrías pagar dos veces. Comprueba primero la transacción anterior en un explorador de bloques.",
    ),
    "g_memo_pending_unknown_title": MessageLookupByLibrary.simpleMessage(
      "Estado de la transacción anterior desconocido",
    ),
    "g_mining_inactivity_warning": MessageLookupByLibrary.simpleMessage(
      "La puntuación de inactividad del validador es alta. Verifique el estado de su nodo para evitar penalizaciones.",
    ),
    "g_mining_key20": MessageLookupByLibrary.simpleMessage("¿Desbloquear N?"),
    "g_mining_key31": MessageLookupByLibrary.simpleMessage(
      "Registro de actividad de verificación en la nube",
    ),
    "g_mining_key33": MessageLookupByLibrary.simpleMessage(
      "Configuración de verificación",
    ),
    "g_mining_key34": MessageLookupByLibrary.simpleMessage(
      "Música de verificación de fondo",
    ),
    "g_mining_key35": MessageLookupByLibrary.simpleMessage("Predeterminado"),
    "g_mining_key36": MessageLookupByLibrary.simpleMessage("Silenciar"),
    "g_mining_key37": MessageLookupByLibrary.simpleMessage(
      "Cuando la verificación en segundo plano está habilitada, la música se reproducirá en segundo plano. Si la música se detiene, la verificación también se detendrá.",
    ),
    "g_mining_key38": MessageLookupByLibrary.simpleMessage("Tu nivel"),
    "g_mining_key46": MessageLookupByLibrary.simpleMessage(
      "La configuración requiere una pequeña cantidad de gas.",
    ),
    "g_mining_key60": MessageLookupByLibrary.simpleMessage(
      "Te has unido exitosamente a un Nodo de Grupo en N42Wallet. Comparte el enlace para invitar a tus amigos, activar el nodo y comenzar a verificar.",
    ),
    "g_mining_key61": MessageLookupByLibrary.simpleMessage(
      "Compartir con amigos",
    ),
    "g_mining_key62": MessageLookupByLibrary.simpleMessage("Continuar"),
    "g_mining_key63": m53,
    "g_mining_key73": m54,
    "g_mining_key74": MessageLookupByLibrary.simpleMessage(
      "Acabo de configurar un nodo en @N42aWallet y comencé a verificar en dispositivos móviles. ¡Únete a mí! ¡El futuro descentralizado es móvil!",
    ),
    "g_mining_key76": m55,
    "g_mining_key82": MessageLookupByLibrary.simpleMessage("minerales"),
    "g_mining_key83": MessageLookupByLibrary.simpleMessage("Nodo"),
    "g_mining_key84": MessageLookupByLibrary.simpleMessage("Red"),
    "g_mining_key85": MessageLookupByLibrary.simpleMessage(
      "Cambie entre testnet y mainnet para minería en la nube.",
    ),
    "g_mining_key86": MessageLookupByLibrary.simpleMessage(
      "Canje disponible después de los 768.",
    ),
    "g_mining_key87": MessageLookupByLibrary.simpleMessage(
      "Las solicitudes anteriores no se procesarán.",
    ),
    "g_mining_key_1": MessageLookupByLibrary.simpleMessage("Inicio"),
    "g_mining_key_10": MessageLookupByLibrary.simpleMessage(
      "La recompensa de hoy",
    ),
    "g_mining_key_100": MessageLookupByLibrary.simpleMessage(
      "Trate los datos a continuación como una llave importante. Le recomendamos copiarlos y guardarlos de inmediato en un lugar de confianza.",
    ),
    "g_mining_key_101": MessageLookupByLibrary.simpleMessage("Copiar datos"),
    "g_mining_key_102": MessageLookupByLibrary.simpleMessage("Inactivo"),
    "g_mining_key_104": MessageLookupByLibrary.simpleMessage(
      "Importación exitosa",
    ),
    "g_mining_key_105": MessageLookupByLibrary.simpleMessage(
      "¡Los datos cifrados no pueden estar vacíos!",
    ),
    "g_mining_key_106": MessageLookupByLibrary.simpleMessage(
      "¡La contraseña no puede estar vacía!",
    ),
    "g_mining_key_107": MessageLookupByLibrary.simpleMessage(
      "Error de descifrado. ¡Comprueba si la contraseña es correcta!",
    ),
    "g_mining_key_108": MessageLookupByLibrary.simpleMessage(
      "¡Formato de datos cifrados no compatible!",
    ),
    "g_mining_key_109": m56,
    "g_mining_key_11": MessageLookupByLibrary.simpleMessage(
      "Recompensas de ayer",
    ),
    "g_mining_key_110": MessageLookupByLibrary.simpleMessage("Datos cifrados"),
    "g_mining_key_111": MessageLookupByLibrary.simpleMessage(
      "Importar archivos",
    ),
    "g_mining_key_112": MessageLookupByLibrary.simpleMessage(
      "Por favor, introduzca datos cifrados.",
    ),
    "g_mining_key_113": MessageLookupByLibrary.simpleMessage("Importador..."),
    "g_mining_key_114": MessageLookupByLibrary.simpleMessage("Confirmación"),
    "g_mining_key_115": MessageLookupByLibrary.simpleMessage(
      "El canje tarda un poco, ¡por favor espera un momento!",
    ),
    "g_mining_key_116": m57,
    "g_mining_key_12": MessageLookupByLibrary.simpleMessage(
      "La recompensa se acumula diariamente y solo se envía a tu Wallet N cuando alcanza ~0.5 N.",
    ),
    "g_mining_key_13": MessageLookupByLibrary.simpleMessage(
      "Recompensas totales",
    ),
    "g_mining_key_14": MessageLookupByLibrary.simpleMessage("Valor extraído"),
    "g_mining_key_15": MessageLookupByLibrary.simpleMessage(
      "Detalle de la tarea",
    ),
    "g_mining_key_19": MessageLookupByLibrary.simpleMessage("Resumen"),
    "g_mining_key_2": MessageLookupByLibrary.simpleMessage("Actividades"),
    "g_mining_key_20": MessageLookupByLibrary.simpleMessage(
      "Valor total extraído",
    ),
    "g_mining_key_21": MessageLookupByLibrary.simpleMessage(
      "Verificación desde",
    ),
    "g_mining_key_23": MessageLookupByLibrary.simpleMessage(
      "Número de beneficios",
    ),
    "g_mining_key_24": MessageLookupByLibrary.simpleMessage("Valor verificado"),
    "g_mining_key_31": MessageLookupByLibrary.simpleMessage(
      "Seleccionar planes",
    ),
    "g_mining_key_32": MessageLookupByLibrary.simpleMessage(
      "Período de desbloqueo: Desbloqueable en cualquier momento",
    ),
    "g_mining_key_33": MessageLookupByLibrary.simpleMessage(
      "Recompensa máxima anual",
    ),
    "g_mining_key_34": MessageLookupByLibrary.simpleMessage(
      "Distribución de recompensas",
    ),
    "g_mining_key_35": MessageLookupByLibrary.simpleMessage("Límite diario"),
    "g_mining_key_36": MessageLookupByLibrary.simpleMessage("Velocidad"),
    "g_mining_key_37": MessageLookupByLibrary.simpleMessage(
      "Planes de verificación",
    ),
    "g_mining_key_38": MessageLookupByLibrary.simpleMessage(
      "Seleccione el método de pago",
    ),
    "g_mining_key_39": MessageLookupByLibrary.simpleMessage("Métodos de pago"),
    "g_mining_key_40": MessageLookupByLibrary.simpleMessage("Pagar usando N"),
    "g_mining_key_42": MessageLookupByLibrary.simpleMessage(
      "Saldo de la Wallet",
    ),
    "g_mining_key_43": MessageLookupByLibrary.simpleMessage(
      "No tienes suficiente N para esta transacción",
    ),
    "g_mining_key_45": MessageLookupByLibrary.simpleMessage(
      "¿Estás seguro de que quieres saltarte?",
    ),
    "g_mining_key_46": MessageLookupByLibrary.simpleMessage(
      "No recibirás ninguna recompensa de verificación hasta que elijas 1 de los planes.",
    ),
    "g_mining_key_47": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "g_mining_key_48": MessageLookupByLibrary.simpleMessage("recompensa"),
    "g_mining_key_49": MessageLookupByLibrary.simpleMessage("Ver más"),
    "g_mining_key_5": MessageLookupByLibrary.simpleMessage(
      "Estado de verificación",
    ),
    "g_mining_key_50": MessageLookupByLibrary.simpleMessage("para desbloquear"),
    "g_mining_key_52": MessageLookupByLibrary.simpleMessage("Saltar"),
    "g_mining_key_58": MessageLookupByLibrary.simpleMessage("Últimos 7 días"),
    "g_mining_key_59": MessageLookupByLibrary.simpleMessage(
      "Recompensas acumuladas",
    ),
    "g_mining_key_6": MessageLookupByLibrary.simpleMessage(
      "Bloquea los N para comenzar a extraer recompensas.",
    ),
    "g_mining_key_60": MessageLookupByLibrary.simpleMessage(
      "Recompensas recibidas",
    ),
    "g_mining_key_61": MessageLookupByLibrary.simpleMessage("Avanzado"),
    "g_mining_key_62": MessageLookupByLibrary.simpleMessage("Entrada"),
    "g_mining_key_63": MessageLookupByLibrary.simpleMessage("profesional"),
    "g_mining_key_64": MessageLookupByLibrary.simpleMessage("NODO COMPLETO"),
    "g_mining_key_65": MessageLookupByLibrary.simpleMessage("MINUTOS/DÍA"),
    "g_mining_key_66": MessageLookupByLibrary.simpleMessage("Nodo Avanzado"),
    "g_mining_key_67": MessageLookupByLibrary.simpleMessage("Nodo De Entrada"),
    "g_mining_key_68": MessageLookupByLibrary.simpleMessage("Nodo Pro"),
    "g_mining_key_69": MessageLookupByLibrary.simpleMessage(
      "500 bloques/día ~ 70 minutos",
    ),
    "g_mining_key_7": MessageLookupByLibrary.simpleMessage(
      "Fecha de desbloqueo",
    ),
    "g_mining_key_70": MessageLookupByLibrary.simpleMessage(
      "100 bloques/día ~ 15 minutos",
    ),
    "g_mining_key_71": m58,
    "g_mining_key_72": MessageLookupByLibrary.simpleMessage(
      "128 segundos por verificación",
    ),
    "g_mining_key_74": MessageLookupByLibrary.simpleMessage(
      "La cadena de pruebas se está actualizando y los bloques no se pueden verificar temporalmente.",
    ),
    "g_mining_key_75": MessageLookupByLibrary.simpleMessage(
      "Si no se completan las tareas durante cuatro días consecutivos, no se obtendrán ganancias y existe el riesgo de recibir una penalización.",
    ),
    "g_mining_key_76": MessageLookupByLibrary.simpleMessage(
      "Puntuación de riesgo",
    ),
    "g_mining_key_77": MessageLookupByLibrary.simpleMessage("canjear"),
    "g_mining_key_78": MessageLookupByLibrary.simpleMessage(
      "Guarde primero el par de claves pública y privada del verificador.",
    ),
    "g_mining_key_79": MessageLookupByLibrary.simpleMessage("Exportar"),
    "g_mining_key_8": MessageLookupByLibrary.simpleMessage(
      "Hora de verificación de hoy",
    ),
    "g_mining_key_80": MessageLookupByLibrary.simpleMessage(
      "Fondos insuficientes para la transferencia.",
    ),
    "g_mining_key_81": MessageLookupByLibrary.simpleMessage(
      "Lista de validadores",
    ),
    "g_mining_key_82": MessageLookupByLibrary.simpleMessage(
      "Validador de importación",
    ),
    "g_mining_key_83": MessageLookupByLibrary.simpleMessage(
      "El validador ya existe",
    ),
    "g_mining_key_84": MessageLookupByLibrary.simpleMessage("Riesgo bajo"),
    "g_mining_key_85": MessageLookupByLibrary.simpleMessage(
      "Riesgo moderadamente",
    ),
    "g_mining_key_86": MessageLookupByLibrary.simpleMessage(
      "Recompensas de los últimos 7 días",
    ),
    "g_mining_key_87": MessageLookupByLibrary.simpleMessage("Riesgo alto"),
    "g_mining_key_88": MessageLookupByLibrary.simpleMessage(
      "El contrato se está cargando y no se puede verificar en este momento. ¡Espere un momento!",
    ),
    "g_mining_key_89": MessageLookupByLibrary.simpleMessage(
      "Consejos de seguridad",
    ),
    "g_mining_key_9": MessageLookupByLibrary.simpleMessage(
      "Verificación en segundo plano",
    ),
    "g_mining_key_90": MessageLookupByLibrary.simpleMessage(
      "Mantenga su clave privada o frase mnemotécnica segura.",
    ),
    "g_mining_key_91": MessageLookupByLibrary.simpleMessage(
      "Su clave privada o frase mnemotécnica es la única credencial para acceder a los activos de su billetera.",
    ),
    "g_mining_key_92": MessageLookupByLibrary.simpleMessage(
      "Guárdela en un lugar seguro (papel, administrador de contraseñas, etc.).",
    ),
    "g_mining_key_93": MessageLookupByLibrary.simpleMessage(
      "No tome capturas de pantalla, no las suba a internet ni las comparta con nadie.",
    ),
    "g_mining_key_94": MessageLookupByLibrary.simpleMessage(
      "Una vez perdida o comprometida, los activos de su billetera no se pueden recuperar.",
    ),
    "g_mining_key_95": MessageLookupByLibrary.simpleMessage(
      "Confirmar y guardar",
    ),
    "g_mining_key_96": MessageLookupByLibrary.simpleMessage(
      "Establezca una contraseña y encripte",
    ),
    "g_mining_key_97": MessageLookupByLibrary.simpleMessage(
      "Por favor, introduzca la contraseña de cifrado",
    ),
    "g_mining_key_98": m59,
    "g_mining_key_99": MessageLookupByLibrary.simpleMessage(
      "Vuelve a introducir tu contraseña para asegurarte de que es correcta",
    ),
    "g_mining_node_key1": MessageLookupByLibrary.simpleMessage(
      "Detalle Nodo Completo",
    ),
    "g_mining_node_key2": MessageLookupByLibrary.simpleMessage("ID de Nodo"),
    "g_mining_node_key3": MessageLookupByLibrary.simpleMessage("WS Conectado"),
    "g_mining_node_key4": MessageLookupByLibrary.simpleMessage(
      "WS Desconectado",
    ),
    "g_mining_node_key5": MessageLookupByLibrary.simpleMessage(
      "WS Reconectando",
    ),
    "g_mining_node_key6": MessageLookupByLibrary.simpleMessage("Vencimiento"),
    "g_mining_unlock_period": MessageLookupByLibrary.simpleMessage(
      "Período de desbloqueo:",
    ),
    "g_mining_unlockable_anytime": MessageLookupByLibrary.simpleMessage(
      "Desbloqueable en cualquier momento",
    ),
    "g_news_empty": MessageLookupByLibrary.simpleMessage(
      "No hay noticias disponibles",
    ),
    "g_phishing_go_back": MessageLookupByLibrary.simpleMessage(
      "Volver (Seguro)",
    ),
    "g_phishing_proceed_anyway": MessageLookupByLibrary.simpleMessage(
      "Continuar de todos modos",
    ),
    "g_phishing_warning_body": MessageLookupByLibrary.simpleMessage(
      "Este sitio web ha sido identificado como potencialmente malicioso. Podría intentar robar sus activos cripto o claves privadas.",
    ),
    "g_phishing_warning_title": MessageLookupByLibrary.simpleMessage(
      "Advertencia de Seguridad",
    ),
    "g_phishing_warning_url_label": MessageLookupByLibrary.simpleMessage(
      "URL sospechosa:",
    ),
    "g_pnl_add_trade": MessageLookupByLibrary.simpleMessage("Agregar comercio"),
    "g_pnl_avg_cost": MessageLookupByLibrary.simpleMessage("Costo promedio"),
    "g_pnl_buy_price_usd": MessageLookupByLibrary.simpleMessage(
      "Precio de compra (USD)",
    ),
    "g_pnl_cost_basis": MessageLookupByLibrary.simpleMessage("Base del costo"),
    "g_pnl_quantity": MessageLookupByLibrary.simpleMessage("Cantidad"),
    "g_pnl_save": MessageLookupByLibrary.simpleMessage("Guardar"),
    "g_pnl_unrealized": MessageLookupByLibrary.simpleMessage(
      "PyG no realizadas",
    ),
    "g_portfolio_24h": MessageLookupByLibrary.simpleMessage("Cambio 24h"),
    "g_portfolio_all_holdings": MessageLookupByLibrary.simpleMessage(
      "Todos los activos",
    ),
    "g_portfolio_allocation": MessageLookupByLibrary.simpleMessage(
      "Asignación de activos",
    ),
    "g_portfolio_gainers": MessageLookupByLibrary.simpleMessage(
      "Principales ganadores",
    ),
    "g_portfolio_losers": MessageLookupByLibrary.simpleMessage(
      "Mayores pérdidas",
    ),
    "g_portfolio_movers": MessageLookupByLibrary.simpleMessage("Mudanzas 24h"),
    "g_portfolio_no_assets": MessageLookupByLibrary.simpleMessage(
      "No se encontraron activos",
    ),
    "g_portfolio_others": MessageLookupByLibrary.simpleMessage("Otros"),
    "g_portfolio_pie_total": MessageLookupByLibrary.simpleMessage("totales"),
    "g_portfolio_title": MessageLookupByLibrary.simpleMessage("Portafolio"),
    "g_portfolio_total": MessageLookupByLibrary.simpleMessage("Valor total"),
    "g_pred_add_outcome": MessageLookupByLibrary.simpleMessage(
      "Añadir resultado",
    ),
    "g_pred_amount_input": m60,
    "g_pred_balance": m61,
    "g_pred_buy": MessageLookupByLibrary.simpleMessage("Comprar"),
    "g_pred_cancel_refund": MessageLookupByLibrary.simpleMessage(
      "Cancelar y reembolsar",
    ),
    "g_pred_close_only": MessageLookupByLibrary.simpleMessage("Solo cerrar"),
    "g_pred_closed_waiting": MessageLookupByLibrary.simpleMessage(
      "Cerrado, esperando resolución",
    ),
    "g_pred_confirm_resolve": MessageLookupByLibrary.simpleMessage(
      "Confirmar resolución",
    ),
    "g_pred_confirm_resolve_msg": m62,
    "g_pred_create_title": MessageLookupByLibrary.simpleMessage(
      "Iniciar predicción",
    ),
    "g_pred_creating": MessageLookupByLibrary.simpleMessage("Creando…"),
    "g_pred_deadline": MessageLookupByLibrary.simpleMessage("Plazo"),
    "g_pred_err_amount_low": MessageLookupByLibrary.simpleMessage(
      "El importe debe ser mayor que 0",
    ),
    "g_pred_err_insufficient_balance": MessageLookupByLibrary.simpleMessage(
      "Saldo insuficiente",
    ),
    "g_pred_err_insufficient_shares": MessageLookupByLibrary.simpleMessage(
      "Participaciones insuficientes",
    ),
    "g_pred_err_invalid_outcome": MessageLookupByLibrary.simpleMessage(
      "Resultado no válido",
    ),
    "g_pred_err_invalid_state": MessageLookupByLibrary.simpleMessage(
      "El mercado ya se ha liquidado, la acción no está permitida",
    ),
    "g_pred_err_market_closed": MessageLookupByLibrary.simpleMessage(
      "Mercado cerrado, sin operaciones",
    ),
    "g_pred_err_market_not_found": MessageLookupByLibrary.simpleMessage(
      "Mercado no encontrado",
    ),
    "g_pred_err_not_resolved": MessageLookupByLibrary.simpleMessage(
      "Mercado sin resolver, no se puede canjear",
    ),
    "g_pred_err_not_resolver": MessageLookupByLibrary.simpleMessage(
      "Solo el anfitrión que creó este mercado puede realizar esta acción",
    ),
    "g_pred_err_outcomes": MessageLookupByLibrary.simpleMessage(
      "Al menos dos resultados válidos",
    ),
    "g_pred_err_question": MessageLookupByLibrary.simpleMessage(
      "Introduce una pregunta",
    ),
    "g_pred_err_slippage": MessageLookupByLibrary.simpleMessage(
      "Slippage excedido, reinténtalo",
    ),
    "g_pred_minutes": m63,
    "g_pred_no": MessageLookupByLibrary.simpleMessage("No"),
    "g_pred_outcome_n": m64,
    "g_pred_outcome_win": m65,
    "g_pred_outcomes": MessageLookupByLibrary.simpleMessage("Resultados"),
    "g_pred_pick_winner": MessageLookupByLibrary.simpleMessage(
      "Elige el resultado ganador para liquidar (fondos según resultado)",
    ),
    "g_pred_processing": MessageLookupByLibrary.simpleMessage("Procesando…"),
    "g_pred_publish": MessageLookupByLibrary.simpleMessage("Publicar"),
    "g_pred_q_hint": MessageLookupByLibrary.simpleMessage(
      "Pregunta de predicción, p. ej. ¿Quién gana esta ronda?",
    ),
    "g_pred_quote_info": m66,
    "g_pred_redeem_failed": m67,
    "g_pred_resolved": MessageLookupByLibrary.simpleMessage("Resuelto"),
    "g_pred_result_label": m68,
    "g_pred_sell_n": m69,
    "g_pred_unlimited": MessageLookupByLibrary.simpleMessage(
      "Sin límite (cierre manual)",
    ),
    "g_pred_yes": MessageLookupByLibrary.simpleMessage("Sí"),
    "g_referral_downloaded": MessageLookupByLibrary.simpleMessage("Descargado"),
    "g_referral_invite_code": MessageLookupByLibrary.simpleMessage(
      "Código de invitación",
    ),
    "g_referral_invited": MessageLookupByLibrary.simpleMessage("Invitados"),
    "g_referral_mining": MessageLookupByLibrary.simpleMessage(
      "Nodos de minería",
    ),
    "g_referral_reward": MessageLookupByLibrary.simpleMessage("Recompensa (N)"),
    "g_security_auto_lock_message": MessageLookupByLibrary.simpleMessage(
      "Desbloquea con Touch ID o Face ID para continuar.",
    ),
    "g_security_auto_lock_setting_desc": MessageLookupByLibrary.simpleMessage(
      "Exigir desbloqueo biométrico al volver a la aplicación",
    ),
    "g_security_auto_lock_setting_title": MessageLookupByLibrary.simpleMessage(
      "Bloquear en segundo plano",
    ),
    "g_security_auto_lock_title": MessageLookupByLibrary.simpleMessage(
      "Cartera bloqueada",
    ),
    "g_security_auto_lock_unlock": MessageLookupByLibrary.simpleMessage(
      "Desbloquear",
    ),
    "g_security_browser_section": MessageLookupByLibrary.simpleMessage(
      "Seguridad del navegador y las DApps",
    ),
    "g_security_connected_dapps_desc": MessageLookupByLibrary.simpleMessage(
      "Revisar y revocar el acceso de los sitios",
    ),
    "g_security_connected_dapps_title": MessageLookupByLibrary.simpleMessage(
      "DApps conectadas",
    ),
    "g_security_enable_face_first": MessageLookupByLibrary.simpleMessage(
      "Activa primero Touch ID o Face ID para usar estas opciones.",
    ),
    "g_security_overview_title": MessageLookupByLibrary.simpleMessage(
      "Estado de protección",
    ),
    "g_security_phishing_desc": MessageLookupByLibrary.simpleMessage(
      "Bloquear sitios de suplantación conocidos en el navegador y las DApps",
    ),
    "g_security_phishing_title": MessageLookupByLibrary.simpleMessage(
      "Protección contra la suplantación",
    ),
    "g_security_status_off": MessageLookupByLibrary.simpleMessage(
      "Desactivado",
    ),
    "g_security_status_on": MessageLookupByLibrary.simpleMessage("Activado"),
    "g_setting_mining_v1_label": MessageLookupByLibrary.simpleMessage(
      "Minería clásica (V1)",
    ),
    "g_setting_mining_v2_label": MessageLookupByLibrary.simpleMessage(
      "Minería (V2)",
    ),
    "g_setting_mining_v3_label": MessageLookupByLibrary.simpleMessage(
      "Verificación móvil (V3)",
    ),
    "g_setting_mining_version": MessageLookupByLibrary.simpleMessage(
      "Interfaz de Minería",
    ),
    "g_share_v2_key_5": MessageLookupByLibrary.simpleMessage("Compartir"),
    "g_share_v3_key_2": MessageLookupByLibrary.simpleMessage("Recomendación"),
    "g_share_v3_key_3": MessageLookupByLibrary.simpleMessage(
      "¡Recomienda amigos y obtén tokens N!",
    ),
    "g_share_v3_key_4": MessageLookupByLibrary.simpleMessage(
      "Consigues hasta ",
    ),
    "g_share_v3_key_5": MessageLookupByLibrary.simpleMessage(
      " N cuando tu referido comience a verificar.",
    ),
    "g_share_v3_key_6": MessageLookupByLibrary.simpleMessage("Referir vía"),
    "g_share_v3_key_7": MessageLookupByLibrary.simpleMessage("Enlace"),
    "g_share_v3_key_8": MessageLookupByLibrary.simpleMessage("código"),
    "g_swap_key_14": m70,
    "g_swap_key_15": MessageLookupByLibrary.simpleMessage(
      "Obtener error en el precio de la moneda.",
    ),
    "g_swap_key_16": MessageLookupByLibrary.simpleMessage(
      "Al continuar, aceptas lo siguiente",
    ),
    "g_swap_key_17": MessageLookupByLibrary.simpleMessage(
      "Términos y condiciones.",
    ),
    "g_swap_key_18": MessageLookupByLibrary.simpleMessage("Finalizar"),
    "g_swap_key_19": MessageLookupByLibrary.simpleMessage(
      "Su intercambio se distribuirá en breve. Tenga paciencia.",
    ),
    "g_swap_key_20": m71,
    "g_swap_key_21": MessageLookupByLibrary.simpleMessage(
      "Costos para ejecutar un nodo: Verificación en grupo 1-49 N Nodo Básico: 50 N Nodo Premium: 100 N Nodo Pro: 500 N.",
    ),
    "g_swap_key_22": MessageLookupByLibrary.simpleMessage("Caducar"),
    "g_swap_key_23": MessageLookupByLibrary.simpleMessage("No pagado"),
    "g_swap_key_24": MessageLookupByLibrary.simpleMessage("Confirmando pago"),
    "g_swap_key_25": MessageLookupByLibrary.simpleMessage(
      "Para ser distribuido",
    ),
    "g_swap_key_28": MessageLookupByLibrary.simpleMessage(
      "Resumen de intercambio",
    ),
    "g_swap_key_29": MessageLookupByLibrary.simpleMessage("Saldo Nuevo"),
    "g_swap_key_3": MessageLookupByLibrary.simpleMessage("Tú pagas"),
    "g_swap_key_30": MessageLookupByLibrary.simpleMessage("Fecha"),
    "g_swap_key_31": m72,
    "g_swap_key_32": MessageLookupByLibrary.simpleMessage(
      "Los swaps se pueden ver en los exploradores de cadena relevantes (Etherscan, BscScan, TRONSCAN y el nuestro).",
    ),
    "g_swap_key_33": MessageLookupByLibrary.simpleMessage("Cambiar a N"),
    "g_swap_key_35": MessageLookupByLibrary.simpleMessage("Intercambiar"),
    "g_swap_key_4": MessageLookupByLibrary.simpleMessage("Obtienes"),
    "g_swap_key_5": MessageLookupByLibrary.simpleMessage(
      "Intercambio de vista previa",
    ),
    "g_swap_key_6": MessageLookupByLibrary.simpleMessage("Inténtalo de nuevo"),
    "g_theme_accent_color": MessageLookupByLibrary.simpleMessage(
      "Color de acento",
    ),
    "g_theme_accent_reset": MessageLookupByLibrary.simpleMessage(
      "Restablecer los valores predeterminados",
    ),
    "g_theme_mode": MessageLookupByLibrary.simpleMessage("Apariencia"),
    "g_theme_style": MessageLookupByLibrary.simpleMessage("Estilo"),
    "g_theme_style_custom": MessageLookupByLibrary.simpleMessage(
      "personalizado",
    ),
    "g_token_m_key_1": m73,
    "g_token_m_key_10": MessageLookupByLibrary.simpleMessage(
      "Cualquiera puede crear un token, incluso crear versiones falsas de tokens existentes. Siempre investigue un token antes de importarlo.",
    ),
    "g_token_m_key_11": MessageLookupByLibrary.simpleMessage("Fichas"),
    "g_token_m_key_12": MessageLookupByLibrary.simpleMessage("Buscar Tokens"),
    "g_token_m_key_13": MessageLookupByLibrary.simpleMessage(
      "Nombre de la cadena",
    ),
    "g_token_m_key_14": MessageLookupByLibrary.simpleMessage(
      "Símbolo de cadena",
    ),
    "g_token_m_key_15": MessageLookupByLibrary.simpleMessage(
      "Identificación de cadena",
    ),
    "g_token_m_key_16": MessageLookupByLibrary.simpleMessage("decimales"),
    "g_token_m_key_17": MessageLookupByLibrary.simpleMessage("RPC"),
    "g_token_m_key_19": MessageLookupByLibrary.simpleMessage(
      "Añadir cadena personalizada",
    ),
    "g_token_m_key_2": MessageLookupByLibrary.simpleMessage("0~18 unidades"),
    "g_token_m_key_20": MessageLookupByLibrary.simpleMessage("Agregar tokens"),
    "g_token_m_key_21": MessageLookupByLibrary.simpleMessage(
      "¡Error de formato!",
    ),
    "g_token_m_key_22": m74,
    "g_token_m_key_23": m75,
    "g_token_m_key_24": m76,
    "g_token_m_key_3": MessageLookupByLibrary.simpleMessage("Importar tokens"),
    "g_token_m_key_4": MessageLookupByLibrary.simpleMessage("Todas las redes"),
    "g_token_m_key_5": MessageLookupByLibrary.simpleMessage(
      "Token personalizado",
    ),
    "g_token_m_key_6": MessageLookupByLibrary.simpleMessage(
      "Dirección del token",
    ),
    "g_token_m_key_7": MessageLookupByLibrary.simpleMessage("Símbolo de ficha"),
    "g_token_m_key_8": MessageLookupByLibrary.simpleMessage(
      "decimal simbólico",
    ),
    "g_token_m_key_9": MessageLookupByLibrary.simpleMessage("Importar"),
    "g_token_m_key_chainid_conflict": MessageLookupByLibrary.simpleMessage(
      "Este ID de cadena ya está en uso por otra red.",
    ),
    "g_token_m_key_chainid_mismatch": m77,
    "g_tx_risk_caution": MessageLookupByLibrary.simpleMessage("Precaución"),
    "g_tx_risk_danger": MessageLookupByLibrary.simpleMessage("Alto Riesgo"),
    "g_tx_risk_safe": MessageLookupByLibrary.simpleMessage("Seguro"),
    "g_tx_status_unconfirmed": MessageLookupByLibrary.simpleMessage(
      "No confirmada",
    ),
    "g_tx_status_unconfirmed_hint": MessageLookupByLibrary.simpleMessage(
      "Aún no hay confirmación de la cadena y el resultado es desconocido. Se sigue comprobando y todavía puede completarse. Compruébala en un explorador de bloques antes de volver a enviar.",
    ),
    "g_ui3_aave_unavailable": MessageLookupByLibrary.simpleMessage(
      "Aave V3 no está disponible en esta cadena",
    ),
    "g_ui3_account_security": MessageLookupByLibrary.simpleMessage(
      "Seguridad de la cuenta",
    ),
    "g_ui3_activation_time": MessageLookupByLibrary.simpleMessage(
      "Hora de activación",
    ),
    "g_ui3_add_network_warning": MessageLookupByLibrary.simpleMessage(
      "Una red maliciosa puede mostrar saldos falsos y registrar tu actividad. Añade solo redes de confianza.",
    ),
    "g_ui3_address_or_ens": MessageLookupByLibrary.simpleMessage(
      "Dirección o nombre ENS",
    ),
    "g_ui3_algo_recipient_no_asset": m78,
    "g_ui3_approvals_empty": MessageLookupByLibrary.simpleMessage(
      "Estos contratos no tienen permisos.",
    ),
    "g_ui3_approvals_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron comprobar los permisos en esta red.",
    ),
    "g_ui3_approvals_revoke": MessageLookupByLibrary.simpleMessage("Revocar"),
    "g_ui3_approvals_revoke_confirm": m79,
    "g_ui3_approvals_scope": MessageLookupByLibrary.simpleMessage(
      "Comprueba los permisos de tus tokens para contratos habituales de DEX, agregadores y mercados de NFT.",
    ),
    "g_ui3_approvals_title": MessageLookupByLibrary.simpleMessage(
      "Permisos de tokens",
    ),
    "g_ui3_approvals_unlimited": MessageLookupByLibrary.simpleMessage(
      "Ilimitado",
    ),
    "g_ui3_approve_action": m80,
    "g_ui3_approve_failed": MessageLookupByLibrary.simpleMessage(
      "Error en la aprobación",
    ),
    "g_ui3_asset_controls_body": MessageLookupByLibrary.simpleMessage(
      "Estos ajustes solo afectan a la visualización en esta cartera. Ocultar no revoca aprobaciones ni cambia saldos. La cuarentena también impide abrir este activo desde la lista de la cartera. Las interacciones con DApps no se bloquean.",
    ),
    "g_ui3_asset_controls_title": m81,
    "g_ui3_asset_display_controls": MessageLookupByLibrary.simpleMessage(
      "Ajustes de visualización de activos",
    ),
    "g_ui3_asset_display_local_note": MessageLookupByLibrary.simpleMessage(
      "Solo preferencias locales. Los saldos y aprobaciones en la cadena no cambian.",
    ),
    "g_ui3_asset_hidden_reviewed": MessageLookupByLibrary.simpleMessage(
      "Activos ocultos y en revisión",
    ),
    "g_ui3_asset_hide": MessageLookupByLibrary.simpleMessage(
      "Ocultar de la lista",
    ),
    "g_ui3_asset_mark_review": MessageLookupByLibrary.simpleMessage(
      "Marcar para revisar",
    ),
    "g_ui3_asset_marked_review_hint": MessageLookupByLibrary.simpleMessage(
      "Lo has marcado para revisar. Mantén pulsado para revisar o restaurar.",
    ),
    "g_ui3_asset_quarantine": MessageLookupByLibrary.simpleMessage(
      "Poner en cuarentena",
    ),
    "g_ui3_asset_restore": MessageLookupByLibrary.simpleMessage("Restaurar"),
    "g_ui3_asset_restore_display": MessageLookupByLibrary.simpleMessage(
      "Restaurar visualización normal",
    ),
    "g_ui3_asset_restore_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo restaurar la visualización del activo.",
    ),
    "g_ui3_asset_save_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar la preferencia de visualización del activo.",
    ),
    "g_ui3_asset_state_hidden": MessageLookupByLibrary.simpleMessage("Oculto"),
    "g_ui3_asset_state_quarantined": MessageLookupByLibrary.simpleMessage(
      "En cuarentena",
    ),
    "g_ui3_backup_phrase_unavailable": MessageLookupByLibrary.simpleMessage(
      "No hay ninguna frase de recuperación guardada para esta billetera.",
    ),
    "g_ui3_batch_build_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron crear las operaciones",
    ),
    "g_ui3_batch_nft_transfer": MessageLookupByLibrary.simpleMessage(
      "Transferencia de NFT por lotes",
    ),
    "g_ui3_batch_operation_invalid": m82,
    "g_ui3_borrow": MessageLookupByLibrary.simpleMessage("Pedir prestado"),
    "g_ui3_borrow_apr": MessageLookupByLibrary.simpleMessage("APR de préstamo"),
    "g_ui3_borrow_submitted": MessageLookupByLibrary.simpleMessage(
      "Préstamo enviado",
    ),
    "g_ui3_btc_other_addresses": m83,
    "g_ui3_calldata_required": MessageLookupByLibrary.simpleMessage(
      "Se requiere calldata",
    ),
    "g_ui3_chain_config_invalid": MessageLookupByLibrary.simpleMessage(
      "Configuración de cadena no válida",
    ),
    "g_ui3_chain_config_missing_parent": MessageLookupByLibrary.simpleMessage(
      "Falta la configuración de la cadena principal",
    ),
    "g_ui3_clear_browser_cache_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Borrar los datos de sitios en caché del navegador? Es posible que los sitios te pidan volver a iniciar sesión.",
    ),
    "g_ui3_clear_search_history_title": MessageLookupByLibrary.simpleMessage(
      "¿Borrar las búsquedas recientes?",
    ),
    "g_ui3_close_all_tabs_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Cerrar todas las pestañas?",
    ),
    "g_ui3_confirm_action": m84,
    "g_ui3_copy_template": MessageLookupByLibrary.simpleMessage(
      "Copiar plantilla",
    ),
    "g_ui3_csv_address_desc": MessageLookupByLibrary.simpleMessage(
      "Obligatorio — dirección EVM (0x + 40 hex)",
    ),
    "g_ui3_csv_amount_desc": MessageLookupByLibrary.simpleMessage(
      "Obligatorio — número decimal (p. ej., 1.5)",
    ),
    "g_ui3_csv_columns": MessageLookupByLibrary.simpleMessage("Columnas"),
    "g_ui3_csv_example": MessageLookupByLibrary.simpleMessage("Ejemplo"),
    "g_ui3_csv_memo_desc": MessageLookupByLibrary.simpleMessage(
      "Opcional — etiqueta o nota",
    ),
    "g_ui3_csv_rule_blank": MessageLookupByLibrary.simpleMessage(
      "Las líneas en blanco se ignoran",
    ),
    "g_ui3_csv_rule_comments": MessageLookupByLibrary.simpleMessage(
      "Las líneas que empiezan por # son comentarios y se ignorarán",
    ),
    "g_ui3_csv_rule_duplicates": MessageLookupByLibrary.simpleMessage(
      "Las direcciones duplicadas se marcarán",
    ),
    "g_ui3_csv_rule_header": MessageLookupByLibrary.simpleMessage(
      "La fila de encabezado (address,amount,memo) es opcional; se detecta automáticamente",
    ),
    "g_ui3_csv_rules": MessageLookupByLibrary.simpleMessage("Reglas"),
    "g_ui3_data": MessageLookupByLibrary.simpleMessage("Datos"),
    "g_ui3_delete_bookmark_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar este marcador?",
    ),
    "g_ui3_delete_trade_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar este registro de operación?",
    ),
    "g_ui3_delete_validator_key_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Eliminar esta clave de validador de este dispositivo? Asegúrate de tener una copia de seguridad.",
    ),
    "g_ui3_enter_amount": MessageLookupByLibrary.simpleMessage(
      "Introduce un importe",
    ),
    "g_ui3_falcon_auth_reason": MessageLookupByLibrary.simpleMessage(
      "Autorizar operación de la cartera Falcon",
    ),
    "g_ui3_falcon_backup_password": MessageLookupByLibrary.simpleMessage(
      "Contraseña de la copia de seguridad (mín. 12 caracteres)",
    ),
    "g_ui3_falcon_backup_to_restore": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad cifrada para restaurar",
    ),
    "g_ui3_falcon_backup_verified": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad cifrada verificada",
    ),
    "g_ui3_falcon_confirm_offline_signature":
        MessageLookupByLibrary.simpleMessage("Confirmar firma sin conexión"),
    "g_ui3_falcon_confirm_transaction": MessageLookupByLibrary.simpleMessage(
      "Confirmar transacción Falcon",
    ),
    "g_ui3_falcon_copy_result": MessageLookupByLibrary.simpleMessage(
      "Copiar resultado",
    ),
    "g_ui3_falcon_create_account": MessageLookupByLibrary.simpleMessage(
      "Crear cuenta Falcon",
    ),
    "g_ui3_falcon_export_backup": MessageLookupByLibrary.simpleMessage(
      "Exportar copia de seguridad cifrada",
    ),
    "g_ui3_falcon_library_unavailable": MessageLookupByLibrary.simpleMessage(
      "Biblioteca nativa de Falcon no disponible",
    ),
    "g_ui3_falcon_network_not_enabled": MessageLookupByLibrary.simpleMessage(
      "Esta red no tiene habilitadas las transacciones Falcon-512. La firma sin conexión está disponible.",
    ),
    "g_ui3_falcon_notice": MessageLookupByLibrary.simpleMessage(
      "Usa solo una red que admita explícitamente transacciones Falcon-512. Verifica el RPC y la copia de seguridad antes de depositar fondos. Las claves Falcon requieren una copia de seguridad cifrada independiente; tu frase de recuperación EVM no puede restaurarlas. Si el envío es incierto, consulta su estado antes de otro pago.",
    ),
    "g_ui3_falcon_operation_failed": MessageLookupByLibrary.simpleMessage(
      "La operación ha fallado. Revisa los datos, la contraseña de la copia de seguridad y la autenticación del dispositivo. Si se intentó enviar, consulta el envío anterior antes de reintentar.",
    ),
    "g_ui3_falcon_owner_changed": MessageLookupByLibrary.simpleMessage(
      "El titular de la cartera ha cambiado",
    ),
    "g_ui3_falcon_public_key": m85,
    "g_ui3_falcon_query_previous": MessageLookupByLibrary.simpleMessage(
      "Consultar envío anterior",
    ),
    "g_ui3_falcon_query_previous_first": MessageLookupByLibrary.simpleMessage(
      "Consulta el envío anterior antes de realizar otro pago.",
    ),
    "g_ui3_falcon_restore_account": MessageLookupByLibrary.simpleMessage(
      "Restaurar cuenta Falcon",
    ),
    "g_ui3_falcon_review_send": MessageLookupByLibrary.simpleMessage(
      "Revisar y enviar",
    ),
    "g_ui3_falcon_review_sign_offline": MessageLookupByLibrary.simpleMessage(
      "Revisar y firmar sin conexión",
    ),
    "g_ui3_falcon_sign_and_send": MessageLookupByLibrary.simpleMessage(
      "Firmar y enviar",
    ),
    "g_ui3_falcon_verify_backup": MessageLookupByLibrary.simpleMessage(
      "Verificar copia de seguridad guardada",
    ),
    "g_ui3_hw_bt_disabled_message": MessageLookupByLibrary.simpleMessage(
      "Activa el Bluetooth en los ajustes del dispositivo para conectar tu monedero físico.",
    ),
    "g_ui3_hw_bt_disabled_title": MessageLookupByLibrary.simpleMessage(
      "Bluetooth desactivado",
    ),
    "g_ui3_hw_bt_permission_message": MessageLookupByLibrary.simpleMessage(
      "Concede el permiso de Bluetooth para buscar monederos físicos.",
    ),
    "g_ui3_hw_bt_permission_title": MessageLookupByLibrary.simpleMessage(
      "Se necesita permiso de Bluetooth",
    ),
    "g_ui3_hw_devices_found": m86,
    "g_ui3_hw_ledger_device": MessageLookupByLibrary.simpleMessage(
      "Dispositivo Ledger",
    ),
    "g_ui3_hw_no_devices": MessageLookupByLibrary.simpleMessage(
      "No se encontraron dispositivos",
    ),
    "g_ui3_hw_scan_again": MessageLookupByLibrary.simpleMessage(
      "Buscar de nuevo",
    ),
    "g_ui3_hw_search_complete": MessageLookupByLibrary.simpleMessage(
      "Búsqueda completada",
    ),
    "g_ui3_hw_searching": MessageLookupByLibrary.simpleMessage(
      "Buscando dispositivos...",
    ),
    "g_ui3_hw_stop_scan": MessageLookupByLibrary.simpleMessage(
      "Detener búsqueda",
    ),
    "g_ui3_iap_purchase_not_started": MessageLookupByLibrary.simpleMessage(
      "No se pudo iniciar la compra",
    ),
    "g_ui3_idhub_approve_login_prompt": MessageLookupByLibrary.simpleMessage(
      "¿Aprobar el inicio de sesión con tu identidad N42?",
    ),
    "g_ui3_idhub_approved": MessageLookupByLibrary.simpleMessage(
      "Aprobado. Vuelve al otro dispositivo.",
    ),
    "g_ui3_idhub_bind": MessageLookupByLibrary.simpleMessage("Vincular"),
    "g_ui3_idhub_bind_prompt": MessageLookupByLibrary.simpleMessage(
      "¿Vincular esta cartera a tu identidad N42?",
    ),
    "g_ui3_idhub_bind_wallet": MessageLookupByLibrary.simpleMessage(
      "Vincular cartera",
    ),
    "g_ui3_idhub_bind_wallet_title": MessageLookupByLibrary.simpleMessage(
      "Vincular cartera",
    ),
    "g_ui3_idhub_bound": MessageLookupByLibrary.simpleMessage(
      "Cartera vinculada. Vuelve al otro dispositivo.",
    ),
    "g_ui3_idhub_load_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo cargar esta solicitud.",
    ),
    "g_ui3_idhub_login_request": MessageLookupByLibrary.simpleMessage(
      "Solicitud de inicio de sesión",
    ),
    "g_ui3_idhub_request": MessageLookupByLibrary.simpleMessage("Solicitud"),
    "g_ui3_idhub_server": MessageLookupByLibrary.simpleMessage("Servidor"),
    "g_ui3_idhub_sign_failed": MessageLookupByLibrary.simpleMessage(
      "Error al firmar. Inténtalo de nuevo.",
    ),
    "g_ui3_idhub_sign_in": MessageLookupByLibrary.simpleMessage(
      "Iniciar sesión",
    ),
    "g_ui3_idhub_type_mismatch": MessageLookupByLibrary.simpleMessage(
      "El tipo de solicitud no coincide con el código escaneado.",
    ),
    "g_ui3_idhub_unlock_wallet": MessageLookupByLibrary.simpleMessage(
      "Desbloquea tu cartera y vuelve a abrir esta solicitud.",
    ),
    "g_ui3_idhub_untrusted_server": MessageLookupByLibrary.simpleMessage(
      "Esta solicitud apunta a un servidor no fiable y se ha bloqueado.",
    ),
    "g_ui3_idhub_wallet_changed": MessageLookupByLibrary.simpleMessage(
      "La cartera activa ha cambiado. Vuelve a abrir esta solicitud.",
    ),
    "g_ui3_invalid_amount": MessageLookupByLibrary.simpleMessage(
      "Importe no válido",
    ),
    "g_ui3_invalid_coin_config": MessageLookupByLibrary.simpleMessage(
      "Configuración de moneda no válida",
    ),
    "g_ui3_invalid_tx_hash": MessageLookupByLibrary.simpleMessage(
      "Hash de transacción no válido",
    ),
    "g_ui3_invalid_tx_receipt": MessageLookupByLibrary.simpleMessage(
      "Recibo de transacción no válido",
    ),
    "g_ui3_lending": MessageLookupByLibrary.simpleMessage("Préstamos"),
    "g_ui3_limit": MessageLookupByLibrary.simpleMessage("Límite"),
    "g_ui3_live_beauty": MessageLookupByLibrary.simpleMessage(
      "Belleza y filtros",
    ),
    "g_ui3_live_beauty_reset": MessageLookupByLibrary.simpleMessage(
      "Restablecer original",
    ),
    "g_ui3_live_brighten": MessageLookupByLibrary.simpleMessage("Iluminar"),
    "g_ui3_live_browse_hint": MessageLookupByLibrary.simpleMessage(
      "Toca Actualizar para cargar las salas en directo",
    ),
    "g_ui3_live_browse_title": MessageLookupByLibrary.simpleMessage(
      "Explorar salas en directo",
    ),
    "g_ui3_live_coins_insufficient": MessageLookupByLibrary.simpleMessage(
      "Monedas insuficientes. Recarga primero.",
    ),
    "g_ui3_live_connecting": MessageLookupByLibrary.simpleMessage(
      "Conectando…",
    ),
    "g_ui3_live_empty": MessageLookupByLibrary.simpleMessage(
      "No hay salas en directo",
    ),
    "g_ui3_live_end": MessageLookupByLibrary.simpleMessage("Finalizar directo"),
    "g_ui3_live_end_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Finalizar esta transmisión en directo? Los espectadores se desconectarán.",
    ),
    "g_ui3_live_enter": MessageLookupByLibrary.simpleMessage("Entrar"),
    "g_ui3_live_filter": MessageLookupByLibrary.simpleMessage("Filtro"),
    "g_ui3_live_filter_cool": MessageLookupByLibrary.simpleMessage("Frío"),
    "g_ui3_live_filter_mono": MessageLookupByLibrary.simpleMessage("Monocromo"),
    "g_ui3_live_filter_named": m87,
    "g_ui3_live_filter_natural": MessageLookupByLibrary.simpleMessage(
      "Tono natural",
    ),
    "g_ui3_live_filter_original": MessageLookupByLibrary.simpleMessage(
      "Sin filtro",
    ),
    "g_ui3_live_filter_vivid": MessageLookupByLibrary.simpleMessage("Vívido"),
    "g_ui3_live_filter_warm": MessageLookupByLibrary.simpleMessage("Cálido"),
    "g_ui3_live_gift": MessageLookupByLibrary.simpleMessage("Regalo"),
    "g_ui3_live_gift_cheers": MessageLookupByLibrary.simpleMessage("Salud"),
    "g_ui3_live_gift_crown": MessageLookupByLibrary.simpleMessage("Corona"),
    "g_ui3_live_gift_diamond": MessageLookupByLibrary.simpleMessage("Diamante"),
    "g_ui3_live_gift_rocket": MessageLookupByLibrary.simpleMessage("Cohete"),
    "g_ui3_live_gift_rose": MessageLookupByLibrary.simpleMessage("Rosa"),
    "g_ui3_live_gift_sent": m88,
    "g_ui3_live_hold_compare": MessageLookupByLibrary.simpleMessage(
      "Mantén pulsado para ver el original",
    ),
    "g_ui3_live_like": MessageLookupByLibrary.simpleMessage("Me gusta"),
    "g_ui3_live_list": MessageLookupByLibrary.simpleMessage("Directos"),
    "g_ui3_live_load_failed": m89,
    "g_ui3_live_mute": MessageLookupByLibrary.simpleMessage("Silenciar"),
    "g_ui3_live_pause_video": MessageLookupByLibrary.simpleMessage(
      "Pausar vídeo",
    ),
    "g_ui3_live_permission_required": MessageLookupByLibrary.simpleMessage(
      "Se necesita acceso a la cámara y al micrófono para emitir en directo",
    ),
    "g_ui3_live_resume_video": MessageLookupByLibrary.simpleMessage(
      "Reanudar vídeo",
    ),
    "g_ui3_live_room_id_copied": MessageLookupByLibrary.simpleMessage(
      "ID de sala copiado",
    ),
    "g_ui3_live_rosy": MessageLookupByLibrary.simpleMessage("Rubor"),
    "g_ui3_live_say_something": MessageLookupByLibrary.simpleMessage(
      "Di algo…",
    ),
    "g_ui3_live_send_gift": MessageLookupByLibrary.simpleMessage(
      "Enviar un regalo",
    ),
    "g_ui3_live_smooth": MessageLookupByLibrary.simpleMessage("Suavizar"),
    "g_ui3_live_start": MessageLookupByLibrary.simpleMessage(
      "Emitir en directo",
    ),
    "g_ui3_live_starting": MessageLookupByLibrary.simpleMessage("Iniciando…"),
    "g_ui3_live_switch_camera": MessageLookupByLibrary.simpleMessage(
      "Cambiar cámara",
    ),
    "g_ui3_live_top_up": MessageLookupByLibrary.simpleMessage("Recargar"),
    "g_ui3_live_torch_off": MessageLookupByLibrary.simpleMessage(
      "Apagar linterna",
    ),
    "g_ui3_live_torch_on": MessageLookupByLibrary.simpleMessage(
      "Encender linterna",
    ),
    "g_ui3_live_torch_unsupported": MessageLookupByLibrary.simpleMessage(
      "Cambia a una cámara trasera compatible con la linterna",
    ),
    "g_ui3_live_unmute": MessageLookupByLibrary.simpleMessage("Activar sonido"),
    "g_ui3_live_user_joined": m90,
    "g_ui3_live_video_unavailable": MessageLookupByLibrary.simpleMessage(
      "El vídeo no está disponible. Las demás funciones del directo siguen activas.",
    ),
    "g_ui3_live_viewers": m91,
    "g_ui3_live_waiting_video": MessageLookupByLibrary.simpleMessage(
      "Esperando vídeo…",
    ),
    "g_ui3_long": MessageLookupByLibrary.simpleMessage("Largo"),
    "g_ui3_market": MessageLookupByLibrary.simpleMessage("Mercado"),
    "g_ui3_method": MessageLookupByLibrary.simpleMessage("Método"),
    "g_ui3_min_balance": MessageLookupByLibrary.simpleMessage("Saldo mínimo"),
    "g_ui3_missing_parent_chain": m92,
    "g_ui3_nft_transfer_unsupported": MessageLookupByLibrary.simpleMessage(
      "No se admite la transferencia de NFT",
    ),
    "g_ui3_no_markets": MessageLookupByLibrary.simpleMessage(
      "No hay mercados disponibles",
    ),
    "g_ui3_no_trending_data": MessageLookupByLibrary.simpleMessage(
      "No hay datos de tendencias",
    ),
    "g_ui3_no_wallet_for_chain": MessageLookupByLibrary.simpleMessage(
      "No se encontró ninguna cuenta de billetera para esta cadena",
    ),
    "g_ui3_phone": MessageLookupByLibrary.simpleMessage("Teléfono"),
    "g_ui3_pick_file": MessageLookupByLibrary.simpleMessage("Elegir archivo"),
    "g_ui3_pred_awaiting": MessageLookupByLibrary.simpleMessage(
      "Esperando resultado",
    ),
    "g_ui3_pred_claim_refund": MessageLookupByLibrary.simpleMessage(
      "Reclamar reembolso",
    ),
    "g_ui3_pred_closed": MessageLookupByLibrary.simpleMessage("Cerrado"),
    "g_ui3_pred_closes_in": m93,
    "g_ui3_pred_held": m94,
    "g_ui3_pred_redeem_winnings": MessageLookupByLibrary.simpleMessage(
      "Canjear ganancias",
    ),
    "g_ui3_pred_resolve": MessageLookupByLibrary.simpleMessage("Resolver"),
    "g_ui3_pred_volume": m95,
    "g_ui3_receipt_lookup_failed": MessageLookupByLibrary.simpleMessage(
      "Error al consultar el recibo",
    ),
    "g_ui3_remove_asset_message": MessageLookupByLibrary.simpleMessage(
      "Dejará de mostrarse en esta cartera. Tus activos en la cadena no se verán afectados.",
    ),
    "g_ui3_remove_asset_title": m96,
    "g_ui3_remove_search_history_title": MessageLookupByLibrary.simpleMessage(
      "¿Quitar esta búsqueda reciente?",
    ),
    "g_ui3_rpc_genesis_unverified": MessageLookupByLibrary.simpleMessage(
      "No se puede verificar el bloque génesis del RPC. No se ha añadido la red.",
    ),
    "g_ui3_rpc_idn_hostname_warning": m97,
    "g_ui3_rpc_url_not_configured": MessageLookupByLibrary.simpleMessage(
      "URL de RPC no configurada",
    ),
    "g_ui3_search_coin": MessageLookupByLibrary.simpleMessage(
      "Buscar una moneda",
    ),
    "g_ui3_search_failed": MessageLookupByLibrary.simpleMessage(
      "Error en la búsqueda",
    ),
    "g_ui3_sell": MessageLookupByLibrary.simpleMessage("Vender"),
    "g_ui3_send_failed_retry": MessageLookupByLibrary.simpleMessage(
      "Error al enviar. Inténtalo de nuevo.",
    ),
    "g_ui3_short": MessageLookupByLibrary.simpleMessage("Corto"),
    "g_ui3_signing_config_changed": MessageLookupByLibrary.simpleMessage(
      "La configuración de firma de la billetera ha cambiado",
    ),
    "g_ui3_signing_key_mismatch": MessageLookupByLibrary.simpleMessage(
      "La clave de firma no coincide con la dirección del remitente",
    ),
    "g_ui3_similar_address_body": MessageLookupByLibrary.simpleMessage(
      "Esta dirección se parece a la de un destinatario reciente, pero es distinta.",
    ),
    "g_ui3_similar_address_note": MessageLookupByLibrary.simpleMessage(
      "Fuente: historial de envíos local, comprobado ahora. Es un aviso de similitud, no una prueba de fraude.",
    ),
    "g_ui3_similar_address_title": MessageLookupByLibrary.simpleMessage(
      "Comprueba la dirección completa del destinatario",
    ),
    "g_ui3_stake_confirm_message": m98,
    "g_ui3_supply": MessageLookupByLibrary.simpleMessage("Depositar"),
    "g_ui3_supply_apy": MessageLookupByLibrary.simpleMessage("APY de depósito"),
    "g_ui3_supply_submitted": MessageLookupByLibrary.simpleMessage(
      "Depósito enviado",
    ),
    "g_ui3_token": MessageLookupByLibrary.simpleMessage("Token seleccionado"),
    "g_ui3_token_added": MessageLookupByLibrary.simpleMessage(
      "Añadido correctamente",
    ),
    "g_ui3_token_already_exists": MessageLookupByLibrary.simpleMessage(
      "Ya existe",
    ),
    "g_ui3_token_contract_invalid": MessageLookupByLibrary.simpleMessage(
      "Dirección del contrato del token no válida",
    ),
    "g_ui3_token_contract_required": MessageLookupByLibrary.simpleMessage(
      "Se requiere la dirección del contrato del token",
    ),
    "g_ui3_token_name_decimals": m99,
    "g_ui3_turn_off": MessageLookupByLibrary.simpleMessage("Desactivar"),
    "g_ui3_turn_off_verification_message": MessageLookupByLibrary.simpleMessage(
      "Se eliminará su configuración guardada. Tendrás que configurarla de nuevo para volver a activarla.",
    ),
    "g_ui3_turn_off_verification_title": MessageLookupByLibrary.simpleMessage(
      "¿Desactivar esta verificación?",
    ),
    "g_ui3_tx_not_found": MessageLookupByLibrary.simpleMessage(
      "Transacción no encontrada",
    ),
    "g_ui3_unknown": MessageLookupByLibrary.simpleMessage("Desconocido"),
    "g_ui3_update_account_email": MessageLookupByLibrary.simpleMessage(
      "Actualizar correo de la cuenta",
    ),
    "g_ui3_uptime": MessageLookupByLibrary.simpleMessage("Disponibilidad"),
    "g_ui3_watch_asset_mismatch": MessageLookupByLibrary.simpleMessage(
      "Los datos del token en el sitio difieren de los del contrato. Los valores mostrados se han leído del contrato.",
    ),
    "g_ui3_ws_status": MessageLookupByLibrary.simpleMessage("Estado de WS"),
    "g_ui_aave_lending": MessageLookupByLibrary.simpleMessage(
      "Préstamo Aave V3",
    ),
    "g_ui_account_email": MessageLookupByLibrary.simpleMessage(
      "Correo electrónico de la cuenta",
    ),
    "g_ui_algo_asset_add_fee": MessageLookupByLibrary.simpleMessage(
      "Añadir este activo requiere una tarifa de red. Toque Añadir para continuar.",
    ),
    "g_ui_algo_asset_missing": m100,
    "g_ui_assistant_hint": MessageLookupByLibrary.simpleMessage(
      "Pregunte sobre saldo, cartera, gas",
    ),
    "g_ui_back_code": MessageLookupByLibrary.simpleMessage("Volver al código"),
    "g_ui_back_email": MessageLookupByLibrary.simpleMessage(
      "Volver al correo electrónico",
    ),
    "g_ui_backup_create_save": MessageLookupByLibrary.simpleMessage(
      "Crear y guardar copia de seguridad",
    ),
    "g_ui_backup_empty": MessageLookupByLibrary.simpleMessage(
      "No se encontraron carteras en el archivo de copia de seguridad",
    ),
    "g_ui_backup_encryption_hint": MessageLookupByLibrary.simpleMessage(
      "Tu copia de seguridad está cifrada con AES-256 + PBKDF2. Solo la contraseña correcta puede restaurarla.",
    ),
    "g_ui_backup_enter_password": MessageLookupByLibrary.simpleMessage(
      "Por favor, introduzca la contraseña de copia de seguridad",
    ),
    "g_ui_backup_export": MessageLookupByLibrary.simpleMessage(
      "Exportar copia de seguridad en la nube",
    ),
    "g_ui_backup_export_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo crear la copia de seguridad. Por favor, inténtalo de nuevo.",
    ),
    "g_ui_backup_file": MessageLookupByLibrary.simpleMessage(
      "Archivo de copia de seguridad",
    ),
    "g_ui_backup_file_access": MessageLookupByLibrary.simpleMessage(
      "No se puede acceder al archivo seleccionado",
    ),
    "g_ui_backup_import": MessageLookupByLibrary.simpleMessage(
      "Importar copia de seguridad en la nube",
    ),
    "g_ui_backup_import_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo restaurar la copia de seguridad. Comprueba la contraseña y el archivo de copia de seguridad, y vuelve a intentarlo.",
    ),
    "g_ui_backup_import_result": m101,
    "g_ui_backup_import_wallets": MessageLookupByLibrary.simpleMessage(
      "Importar Carteras",
    ),
    "g_ui_backup_invalid_file": MessageLookupByLibrary.simpleMessage(
      "No es un archivo de copia de seguridad válido de N42Wallet",
    ),
    "g_ui_backup_no_file": MessageLookupByLibrary.simpleMessage(
      "No se ha seleccionado ningún archivo",
    ),
    "g_ui_backup_no_selection": MessageLookupByLibrary.simpleMessage(
      "No se seleccionó ninguna cartera válida para respaldar",
    ),
    "g_ui_backup_password": MessageLookupByLibrary.simpleMessage(
      "Contraseña de copia de seguridad",
    ),
    "g_ui_backup_password_hint": MessageLookupByLibrary.simpleMessage(
      "Establezca una contraseña de copia de seguridad segura (mínimo 8 caracteres)",
    ),
    "g_ui_backup_password_min": MessageLookupByLibrary.simpleMessage(
      "La contraseña debe tener al menos 8 caracteres",
    ),
    "g_ui_backup_password_repeat": MessageLookupByLibrary.simpleMessage(
      "Vuelva a escribir la contraseña de copia de seguridad",
    ),
    "g_ui_backup_restore_hint": MessageLookupByLibrary.simpleMessage(
      "Restaura tus carteras desde una copia de seguridad cifrada almacenada en iCloud Drive o Google Drive.",
    ),
    "g_ui_backup_restore_none": MessageLookupByLibrary.simpleMessage(
      "No se pudieron restaurar carteras desde esta copia de seguridad",
    ),
    "g_ui_backup_restore_password_hint": MessageLookupByLibrary.simpleMessage(
      "Introduce la contraseña utilizada al crear la copia de seguridad",
    ),
    "g_ui_backup_select_file_first": MessageLookupByLibrary.simpleMessage(
      "Por favor, seleccione primero un archivo de copia de seguridad",
    ),
    "g_ui_backup_select_wallet": MessageLookupByLibrary.simpleMessage(
      "Por favor, seleccione al menos una cartera para respaldar",
    ),
    "g_ui_backup_select_wallets": MessageLookupByLibrary.simpleMessage(
      "Seleccionar carteras para respaldar",
    ),
    "g_ui_backup_share_subject": MessageLookupByLibrary.simpleMessage(
      "Copia de seguridad de N42Wallet",
    ),
    "g_ui_backup_warning": MessageLookupByLibrary.simpleMessage(
      "Esta copia de seguridad contiene sus claves privadas / frases mnemotécnicas, contraseñas de cartera y configuraciones de cartera. Guarde el archivo de copia de seguridad y la contraseña en un lugar seguro. Nunca comparta estos datos con nadie.",
    ),
    "g_ui_balance_value": m102,
    "g_ui_base_fee_value": m103,
    "g_ui_buy_n_description": MessageLookupByLibrary.simpleMessage(
      "Comprar N mediante el protocolo N42",
    ),
    "g_ui_calldata_hex": MessageLookupByLibrary.simpleMessage(
      "Datos de llamada (hex)",
    ),
    "g_ui_camera_permission": MessageLookupByLibrary.simpleMessage(
      "Se requiere permiso de cámara para escanear un código.",
    ),
    "g_ui_cancel_order": MessageLookupByLibrary.simpleMessage("Cancelar orden"),
    "g_ui_change_email": MessageLookupByLibrary.simpleMessage(
      "Cambiar correo electrónico",
    ),
    "g_ui_checking_approval": MessageLookupByLibrary.simpleMessage(
      "Verificando aprobación…",
    ),
    "g_ui_clipboard_clear": m104,
    "g_ui_clipboard_empty": MessageLookupByLibrary.simpleMessage(
      "El portapapeles está vacío",
    ),
    "g_ui_coins_load_failed": MessageLookupByLibrary.simpleMessage(
      "Error al cargar las monedas. Por favor, inténtalo de nuevo.",
    ),
    "g_ui_confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirmar contraseña",
    ),
    "g_ui_confirm_update": MessageLookupByLibrary.simpleMessage(
      "Confirmar actualización",
    ),
    "g_ui_contract_info": MessageLookupByLibrary.simpleMessage(
      "Información del contrato",
    ),
    "g_ui_create_wallet": MessageLookupByLibrary.simpleMessage("Crear Cartera"),
    "g_ui_csv_header_only": MessageLookupByLibrary.simpleMessage(
      "No se encontraron filas de datos (solo se detectó el encabezado).",
    ),
    "g_ui_csv_missing_fields": m105,
    "g_ui_csv_no_data": MessageLookupByLibrary.simpleMessage(
      "No se encontraron datos tras eliminar los comentarios.",
    ),
    "g_ui_custom_tag": MessageLookupByLibrary.simpleMessage(
      "Etiqueta personalizada...",
    ),
    "g_ui_days": m106,
    "g_ui_destination_tag": MessageLookupByLibrary.simpleMessage(
      "Etiqueta de destino",
    ),
    "g_ui_device_connected": m107,
    "g_ui_dex_description": MessageLookupByLibrary.simpleMessage(
      "Intercambiar tokens mediante Uniswap / 1inch / Jupiter",
    ),
    "g_ui_email_code_accepted": MessageLookupByLibrary.simpleMessage(
      "Código de verificación aceptado",
    ),
    "g_ui_email_code_sent": MessageLookupByLibrary.simpleMessage(
      "Solicitud de código de verificación enviada",
    ),
    "g_ui_ens_price_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar los precios de renovación de ENS. Inténtelo de nuevo.",
    ),
    "g_ui_ens_renew_failed": MessageLookupByLibrary.simpleMessage(
      "La renovación de ENS falló. Inténtelo de nuevo.",
    ),
    "g_ui_entry_price": MessageLookupByLibrary.simpleMessage(
      "Precio de entrada",
    ),
    "g_ui_expires_in": MessageLookupByLibrary.simpleMessage("Caduca en:"),
    "g_ui_fear_greed": MessageLookupByLibrary.simpleMessage("Miedo y codicia"),
    "g_ui_file_picker_failed": MessageLookupByLibrary.simpleMessage(
      "No se puede abrir el selector de archivos. Por favor, inténtalo de nuevo.",
    ),
    "g_ui_file_read_failed": MessageLookupByLibrary.simpleMessage(
      "No se puede leer el archivo seleccionado. Por favor, inténtalo de nuevo.",
    ),
    "g_ui_free_margin": MessageLookupByLibrary.simpleMessage("Disponible"),
    "g_ui_gas_prediction": MessageLookupByLibrary.simpleMessage(
      "Predicción de gas del siguiente bloque",
    ),
    "g_ui_gas_value": m108,
    "g_ui_hours": m109,
    "g_ui_import_valid": m110,
    "g_ui_invalid_email": MessageLookupByLibrary.simpleMessage(
      "Introduzca una dirección de correo electrónico válida",
    ),
    "g_ui_issues_label": MessageLookupByLibrary.simpleMessage("Problemas:"),
    "g_ui_keystone_paired": MessageLookupByLibrary.simpleMessage(
      "Keystone emparejado correctamente",
    ),
    "g_ui_limit_orders": MessageLookupByLibrary.simpleMessage("Órdenes límite"),
    "g_ui_limit_price": MessageLookupByLibrary.simpleMessage("Precio límite"),
    "g_ui_limit_price_pair": m111,
    "g_ui_limit_value": m112,
    "g_ui_liquidation_price": MessageLookupByLibrary.simpleMessage(
      "Precio de liquidación",
    ),
    "g_ui_margin_utilization": MessageLookupByLibrary.simpleMessage("Uso"),
    "g_ui_markets_count": m113,
    "g_ui_memo": MessageLookupByLibrary.simpleMessage("Nota"),
    "g_ui_mempool": MessageLookupByLibrary.simpleMessage("Mempool"),
    "g_ui_message": MessageLookupByLibrary.simpleMessage("Mensaje"),
    "g_ui_min_balance_value": m114,
    "g_ui_mnemonic_wallet": MessageLookupByLibrary.simpleMessage(
      "Cartera de frases mnemotécnicas",
    ),
    "g_ui_mpc_intro": MessageLookupByLibrary.simpleMessage(
      "Inicia sesión con tu cuenta social para crear una cartera segura con MPC. Tu clave privada se divide en fragmentos cifrados — no necesitas una frase semilla que puedas perder.",
    ),
    "g_ui_mpc_no_phrase": MessageLookupByLibrary.simpleMessage(
      "No se necesita frase semilla",
    ),
    "g_ui_mpc_security": MessageLookupByLibrary.simpleMessage(
      "Funciona con MPC-TSS. Tu clave se divide en 3 fragmentos cifrados distribuidos en tu dispositivo, nuestros servidores y una copia de seguridad de recuperación.",
    ),
    "g_ui_new_email": MessageLookupByLibrary.simpleMessage(
      "Nuevo correo electrónico",
    ),
    "g_ui_no_cached_email": MessageLookupByLibrary.simpleMessage(
      "No hay correo electrónico almacenado en este dispositivo",
    ),
    "g_ui_no_coins": MessageLookupByLibrary.simpleMessage(
      "Aún no tienes monedas",
    ),
    "g_ui_no_dapps": MessageLookupByLibrary.simpleMessage("No hay DApps"),
    "g_ui_no_limit_orders": MessageLookupByLibrary.simpleMessage(
      "Sin órdenes límite",
    ),
    "g_ui_no_orders": MessageLookupByLibrary.simpleMessage(
      "Sin órdenes abiertas",
    ),
    "g_ui_no_positions": MessageLookupByLibrary.simpleMessage(
      "Sin posiciones abiertas",
    ),
    "g_ui_no_wallet": MessageLookupByLibrary.simpleMessage(
      "Aún no tienes cartera",
    ),
    "g_ui_optional": MessageLookupByLibrary.simpleMessage("Opcional"),
    "g_ui_order_cancel_failed": MessageLookupByLibrary.simpleMessage(
      "Error al cancelar",
    ),
    "g_ui_order_cancelled": MessageLookupByLibrary.simpleMessage(
      "Orden cancelada",
    ),
    "g_ui_order_create_failed": MessageLookupByLibrary.simpleMessage(
      "Error al crear la orden",
    ),
    "g_ui_order_created": MessageLookupByLibrary.simpleMessage(
      "Orden límite creada",
    ),
    "g_ui_order_executed": MessageLookupByLibrary.simpleMessage("Ejecutado"),
    "g_ui_order_place": MessageLookupByLibrary.simpleMessage(
      "Colocar orden límite",
    ),
    "g_ui_order_triggered": MessageLookupByLibrary.simpleMessage("Activada"),
    "g_ui_orders_count": m115,
    "g_ui_orders_load_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar las órdenes límite",
    ),
    "g_ui_password_mismatch": MessageLookupByLibrary.simpleMessage(
      "Las contraseñas no coinciden",
    ),
    "g_ui_paste_connection": MessageLookupByLibrary.simpleMessage(
      "Pegar enlace de conexión",
    ),
    "g_ui_pending_mempool": MessageLookupByLibrary.simpleMessage(
      "Pendiente (Mempool)",
    ),
    "g_ui_popular_tokens": MessageLookupByLibrary.simpleMessage(
      "Tokens populares",
    ),
    "g_ui_position_size": MessageLookupByLibrary.simpleMessage("Tamaño"),
    "g_ui_positions_count": m116,
    "g_ui_private_key_wallet": MessageLookupByLibrary.simpleMessage(
      "Cartera de claves privadas",
    ),
    "g_ui_read_only": MessageLookupByLibrary.simpleMessage("Solo lectura"),
    "g_ui_recipients_count": m117,
    "g_ui_room_id": MessageLookupByLibrary.simpleMessage("ID de sala"),
    "g_ui_save_failed": MessageLookupByLibrary.simpleMessage(
      "La guardado falló. Inténtelo de nuevo.",
    ),
    "g_ui_send_code": MessageLookupByLibrary.simpleMessage("Enviar código"),
    "g_ui_sending_request": MessageLookupByLibrary.simpleMessage(
      "Enviando solicitud...",
    ),
    "g_ui_swap_mode": MessageLookupByLibrary.simpleMessage(
      "Seleccionar modo de intercambio",
    ),
    "g_ui_tags": MessageLookupByLibrary.simpleMessage("Etiquetas"),
    "g_ui_template_copied": MessageLookupByLibrary.simpleMessage(
      "Plantilla copiada",
    ),
    "g_ui_token_contract_hint": MessageLookupByLibrary.simpleMessage(
      "Contrato del token (0x...)",
    ),
    "g_ui_token_found": m118,
    "g_ui_token_lookup": MessageLookupByLibrary.simpleMessage(
      "Buscando información del token…",
    ),
    "g_ui_token_manual": MessageLookupByLibrary.simpleMessage(
      "Token no encontrado en la lista — complete el símbolo y decimales manualmente",
    ),
    "g_ui_token_value": m119,
    "g_ui_trade_delete_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo eliminar el intercambio. Inténtelo de nuevo.",
    ),
    "g_ui_trade_save_failed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar el intercambio. Inténtelo de nuevo.",
    ),
    "g_ui_transaction_hash_value": m120,
    "g_ui_unknown_status": MessageLookupByLibrary.simpleMessage(
      "Estado desconocido",
    ),
    "g_ui_update": MessageLookupByLibrary.simpleMessage("Actualizar"),
    "g_ui_update_email": MessageLookupByLibrary.simpleMessage(
      "Actualizar correo electrónico",
    ),
    "g_ui_validation_counts": m121,
    "g_ui_validation_issues": MessageLookupByLibrary.simpleMessage(
      "Problemas de validación",
    ),
    "g_ui_validation_more": m122,
    "g_ui_verification_code": MessageLookupByLibrary.simpleMessage(
      "Código de verificación",
    ),
    "g_ui_verify_code": MessageLookupByLibrary.simpleMessage(
      "Verificar código",
    ),
    "g_ui_view_market": MessageLookupByLibrary.simpleMessage(
      "Ver datos del mercado",
    ),
    "g_ui_volume_24h": MessageLookupByLibrary.simpleMessage("Volumen 24h"),
    "g_ui_volume_interest": m123,
    "g_ui_wallet_ai": MessageLookupByLibrary.simpleMessage("IA de Cartera"),
    "g_ui_wallet_get_started": MessageLookupByLibrary.simpleMessage(
      "Crea o importa una cartera para comenzar",
    ),
    "g_ui_wallet_load_failed": MessageLookupByLibrary.simpleMessage(
      "Error al cargar la cartera",
    ),
    "g_ui_wallet_loading": MessageLookupByLibrary.simpleMessage(
      "Cargando cartera...",
    ),
    "g_ui_wallet_number": m124,
    "g_version_later": MessageLookupByLibrary.simpleMessage("Más tarde"),
    "g_wallet_balance_warning": MessageLookupByLibrary.simpleMessage(
      "No se pudo actualizar el saldo",
    ),
    "g_wallet_coin_total_value": MessageLookupByLibrary.simpleMessage(
      "Valor total",
    ),
    "g_wallet_coin_unit_price": MessageLookupByLibrary.simpleMessage("Precio"),
    "g_wallet_group_hd": MessageLookupByLibrary.simpleMessage(
      "Cartera HD · Mnemónico",
    ),
    "g_wallet_group_single": MessageLookupByLibrary.simpleMessage(
      "Cadena única · Importado",
    ),
    "g_wallet_pin_token": MessageLookupByLibrary.simpleMessage("Fijar token"),
    "g_wallet_prices_cached": MessageLookupByLibrary.simpleMessage(
      "Precios guardados",
    ),
    "g_wallet_prices_hours": m125,
    "g_wallet_prices_just_updated": MessageLookupByLibrary.simpleMessage(
      "Actualizado ahora",
    ),
    "g_wallet_prices_minutes": m126,
    "g_wallet_prices_partial": MessageLookupByLibrary.simpleMessage(
      "Precios parciales",
    ),
    "g_wallet_prices_unavailable": MessageLookupByLibrary.simpleMessage(
      "Precios no disponibles",
    ),
    "g_wallet_receiver_address": MessageLookupByLibrary.simpleMessage(
      "Dirección del destinatario",
    ),
    "g_wallet_sender_address": MessageLookupByLibrary.simpleMessage(
      "Dirección del remitente",
    ),
    "g_wallet_sort_ascending": MessageLookupByLibrary.simpleMessage(
      "Ascendente",
    ),
    "g_wallet_sort_descending": MessageLookupByLibrary.simpleMessage(
      "Descendente",
    ),
    "g_wallet_sort_none": MessageLookupByLibrary.simpleMessage("Sin ordenar"),
    "g_wallet_unpin_token": MessageLookupByLibrary.simpleMessage(
      "Desfijar token",
    ),
    "g_wc_connection_lost": MessageLookupByLibrary.simpleMessage(
      "Conexión perdida. Por favor, reconecte.",
    ),
    "g_wc_dapp_disconnected": MessageLookupByLibrary.simpleMessage(
      "La DApp se ha desconectado",
    ),
    "g_wc_disconnect_all": MessageLookupByLibrary.simpleMessage(
      "Desconectar todo",
    ),
    "g_wc_disconnect_all_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Desconectar de todas las DApps?",
    ),
    "g_wc_disconnect_confirm": MessageLookupByLibrary.simpleMessage(
      "¿Desconectar de esta DApp?",
    ),
    "g_wc_no_sessions": MessageLookupByLibrary.simpleMessage(
      "Sin conexiones activas",
    ),
    "g_wc_no_sessions_desc": MessageLookupByLibrary.simpleMessage(
      "Escanea un código QR para conectar con una DApp",
    ),
    "g_wc_proposal_timeout": MessageLookupByLibrary.simpleMessage(
      "La solicitud de conexión ha expirado",
    ),
    "g_wc_session_expired": MessageLookupByLibrary.simpleMessage(
      "La sesión ha expirado",
    ),
    "g_wc_sessions": MessageLookupByLibrary.simpleMessage("DApps conectadas"),
    "g_xrp_dest_tag_hint": MessageLookupByLibrary.simpleMessage(
      "Suele ser obligatorio al enviar a un exchange",
    ),
    "g_xrp_optional": MessageLookupByLibrary.simpleMessage("(Opcional)"),
    "google_verification_message10": MessageLookupByLibrary.simpleMessage(
      "Enlace",
    ),
    "importantNotice": MessageLookupByLibrary.simpleMessage("Aviso Importante"),
    "login_email": MessageLookupByLibrary.simpleMessage("Correo electrónico"),
    "login_password": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "miningV3Active": MessageLookupByLibrary.simpleMessage(
      "Verificando bloques",
    ),
    "miningV3All": MessageLookupByLibrary.simpleMessage("Todos"),
    "miningV3Attention": MessageLookupByLibrary.simpleMessage(
      "Requiere atención",
    ),
    "miningV3AutoNode": MessageLookupByLibrary.simpleMessage(
      "Automático (recomendado)",
    ),
    "miningV3AverageTime": MessageLookupByLibrary.simpleMessage(
      "Verificación media",
    ),
    "miningV3BackgroundPaused": MessageLookupByLibrary.simpleMessage(
      "En pausa en segundo plano",
    ),
    "miningV3Block": m127,
    "miningV3BlockHash": MessageLookupByLibrary.simpleMessage(
      "Hash del bloque",
    ),
    "miningV3Certified": MessageLookupByLibrary.simpleMessage(
      "Bloques certificados",
    ),
    "miningV3CertifiedStatus": MessageLookupByLibrary.simpleMessage(
      "Certificado",
    ),
    "miningV3Configure": MessageLookupByLibrary.simpleMessage("Elegir un nodo"),
    "miningV3Connecting": MessageLookupByLibrary.simpleMessage("Conectando"),
    "miningV3ConnectionIssue": MessageLookupByLibrary.simpleMessage(
      "Conexión interrumpida",
    ),
    "miningV3Copied": MessageLookupByLibrary.simpleMessage(
      "Hash del bloque copiado",
    ),
    "miningV3CopyHash": MessageLookupByLibrary.simpleMessage(
      "Copiar hash del bloque",
    ),
    "miningV3Device": m128,
    "miningV3Duration": MessageLookupByLibrary.simpleMessage(
      "Tiempo de sesión",
    ),
    "miningV3EmptyBody": MessageLookupByLibrary.simpleMessage(
      "Inicia la minería para ver tus bloques verificados y certificados.",
    ),
    "miningV3EmptyTitle": MessageLookupByLibrary.simpleMessage(
      "Tu primer bloque comienza aquí",
    ),
    "miningV3ErrorDetails": MessageLookupByLibrary.simpleMessage(
      "Último problema comunicado",
    ),
    "miningV3Failed": MessageLookupByLibrary.simpleMessage(
      "Verificación fallida",
    ),
    "miningV3FilterEmpty": MessageLookupByLibrary.simpleMessage(
      "Ningún bloque coincide con este filtro.",
    ),
    "miningV3IOSForegroundHint": MessageLookupByLibrary.simpleMessage(
      "En iOS, la verificación se pausa en segundo plano y se reanuda al volver. Solo se cuenta el tiempo activo.",
    ),
    "miningV3Latency": MessageLookupByLibrary.simpleMessage(
      "Tiempo de verificación",
    ),
    "miningV3LoadMore": MessageLookupByLibrary.simpleMessage(
      "Mostrar más bloques",
    ),
    "miningV3Milliseconds": m129,
    "miningV3Node": MessageLookupByLibrary.simpleMessage(
      "Nodo de verificación",
    ),
    "miningV3NodeHint": MessageLookupByLibrary.simpleMessage(
      "Conéctate a un nodo para comenzar a verificar bloques.",
    ),
    "miningV3Pause": MessageLookupByLibrary.simpleMessage("Pausar minería"),
    "miningV3PauseForSettings": MessageLookupByLibrary.simpleMessage(
      "Pausa la minería para cambiar de nodo.",
    ),
    "miningV3Paused": MessageLookupByLibrary.simpleMessage("Minería en pausa"),
    "miningV3Pending": MessageLookupByLibrary.simpleMessage(
      "Esperando certificado",
    ),
    "miningV3Ready": MessageLookupByLibrary.simpleMessage("Listo para minar"),
    "miningV3ReceiptsRoot": MessageLookupByLibrary.simpleMessage(
      "Raíz de los recibos",
    ),
    "miningV3RecentBlocks": MessageLookupByLibrary.simpleMessage(
      "Bloques recientes",
    ),
    "miningV3RecentHint": MessageLookupByLibrary.simpleMessage(
      "Actividad observada recientemente en esta sesión",
    ),
    "miningV3Registering": MessageLookupByLibrary.simpleMessage(
      "Activando el dispositivo",
    ),
    "miningV3RetryHint": MessageLookupByLibrary.simpleMessage(
      "La conexión de minería se restablecerá automáticamente.",
    ),
    "miningV3Retrying": MessageLookupByLibrary.simpleMessage("Reconectando"),
    "miningV3Rewards": MessageLookupByLibrary.simpleMessage(
      "Recompensas de minería",
    ),
    "miningV3RewardsHint": MessageLookupByLibrary.simpleMessage(
      "No hay datos de recompensas confirmadas disponibles.",
    ),
    "miningV3RewardsInfo": MessageLookupByLibrary.simpleMessage(
      "Este nodo informa sobre la verificación de bloques y los certificados, pero no proporciona importes de recompensas. El número de bloques verificados no es un saldo de ganancias.",
    ),
    "miningV3RewardsUnavailable": MessageLookupByLibrary.simpleMessage(
      "Sin información",
    ),
    "miningV3Save": MessageLookupByLibrary.simpleMessage("Guardar nodo"),
    "miningV3SaveFailed": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar el nodo. Inténtalo de nuevo.",
    ),
    "miningV3Settings": MessageLookupByLibrary.simpleMessage(
      "Ajustes de minería",
    ),
    "miningV3Setup": MessageLookupByLibrary.simpleMessage("Configurar minería"),
    "miningV3Signers": MessageLookupByLibrary.simpleMessage(
      "Firmantes del certificado",
    ),
    "miningV3Start": MessageLookupByLibrary.simpleMessage("Iniciar minería"),
    "miningV3StartIssueHint": MessageLookupByLibrary.simpleMessage(
      "Elige otro nodo e inténtalo de nuevo.",
    ),
    "miningV3SuccessRate": MessageLookupByLibrary.simpleMessage(
      "Verificaciones correctas",
    ),
    "miningV3Time": MessageLookupByLibrary.simpleMessage("Hora registrada"),
    "miningV3Title": MessageLookupByLibrary.simpleMessage("Minería"),
    "miningV3Transactions": m130,
    "miningV3TransactionsLabel": MessageLookupByLibrary.simpleMessage(
      "Transacciones",
    ),
    "miningV3Uncertified": MessageLookupByLibrary.simpleMessage(
      "Sin certificar",
    ),
    "miningV3Verified": MessageLookupByLibrary.simpleMessage(
      "Bloques verificados",
    ),
    "next": MessageLookupByLibrary.simpleMessage("Siguiente"),
    "nicknameMessage": m131,
    "personalInformation": MessageLookupByLibrary.simpleMessage(
      "Editar perfil",
    ),
    "photograph": MessageLookupByLibrary.simpleMessage("Fotografía"),
    "please_input_address": MessageLookupByLibrary.simpleMessage(
      "Por favor ingrese la dirección",
    ),
    "push_bg_delivery_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Este dispositivo restringe las aplicaciones en segundo plano, por lo que podrías perder mensajes de chat y alertas de transferencia cuando la app esté en segundo plano o cerrada.\n\nToca \"Ir a ajustes\" para permitir la actividad en segundo plano, luego activa el inicio automático para esta app.",
    ),
    "push_bg_delivery_dialog_title": MessageLookupByLibrary.simpleMessage(
      "La entrega en segundo plano puede estar limitada",
    ),
    "push_permission_btn_dismiss": MessageLookupByLibrary.simpleMessage(
      "No recordar más",
    ),
    "push_permission_btn_later": MessageLookupByLibrary.simpleMessage(
      "Más tarde",
    ),
    "push_permission_btn_settings": MessageLookupByLibrary.simpleMessage(
      "Ir a Ajustes",
    ),
    "push_permission_dialog_content": MessageLookupByLibrary.simpleMessage(
      "Las notificaciones push están desactivadas. Podría perderse mensajes de chat y alertas de transferencias.\n\nActive las notificaciones para esta aplicación en la configuración del sistema.",
    ),
    "push_permission_dialog_title": MessageLookupByLibrary.simpleMessage(
      "Notificaciones desactivadas",
    ),
    "repeatPassword": MessageLookupByLibrary.simpleMessage(
      "Repita la contraseña",
    ),
    "rest_Choose_password": MessageLookupByLibrary.simpleMessage(
      "Elige una contraseña (8~18 caracteres)",
    ),
    "rest_Confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirmar contraseña",
    ),
    "s_key_10": MessageLookupByLibrary.simpleMessage("Acerca de la App"),
    "s_key_11": MessageLookupByLibrary.simpleMessage("Seguridad"),
    "s_key_3": MessageLookupByLibrary.simpleMessage("Transacción"),
    "s_key_4": MessageLookupByLibrary.simpleMessage("Idioma"),
    "search": MessageLookupByLibrary.simpleMessage("Buscar"),
    "verification": MessageLookupByLibrary.simpleMessage("verificación"),
    "w_item_1": MessageLookupByLibrary.simpleMessage(
      "Si pierdo mi frase secreta, mis fondos se perderán para siempre.",
    ),
    "w_item_2": MessageLookupByLibrary.simpleMessage(
      "Si revelo o comparto mi frase inicial con alguien, mis fondos pueden ser robados.",
    ),
    "w_item_3": MessageLookupByLibrary.simpleMessage(
      "Es mi responsabilidad mantener segura mi frase inicial.",
    ),
    "w_key_12": MessageLookupByLibrary.simpleMessage(
      "Frase inicial incorrecta.",
    ),
    "w_key_8": MessageLookupByLibrary.simpleMessage(
      "Ingrese la frase inicial para la Wallet que desea importar.",
    ),
  };
}
