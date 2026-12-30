// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Failed to remove!`
  String get g_key_1 {
    return Intl.message(
      'Failed to remove!',
      name: 'g_key_1',
      desc: '',
      args: [],
    );
  }

  /// `The ledger is empty!`
  String get g_key_2 {
    return Intl.message(
      'The ledger is empty!',
      name: 'g_key_2',
      desc: '',
      args: [],
    );
  }

  /// `Failed to add!`
  String get g_key_3 {
    return Intl.message('Failed to add!', name: 'g_key_3', desc: '', args: []);
  }

  /// `Scan QR code`
  String get g_key_4 {
    return Intl.message('Scan QR code', name: 'g_key_4', desc: '', args: []);
  }

  /// `Failed to load!`
  String get g_key_5 {
    return Intl.message('Failed to load!', name: 'g_key_5', desc: '', args: []);
  }

  /// `Wallet`
  String get g_key_6 {
    return Intl.message('Wallet', name: 'g_key_6', desc: '', args: []);
  }

  /// `Create`
  String get g_key_7 {
    return Intl.message('Create', name: 'g_key_7', desc: '', args: []);
  }

  /// `All tokens`
  String get g_key_9 {
    return Intl.message('All tokens', name: 'g_key_9', desc: '', args: []);
  }

  /// `Import wallet`
  String get g_key_11 {
    return Intl.message('Import wallet', name: 'g_key_11', desc: '', args: []);
  }

  /// `Create/Import wallet`
  String get g_key_12 {
    return Intl.message(
      'Create/Import wallet',
      name: 'g_key_12',
      desc: '',
      args: [],
    );
  }

  /// `Wallet List`
  String get g_key_13 {
    return Intl.message('Wallet List', name: 'g_key_13', desc: '', args: []);
  }

  /// `Main Wallet`
  String get g_key_14 {
    return Intl.message('Main Wallet', name: 'g_key_14', desc: '', args: []);
  }

  /// `Set as Main Wallet`
  String get g_key_15 {
    return Intl.message(
      'Set as Main Wallet',
      name: 'g_key_15',
      desc: '',
      args: [],
    );
  }

  /// `Select Verify Wallet`
  String get g_key_16 {
    return Intl.message(
      'Select Verify Wallet',
      name: 'g_key_16',
      desc: '',
      args: [],
    );
  }

  /// `Choose Chain`
  String get g_key_17 {
    return Intl.message('Choose Chain', name: 'g_key_17', desc: '', args: []);
  }

  /// `Enter wallet password`
  String get g_key_21 {
    return Intl.message(
      'Enter wallet password',
      name: 'g_key_21',
      desc: '',
      args: [],
    );
  }

  /// `Password doesn't match.`
  String get g_key_25 {
    return Intl.message(
      'Password doesn\'t match.',
      name: 'g_key_25',
      desc: '',
      args: [],
    );
  }

  /// `Balance`
  String get g_key_29 {
    return Intl.message('Balance', name: 'g_key_29', desc: '', args: []);
  }

  /// `Receive`
  String get g_key_33 {
    return Intl.message('Receive', name: 'g_key_33', desc: '', args: []);
  }

  /// `Transfer`
  String get g_key_37 {
    return Intl.message('Transfer', name: 'g_key_37', desc: '', args: []);
  }

  /// `To`
  String get g_key_38 {
    return Intl.message('To', name: 'g_key_38', desc: '', args: []);
  }

  /// `Enter a wallet address`
  String get g_key_41 {
    return Intl.message(
      'Enter a wallet address',
      name: 'g_key_41',
      desc: '',
      args: [],
    );
  }

  /// `Available Balance`
  String get g_key_43 {
    return Intl.message(
      'Available Balance',
      name: 'g_key_43',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get g_key_44 {
    return Intl.message('Amount', name: 'g_key_44', desc: '', args: []);
  }

  /// `Enter an amount more than {value}.`
  String g_key_46(Object value) {
    return Intl.message(
      'Enter an amount more than $value.',
      name: 'g_key_46',
      desc: '',
      args: [value],
    );
  }

  /// `Insufficient funds available to cover this transaction.`
  String get g_key_47 {
    return Intl.message(
      'Insufficient funds available to cover this transaction.',
      name: 'g_key_47',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get g_key_48 {
    return Intl.message('Send', name: 'g_key_48', desc: '', args: []);
  }

  /// `From`
  String get g_key_75 {
    return Intl.message('From', name: 'g_key_75', desc: '', args: []);
  }

  /// `Confirm`
  String get g_key_78 {
    return Intl.message('Confirm', name: 'g_key_78', desc: '', args: []);
  }

  /// `Cancel`
  String get g_key_79 {
    return Intl.message('Cancel', name: 'g_key_79', desc: '', args: []);
  }

  /// `Settings`
  String get g_key_94 {
    return Intl.message('Settings', name: 'g_key_94', desc: '', args: []);
  }

  /// `Gas limit`
  String get g_key_101 {
    return Intl.message('Gas limit', name: 'g_key_101', desc: '', args: []);
  }

  /// `No more`
  String get g_key_105 {
    return Intl.message('No more', name: 'g_key_105', desc: '', args: []);
  }

  /// `Loading `
  String get g_key_106 {
    return Intl.message('Loading ', name: 'g_key_106', desc: '', args: []);
  }

  /// `Address Book`
  String get g_key_108 {
    return Intl.message('Address Book', name: 'g_key_108', desc: '', args: []);
  }

  /// `Manage`
  String get g_key_110 {
    return Intl.message('Manage', name: 'g_key_110', desc: '', args: []);
  }

  /// `New address`
  String get g_key_112 {
    return Intl.message('New address', name: 'g_key_112', desc: '', args: []);
  }

  /// `Delete`
  String get g_key_113 {
    return Intl.message('Delete', name: 'g_key_113', desc: '', args: []);
  }

  /// `Save`
  String get g_key_115 {
    return Intl.message('Save', name: 'g_key_115', desc: '', args: []);
  }

  /// `Copy`
  String get g_key_119 {
    return Intl.message('Copy', name: 'g_key_119', desc: '', args: []);
  }

  /// `Theme`
  String get g_key_126 {
    return Intl.message('Theme', name: 'g_key_126', desc: '', args: []);
  }

  /// `System`
  String get g_key_127 {
    return Intl.message('System', name: 'g_key_127', desc: '', args: []);
  }

  /// `Light`
  String get g_key_128 {
    return Intl.message('Light', name: 'g_key_128', desc: '', args: []);
  }

  /// `Dark`
  String get g_key_129 {
    return Intl.message('Dark', name: 'g_key_129', desc: '', args: []);
  }

  /// `No data`
  String get g_key_132 {
    return Intl.message('No data', name: 'g_key_132', desc: '', args: []);
  }

  /// `Amount not valid`
  String get g_key_134 {
    return Intl.message(
      'Amount not valid',
      name: 'g_key_134',
      desc: '',
      args: [],
    );
  }

  /// `Amount greater than {value}.`
  String g_key_135(Object value) {
    return Intl.message(
      'Amount greater than $value.',
      name: 'g_key_135',
      desc: '',
      args: [value],
    );
  }

  /// `Transaction successful`
  String get g_key_140 {
    return Intl.message(
      'Transaction successful',
      name: 'g_key_140',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password`
  String get g_key_146 {
    return Intl.message(
      'Incorrect password',
      name: 'g_key_146',
      desc: '',
      args: [],
    );
  }

  /// `Testnet`
  String get g_key_147 {
    return Intl.message('Testnet', name: 'g_key_147', desc: '', args: []);
  }

  /// `Mainnet`
  String get g_key_148 {
    return Intl.message('Mainnet', name: 'g_key_148', desc: '', args: []);
  }

  /// `System language`
  String get g_key_149 {
    return Intl.message(
      'System language',
      name: 'g_key_149',
      desc: '',
      args: [],
    );
  }

  /// `Wallet address`
  String get g_key_155 {
    return Intl.message(
      'Wallet address',
      name: 'g_key_155',
      desc: '',
      args: [],
    );
  }

  /// `Scan to copy address`
  String get g_key_156 {
    return Intl.message(
      'Scan to copy address',
      name: 'g_key_156',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get g_key_159 {
    return Intl.message('Add', name: 'g_key_159', desc: '', args: []);
  }

  /// `Symbol`
  String get g_key_163 {
    return Intl.message('Symbol', name: 'g_key_163', desc: '', args: []);
  }

  /// `Paste`
  String get g_key_166 {
    return Intl.message('Paste', name: 'g_key_166', desc: '', args: []);
  }

  /// `Transaction failed`
  String get g_key_175 {
    return Intl.message(
      'Transaction failed',
      name: 'g_key_175',
      desc: '',
      args: [],
    );
  }

  /// `This is my wallet address`
  String get g_key_179 {
    return Intl.message(
      'This is my wallet address',
      name: 'g_key_179',
      desc: '',
      args: [],
    );
  }

  /// `Other`
  String get g_key_181 {
    return Intl.message('Other', name: 'g_key_181', desc: '', args: []);
  }

  /// `Successfully saved`
  String get g_key_185 {
    return Intl.message(
      'Successfully saved',
      name: 'g_key_185',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get g_key_191 {
    return Intl.message('Success', name: 'g_key_191', desc: '', args: []);
  }

  /// `Are you sure you want to delete the wallet?`
  String get g_key_192 {
    return Intl.message(
      'Are you sure you want to delete the wallet?',
      name: 'g_key_192',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get g_key_193 {
    return Intl.message('Active', name: 'g_key_193', desc: '', args: []);
  }

  /// `No permission to access the camera.`
  String get g_key_195 {
    return Intl.message(
      'No permission to access the camera.',
      name: 'g_key_195',
      desc: '',
      args: [],
    );
  }

  /// `Explorer`
  String get g_key_196 {
    return Intl.message('Explorer', name: 'g_key_196', desc: '', args: []);
  }

  /// `Max`
  String get g_key_197 {
    return Intl.message('Max', name: 'g_key_197', desc: '', args: []);
  }

  /// `Assets`
  String get g_key_198 {
    return Intl.message('Assets', name: 'g_key_198', desc: '', args: []);
  }

  /// `Transaction Overview`
  String get g_key_202 {
    return Intl.message(
      'Transaction Overview',
      name: 'g_key_202',
      desc: '',
      args: [],
    );
  }

  /// `link error, scan QR Code again.`
  String get g_key_203 {
    return Intl.message(
      'link error, scan QR Code again.',
      name: 'g_key_203',
      desc: '',
      args: [],
    );
  }

  /// `Password Edit`
  String get g_key_206 {
    return Intl.message('Password Edit', name: 'g_key_206', desc: '', args: []);
  }

  /// `Old Password`
  String get g_key_207 {
    return Intl.message('Old Password', name: 'g_key_207', desc: '', args: []);
  }

  /// `Syncing balances...`
  String get g_key_208 {
    return Intl.message(
      'Syncing balances...',
      name: 'g_key_208',
      desc: '',
      args: [],
    );
  }

  /// `Private Key`
  String get g_key_209 {
    return Intl.message('Private Key', name: 'g_key_209', desc: '', args: []);
  }

  /// `Private key error`
  String get g_key_210 {
    return Intl.message(
      'Private key error',
      name: 'g_key_210',
      desc: '',
      args: [],
    );
  }

  /// `Market Information`
  String get g_key_213 {
    return Intl.message(
      'Market Information',
      name: 'g_key_213',
      desc: '',
      args: [],
    );
  }

  /// `The wallet already exists, the wallet name is "{value}"`
  String g_key_214(Object value) {
    return Intl.message(
      'The wallet already exists, the wallet name is "$value"',
      name: 'g_key_214',
      desc: '',
      args: [value],
    );
  }

  /// `Parsing response data error!`
  String get g_key_error_1 {
    return Intl.message(
      'Parsing response data error!',
      name: 'g_key_error_1',
      desc: '',
      args: [],
    );
  }

  /// `Unknown error!`
  String get g_key_error_3 {
    return Intl.message(
      'Unknown error!',
      name: 'g_key_error_3',
      desc: '',
      args: [],
    );
  }

  /// `Network connection timed out, please check network settings!`
  String get g_key_error_4 {
    return Intl.message(
      'Network connection timed out, please check network settings!',
      name: 'g_key_error_4',
      desc: '',
      args: [],
    );
  }

  /// `The server is abnormal. Please try again later!`
  String get g_key_error_5 {
    return Intl.message(
      'The server is abnormal. Please try again later!',
      name: 'g_key_error_5',
      desc: '',
      args: [],
    );
  }

  /// `Request has been cancelled, please request again!`
  String get g_key_error_8 {
    return Intl.message(
      'Request has been cancelled, please request again!',
      name: 'g_key_error_8',
      desc: '',
      args: [],
    );
  }

  /// `Dio Error`
  String get g_key_error_10 {
    return Intl.message(
      'Dio Error',
      name: 'g_key_error_10',
      desc: '',
      args: [],
    );
  }

  /// `Request syntax error`
  String get g_key_error_11 {
    return Intl.message(
      'Request syntax error',
      name: 'g_key_error_11',
      desc: '',
      args: [],
    );
  }

  /// `Unauthorized, please log in`
  String get g_key_error_12 {
    return Intl.message(
      'Unauthorized, please log in',
      name: 'g_key_error_12',
      desc: '',
      args: [],
    );
  }

  /// `Access denied`
  String get g_key_error_13 {
    return Intl.message(
      'Access denied',
      name: 'g_key_error_13',
      desc: '',
      args: [],
    );
  }

  /// `Request error`
  String get g_key_error_14 {
    return Intl.message(
      'Request error',
      name: 'g_key_error_14',
      desc: '',
      args: [],
    );
  }

  /// `Request timed out`
  String get g_key_error_15 {
    return Intl.message(
      'Request timed out',
      name: 'g_key_error_15',
      desc: '',
      args: [],
    );
  }

  /// `Server abnormal`
  String get g_key_error_16 {
    return Intl.message(
      'Server abnormal',
      name: 'g_key_error_16',
      desc: '',
      args: [],
    );
  }

  /// `Service not implemented`
  String get g_key_error_17 {
    return Intl.message(
      'Service not implemented',
      name: 'g_key_error_17',
      desc: '',
      args: [],
    );
  }

  /// `Gateway error`
  String get g_key_error_18 {
    return Intl.message(
      'Gateway error',
      name: 'g_key_error_18',
      desc: '',
      args: [],
    );
  }

  /// `Service is not available`
  String get g_key_error_19 {
    return Intl.message(
      'Service is not available',
      name: 'g_key_error_19',
      desc: '',
      args: [],
    );
  }

  /// `Gateway timeout`
  String get g_key_error_20 {
    return Intl.message(
      'Gateway timeout',
      name: 'g_key_error_20',
      desc: '',
      args: [],
    );
  }

  /// `HTTP version is not supported`
  String get g_key_error_21 {
    return Intl.message(
      'HTTP version is not supported',
      name: 'g_key_error_21',
      desc: '',
      args: [],
    );
  }

  /// `The request failed, error code:`
  String get g_key_error_22 {
    return Intl.message(
      'The request failed, error code:',
      name: 'g_key_error_22',
      desc: '',
      args: [],
    );
  }

  /// `System is busy, please try again later`
  String get g_key_error_23 {
    return Intl.message(
      'System is busy, please try again later',
      name: 'g_key_error_23',
      desc: '',
      args: [],
    );
  }

  /// `Request frequency is too fast`
  String get g_key_error_24 {
    return Intl.message(
      'Request frequency is too fast',
      name: 'g_key_error_24',
      desc: '',
      args: [],
    );
  }

  /// `Decoding failed`
  String get g_key_error_25 {
    return Intl.message(
      'Decoding failed',
      name: 'g_key_error_25',
      desc: '',
      args: [],
    );
  }

  /// `The transaction is already on the chain`
  String get g_key_error_26 {
    return Intl.message(
      'The transaction is already on the chain',
      name: 'g_key_error_26',
      desc: '',
      args: [],
    );
  }

  /// `Certificate configuration error!`
  String get g_key_error_27 {
    return Intl.message(
      'Certificate configuration error!',
      name: 'g_key_error_27',
      desc: '',
      args: [],
    );
  }

  /// `Status code configuration error!`
  String get g_key_error_28 {
    return Intl.message(
      'Status code configuration error!',
      name: 'g_key_error_28',
      desc: '',
      args: [],
    );
  }

  /// `Transaction`
  String get s_key_3 {
    return Intl.message('Transaction', name: 's_key_3', desc: '', args: []);
  }

  /// `Language`
  String get s_key_4 {
    return Intl.message('Language', name: 's_key_4', desc: '', args: []);
  }

  /// `About App`
  String get s_key_10 {
    return Intl.message('About App', name: 's_key_10', desc: '', args: []);
  }

  /// `Security`
  String get s_key_11 {
    return Intl.message('Security', name: 's_key_11', desc: '', args: []);
  }

  /// `Please enter the URL`
  String get g_browser_key1 {
    return Intl.message(
      'Please enter the URL',
      name: 'g_browser_key1',
      desc: '',
      args: [],
    );
  }

  /// `Bookmarks`
  String get g_browser_key3 {
    return Intl.message(
      'Bookmarks',
      name: 'g_browser_key3',
      desc: '',
      args: [],
    );
  }

  /// `No bookmarks added yet`
  String get g_browser_key4 {
    return Intl.message(
      'No bookmarks added yet',
      name: 'g_browser_key4',
      desc: '',
      args: [],
    );
  }

  /// `Bookmark`
  String get g_browser_key5 {
    return Intl.message('Bookmark', name: 'g_browser_key5', desc: '', args: []);
  }

  /// `Name`
  String get g_browser_key6 {
    return Intl.message('Name', name: 'g_browser_key6', desc: '', args: []);
  }

  /// `Please enter the Name`
  String get g_browser_key7 {
    return Intl.message(
      'Please enter the Name',
      name: 'g_browser_key7',
      desc: '',
      args: [],
    );
  }

  /// `URL`
  String get g_browser_key8 {
    return Intl.message('URL', name: 'g_browser_key8', desc: '', args: []);
  }

  /// `Description`
  String get g_browser_key9 {
    return Intl.message(
      'Description',
      name: 'g_browser_key9',
      desc: '',
      args: [],
    );
  }

  /// `Enter a description`
  String get g_browser_key10 {
    return Intl.message(
      'Enter a description',
      name: 'g_browser_key10',
      desc: '',
      args: [],
    );
  }

  /// `Browser`
  String get g_browser_key11 {
    return Intl.message('Browser', name: 'g_browser_key11', desc: '', args: []);
  }

  /// `Clear Browser Cache`
  String get g_browser_key12 {
    return Intl.message(
      'Clear Browser Cache',
      name: 'g_browser_key12',
      desc: '',
      args: [],
    );
  }

  /// `Connect DApp automatically`
  String get g_browser_key13 {
    return Intl.message(
      'Connect DApp automatically',
      name: 'g_browser_key13',
      desc: '',
      args: [],
    );
  }

  /// `Close all`
  String get g_browser_key16 {
    return Intl.message(
      'Close all',
      name: 'g_browser_key16',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get g_browser_key17 {
    return Intl.message('Done', name: 'g_browser_key17', desc: '', args: []);
  }

  /// `History`
  String get g_browser_key18 {
    return Intl.message('History', name: 'g_browser_key18', desc: '', args: []);
  }

  /// `Clear All History`
  String get g_browser_key19 {
    return Intl.message(
      'Clear All History',
      name: 'g_browser_key19',
      desc: '',
      args: [],
    );
  }

  /// `Clear all browsing history?`
  String get g_browser_key20 {
    return Intl.message(
      'Clear all browsing history?',
      name: 'g_browser_key20',
      desc: '',
      args: [],
    );
  }

  /// `History cleared`
  String get g_browser_key21 {
    return Intl.message(
      'History cleared',
      name: 'g_browser_key21',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get g_browser_key22 {
    return Intl.message('Today', name: 'g_browser_key22', desc: '', args: []);
  }

  /// `Yesterday`
  String get g_browser_key23 {
    return Intl.message(
      'Yesterday',
      name: 'g_browser_key23',
      desc: '',
      args: [],
    );
  }

  /// `Discover DApps`
  String get g_browser_key24 {
    return Intl.message(
      'Discover DApps',
      name: 'g_browser_key24',
      desc: '',
      args: [],
    );
  }

  /// `Popular`
  String get g_browser_key25 {
    return Intl.message('Popular', name: 'g_browser_key25', desc: '', args: []);
  }

  /// `DEX`
  String get g_browser_key26 {
    return Intl.message('DEX', name: 'g_browser_key26', desc: '', args: []);
  }

  /// `DeFi`
  String get g_browser_key27 {
    return Intl.message('DeFi', name: 'g_browser_key27', desc: '', args: []);
  }

  /// `NFT`
  String get g_browser_key28 {
    return Intl.message('NFT', name: 'g_browser_key28', desc: '', args: []);
  }

  /// `Bridge`
  String get g_browser_key29 {
    return Intl.message('Bridge', name: 'g_browser_key29', desc: '', args: []);
  }

  /// `Tools`
  String get g_browser_key30 {
    return Intl.message('Tools', name: 'g_browser_key30', desc: '', args: []);
  }

  /// `Connect`
  String get g_connect_key1 {
    return Intl.message('Connect', name: 'g_connect_key1', desc: '', args: []);
  }

  /// `Disconnect`
  String get g_connect_key2 {
    return Intl.message(
      'Disconnect',
      name: 'g_connect_key2',
      desc: '',
      args: [],
    );
  }

  /// `Reject`
  String get g_connect_key3 {
    return Intl.message('Reject', name: 'g_connect_key3', desc: '', args: []);
  }

  /// `Available Networks`
  String get g_connect_key11 {
    return Intl.message(
      'Available Networks',
      name: 'g_connect_key11',
      desc: '',
      args: [],
    );
  }

  /// `Message sign`
  String get g_connect_key12 {
    return Intl.message(
      'Message sign',
      name: 'g_connect_key12',
      desc: '',
      args: [],
    );
  }

  /// `Connecting`
  String get g_connect_key13 {
    return Intl.message(
      'Connecting',
      name: 'g_connect_key13',
      desc: '',
      args: [],
    );
  }

  /// `Pairing, please wait.`
  String get g_connect_key14 {
    return Intl.message(
      'Pairing, please wait.',
      name: 'g_connect_key14',
      desc: '',
      args: [],
    );
  }

  /// `Biometric Scan Tips`
  String get g_face_1 {
    return Intl.message(
      'Biometric Scan Tips',
      name: 'g_face_1',
      desc: '',
      args: [],
    );
  }

  /// `Tips`
  String get g_face_3 {
    return Intl.message('Tips', name: 'g_face_3', desc: '', args: []);
  }

  /// `To set`
  String get g_face_5 {
    return Intl.message('To set', name: 'g_face_5', desc: '', args: []);
  }

  /// `Scan your face or fingerprint to continue.`
  String get g_face_7 {
    return Intl.message(
      'Scan your face or fingerprint to continue.',
      name: 'g_face_7',
      desc: '',
      args: [],
    );
  }

  /// `Return`
  String get g_face_8 {
    return Intl.message('Return', name: 'g_face_8', desc: '', args: []);
  }

  /// `Scan your fingerprint or face for authentication.`
  String get g_face_10 {
    return Intl.message(
      'Scan your fingerprint or face for authentication.',
      name: 'g_face_10',
      desc: '',
      args: [],
    );
  }

  /// `You pay`
  String get g_swap_key_3 {
    return Intl.message('You pay', name: 'g_swap_key_3', desc: '', args: []);
  }

  /// `You get`
  String get g_swap_key_4 {
    return Intl.message('You get', name: 'g_swap_key_4', desc: '', args: []);
  }

  /// `Preview Swap`
  String get g_swap_key_5 {
    return Intl.message(
      'Preview Swap',
      name: 'g_swap_key_5',
      desc: '',
      args: [],
    );
  }

  /// `Try again`
  String get g_swap_key_6 {
    return Intl.message('Try again', name: 'g_swap_key_6', desc: '', args: []);
  }

  /// `{value} Insufficient Balance.`
  String g_swap_key_14(Object value) {
    return Intl.message(
      '$value Insufficient Balance.',
      name: 'g_swap_key_14',
      desc: '',
      args: [value],
    );
  }

  /// `Get coin price error.`
  String get g_swap_key_15 {
    return Intl.message(
      'Get coin price error.',
      name: 'g_swap_key_15',
      desc: '',
      args: [],
    );
  }

  /// `By proceeding, you agree with the following `
  String get g_swap_key_16 {
    return Intl.message(
      'By proceeding, you agree with the following ',
      name: 'g_swap_key_16',
      desc: '',
      args: [],
    );
  }

  /// `Terms and Conditions.`
  String get g_swap_key_17 {
    return Intl.message(
      'Terms and Conditions.',
      name: 'g_swap_key_17',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get g_swap_key_18 {
    return Intl.message('Finish', name: 'g_swap_key_18', desc: '', args: []);
  }

  /// `Your swap will be distributed shortly.Please be patient.`
  String get g_swap_key_19 {
    return Intl.message(
      'Your swap will be distributed shortly.Please be patient.',
      name: 'g_swap_key_19',
      desc: '',
      args: [],
    );
  }

  /// `{value} incoming...`
  String g_swap_key_20(Object value) {
    return Intl.message(
      '$value incoming...',
      name: 'g_swap_key_20',
      desc: '',
      args: [value],
    );
  }

  /// `Costs to run a node: Group Verification 1-49 N Basic Node: 50 N Premium Node: 100 N Pro Node: 500 N.`
  String get g_swap_key_21 {
    return Intl.message(
      'Costs to run a node: Group Verification 1-49 N Basic Node: 50 N Premium Node: 100 N Pro Node: 500 N.',
      name: 'g_swap_key_21',
      desc: '',
      args: [],
    );
  }

  /// `Expire`
  String get g_swap_key_22 {
    return Intl.message('Expire', name: 'g_swap_key_22', desc: '', args: []);
  }

  /// `Unpaid`
  String get g_swap_key_23 {
    return Intl.message('Unpaid', name: 'g_swap_key_23', desc: '', args: []);
  }

  /// `Confirming payment`
  String get g_swap_key_24 {
    return Intl.message(
      'Confirming payment',
      name: 'g_swap_key_24',
      desc: '',
      args: [],
    );
  }

  /// `To be distributed`
  String get g_swap_key_25 {
    return Intl.message(
      'To be distributed',
      name: 'g_swap_key_25',
      desc: '',
      args: [],
    );
  }

  /// `Swap Summary`
  String get g_swap_key_28 {
    return Intl.message(
      'Swap Summary',
      name: 'g_swap_key_28',
      desc: '',
      args: [],
    );
  }

  /// `New Balance`
  String get g_swap_key_29 {
    return Intl.message(
      'New Balance',
      name: 'g_swap_key_29',
      desc: '',
      args: [],
    );
  }

  /// `Date`
  String get g_swap_key_30 {
    return Intl.message('Date', name: 'g_swap_key_30', desc: '', args: []);
  }

  /// `{value} swapped in-app will be distributed shortly to your wallet and cannot be sold via this process. It can be used to run a node.`
  String g_swap_key_31(Object value) {
    return Intl.message(
      '$value swapped in-app will be distributed shortly to your wallet and cannot be sold via this process. It can be used to run a node.',
      name: 'g_swap_key_31',
      desc: '',
      args: [value],
    );
  }

  /// `Swaps can be viewed on the relevant chain explorers (Etherscan, BscScan, TRONSCAN and our own).`
  String get g_swap_key_32 {
    return Intl.message(
      'Swaps can be viewed on the relevant chain explorers (Etherscan, BscScan, TRONSCAN and our own).',
      name: 'g_swap_key_32',
      desc: '',
      args: [],
    );
  }

  /// `Swap to N`
  String get g_swap_key_33 {
    return Intl.message('Swap to N', name: 'g_swap_key_33', desc: '', args: []);
  }

  /// `Swap`
  String get g_swap_key_35 {
    return Intl.message('Swap', name: 'g_swap_key_35', desc: '', args: []);
  }

  /// `Transaction history`
  String get g_key_tran_1 {
    return Intl.message(
      'Transaction history',
      name: 'g_key_tran_1',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Detail`
  String get g_key_tran_4 {
    return Intl.message(
      'Transaction Detail',
      name: 'g_key_tran_4',
      desc: '',
      args: [],
    );
  }

  /// `Please view transaction receipts in history`
  String get g_key_tran_6 {
    return Intl.message(
      'Please view transaction receipts in history',
      name: 'g_key_tran_6',
      desc: '',
      args: [],
    );
  }

  /// `Spend amount`
  String get g_key_tran_7 {
    return Intl.message(
      'Spend amount',
      name: 'g_key_tran_7',
      desc: '',
      args: [],
    );
  }

  /// `Get amount`
  String get g_key_tran_8 {
    return Intl.message('Get amount', name: 'g_key_tran_8', desc: '', args: []);
  }

  /// `Max {value} characters`
  String g_token_m_key_1(Object value) {
    return Intl.message(
      'Max $value characters',
      name: 'g_token_m_key_1',
      desc: '',
      args: [value],
    );
  }

  /// `0~18 uint`
  String get g_token_m_key_2 {
    return Intl.message(
      '0~18 uint',
      name: 'g_token_m_key_2',
      desc: '',
      args: [],
    );
  }

  /// `Import tokens`
  String get g_token_m_key_3 {
    return Intl.message(
      'Import tokens',
      name: 'g_token_m_key_3',
      desc: '',
      args: [],
    );
  }

  /// `All networks`
  String get g_token_m_key_4 {
    return Intl.message(
      'All networks',
      name: 'g_token_m_key_4',
      desc: '',
      args: [],
    );
  }

  /// `Custom Token`
  String get g_token_m_key_5 {
    return Intl.message(
      'Custom Token',
      name: 'g_token_m_key_5',
      desc: '',
      args: [],
    );
  }

  /// `Token address`
  String get g_token_m_key_6 {
    return Intl.message(
      'Token address',
      name: 'g_token_m_key_6',
      desc: '',
      args: [],
    );
  }

  /// `Token symbol`
  String get g_token_m_key_7 {
    return Intl.message(
      'Token symbol',
      name: 'g_token_m_key_7',
      desc: '',
      args: [],
    );
  }

  /// `Token decimal`
  String get g_token_m_key_8 {
    return Intl.message(
      'Token decimal',
      name: 'g_token_m_key_8',
      desc: '',
      args: [],
    );
  }

  /// `Import`
  String get g_token_m_key_9 {
    return Intl.message('Import', name: 'g_token_m_key_9', desc: '', args: []);
  }

  /// `Anyone can create a token, including creating fake versions of existing tokens. Always research a token before importing it.`
  String get g_token_m_key_10 {
    return Intl.message(
      'Anyone can create a token, including creating fake versions of existing tokens. Always research a token before importing it.',
      name: 'g_token_m_key_10',
      desc: '',
      args: [],
    );
  }

  /// `Tokens`
  String get g_token_m_key_11 {
    return Intl.message('Tokens', name: 'g_token_m_key_11', desc: '', args: []);
  }

  /// `Search Token`
  String get g_token_m_key_12 {
    return Intl.message(
      'Search Token',
      name: 'g_token_m_key_12',
      desc: '',
      args: [],
    );
  }

  /// `Chain Name`
  String get g_token_m_key_13 {
    return Intl.message(
      'Chain Name',
      name: 'g_token_m_key_13',
      desc: '',
      args: [],
    );
  }

  /// `Chain symbol`
  String get g_token_m_key_14 {
    return Intl.message(
      'Chain symbol',
      name: 'g_token_m_key_14',
      desc: '',
      args: [],
    );
  }

  /// `Chain ID`
  String get g_token_m_key_15 {
    return Intl.message(
      'Chain ID',
      name: 'g_token_m_key_15',
      desc: '',
      args: [],
    );
  }

  /// `Decimal`
  String get g_token_m_key_16 {
    return Intl.message(
      'Decimal',
      name: 'g_token_m_key_16',
      desc: '',
      args: [],
    );
  }

  /// `RPC`
  String get g_token_m_key_17 {
    return Intl.message('RPC', name: 'g_token_m_key_17', desc: '', args: []);
  }

  /// `Add custom chain`
  String get g_token_m_key_19 {
    return Intl.message(
      'Add custom chain',
      name: 'g_token_m_key_19',
      desc: '',
      args: [],
    );
  }

  /// `Add Tokens`
  String get g_token_m_key_20 {
    return Intl.message(
      'Add Tokens',
      name: 'g_token_m_key_20',
      desc: '',
      args: [],
    );
  }

  /// `Format Error!`
  String get g_token_m_key_21 {
    return Intl.message(
      'Format Error!',
      name: 'g_token_m_key_21',
      desc: '',
      args: [],
    );
  }

  /// `{value} chain APP is already supported!`
  String g_token_m_key_22(Object value) {
    return Intl.message(
      '$value chain APP is already supported!',
      name: 'g_token_m_key_22',
      desc: '',
      args: [value],
    );
  }

  /// `{value} chain APP is already supported, do you want to add it?`
  String g_token_m_key_23(Object value) {
    return Intl.message(
      '$value chain APP is already supported, do you want to add it?',
      name: 'g_token_m_key_23',
      desc: '',
      args: [value],
    );
  }

  /// `{value} address test link failed!`
  String g_token_m_key_24(Object value) {
    return Intl.message(
      '$value address test link failed!',
      name: 'g_token_m_key_24',
      desc: '',
      args: [value],
    );
  }

  /// `This Chain ID is already in use by another network.`
  String get g_token_m_key_chainid_conflict {
    return Intl.message(
      'This Chain ID is already in use by another network.',
      name: 'g_token_m_key_chainid_conflict',
      desc: '',
      args: [],
    );
  }

  /// `Remove Network`
  String get g_key_remove_network {
    return Intl.message(
      'Remove Network',
      name: 'g_key_remove_network',
      desc: '',
      args: [],
    );
  }

  /// `Remove custom network {value}? Balances on this network will no longer be shown. Your assets on chain are not affected.`
  String g_key_remove_network_confirm(Object value) {
    return Intl.message(
      'Remove custom network $value? Balances on this network will no longer be shown. Your assets on chain are not affected.',
      name: 'g_key_remove_network_confirm',
      desc: '',
      args: [value],
    );
  }

  /// `Popular networks (tap to fill)`
  String get g_key_chain_presets {
    return Intl.message(
      'Popular networks (tap to fill)',
      name: 'g_key_chain_presets',
      desc: '',
      args: [],
    );
  }

  /// `Block Explorer URL (optional)`
  String get g_key_block_explorer_optional {
    return Intl.message(
      'Block Explorer URL (optional)',
      name: 'g_key_block_explorer_optional',
      desc: '',
      args: [],
    );
  }

  /// `The RPC reports Chain ID {value}, which does not match the value you entered.`
  String g_token_m_key_chainid_mismatch(Object value) {
    return Intl.message(
      'The RPC reports Chain ID $value, which does not match the value you entered.',
      name: 'g_token_m_key_chainid_mismatch',
      desc: '',
      args: [value],
    );
  }

  /// `Tokens can only be sent within the same network. Sending from other networks may result in loss.`
  String get g_app_share_key_1 {
    return Intl.message(
      'Tokens can only be sent within the same network. Sending from other networks may result in loss.',
      name: 'g_app_share_key_1',
      desc: '',
      args: [],
    );
  }

  /// `Scan to receive`
  String get g_app_share_key_2 {
    return Intl.message(
      'Scan to receive',
      name: 'g_app_share_key_2',
      desc: '',
      args: [],
    );
  }

  /// `Market Cap`
  String get g_key_m_2 {
    return Intl.message('Market Cap', name: 'g_key_m_2', desc: '', args: []);
  }

  /// `Trading Volume`
  String get g_key_m_3 {
    return Intl.message(
      'Trading Volume',
      name: 'g_key_m_3',
      desc: '',
      args: [],
    );
  }

  /// `Total Supply`
  String get g_key_m_4 {
    return Intl.message('Total Supply', name: 'g_key_m_4', desc: '', args: []);
  }

  /// `In Circulation`
  String get g_key_m_5 {
    return Intl.message(
      'In Circulation',
      name: 'g_key_m_5',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get g_key_m_6 {
    return Intl.message('About', name: 'g_key_m_6', desc: '', args: []);
  }

  /// `More`
  String get g_key_m_7 {
    return Intl.message('More', name: 'g_key_m_7', desc: '', args: []);
  }

  /// `Links`
  String get g_key_m_8 {
    return Intl.message('Links', name: 'g_key_m_8', desc: '', args: []);
  }

  /// `Website`
  String get g_key_m_9 {
    return Intl.message('Website', name: 'g_key_m_9', desc: '', args: []);
  }

  /// `Facebook`
  String get g_key_m_10 {
    return Intl.message('Facebook', name: 'g_key_m_10', desc: '', args: []);
  }

  /// `Twitter`
  String get g_key_m_11 {
    return Intl.message('Twitter', name: 'g_key_m_11', desc: '', args: []);
  }

  /// `Reddit`
  String get g_key_m_14 {
    return Intl.message('Reddit', name: 'g_key_m_14', desc: '', args: []);
  }

  /// `Browser`
  String get g_key_m_15 {
    return Intl.message('Browser', name: 'g_key_m_15', desc: '', args: []);
  }

  /// `Telegram`
  String get g_key_m_16 {
    return Intl.message('Telegram', name: 'g_key_m_16', desc: '', args: []);
  }

  /// `Discord`
  String get g_key_m_17 {
    return Intl.message('Discord', name: 'g_key_m_17', desc: '', args: []);
  }

  /// `Youtube`
  String get g_key_m_18 {
    return Intl.message('Youtube', name: 'g_key_m_18', desc: '', args: []);
  }

  /// `Instagram`
  String get g_key_m_19 {
    return Intl.message('Instagram', name: 'g_key_m_19', desc: '', args: []);
  }

  /// `Completed`
  String get g_key_t_1 {
    return Intl.message('Completed', name: 'g_key_t_1', desc: '', args: []);
  }

  /// `Pending`
  String get g_key_t_2 {
    return Intl.message('Pending', name: 'g_key_t_2', desc: '', args: []);
  }

  /// `Failure`
  String get g_key_t_3 {
    return Intl.message('Failure', name: 'g_key_t_3', desc: '', args: []);
  }

  /// `Not confirmed`
  String get g_tx_status_unconfirmed {
    return Intl.message(
      'Not confirmed',
      name: 'g_tx_status_unconfirmed',
      desc: '',
      args: [],
    );
  }

  /// `No confirmation from the chain yet and the result is unknown. It is still being checked and may still complete. Check it in a block explorer before sending again.`
  String get g_tx_status_unconfirmed_hint {
    return Intl.message(
      'No confirmation from the chain yet and the result is unknown. It is still being checked and may still complete. Check it in a block explorer before sending again.',
      name: 'g_tx_status_unconfirmed_hint',
      desc: '',
      args: [],
    );
  }

  /// `Transfer out`
  String get g_key_t_4 {
    return Intl.message('Transfer out', name: 'g_key_t_4', desc: '', args: []);
  }

  /// `Transfer in`
  String get g_key_t_5 {
    return Intl.message('Transfer in', name: 'g_key_t_5', desc: '', args: []);
  }

  /// `Gas Used`
  String get g_key_t_6 {
    return Intl.message('Gas Used', name: 'g_key_t_6', desc: '', args: []);
  }

  /// `Gas`
  String get g_key_t_7 {
    return Intl.message('Gas', name: 'g_key_t_7', desc: '', args: []);
  }

  /// `Gas price`
  String get g_key_t_15 {
    return Intl.message('Gas price', name: 'g_key_t_15', desc: '', args: []);
  }

  /// `Max gas fee`
  String get g_key_t_16 {
    return Intl.message('Max gas fee', name: 'g_key_t_16', desc: '', args: []);
  }

  /// `Max fee per gas`
  String get g_key_t_17 {
    return Intl.message(
      'Max fee per gas',
      name: 'g_key_t_17',
      desc: '',
      args: [],
    );
  }

  /// `You do not have enough "{value}"`
  String g_key_t_29(Object value) {
    return Intl.message(
      'You do not have enough "$value"',
      name: 'g_key_t_29',
      desc: '',
      args: [value],
    );
  }

  /// `Proceed`
  String get g_key_t_31 {
    return Intl.message('Proceed', name: 'g_key_t_31', desc: '', args: []);
  }

  /// `Wallet password`
  String get g_key_t_32 {
    return Intl.message(
      'Wallet password',
      name: 'g_key_t_32',
      desc: '',
      args: [],
    );
  }

  /// `Wrong wallet password`
  String get g_key_t_34 {
    return Intl.message(
      'Wrong wallet password',
      name: 'g_key_t_34',
      desc: '',
      args: [],
    );
  }

  /// `Please enter wallet password`
  String get g_key_t_35 {
    return Intl.message(
      'Please enter wallet password',
      name: 'g_key_t_35',
      desc: '',
      args: [],
    );
  }

  /// `Gas Fee Rate`
  String get g_key_t_36 {
    return Intl.message('Gas Fee Rate', name: 'g_key_t_36', desc: '', args: []);
  }

  /// `The latest block Gas Fee Rate average`
  String get g_key_t_37 {
    return Intl.message(
      'The latest block Gas Fee Rate average',
      name: 'g_key_t_37',
      desc: '',
      args: [],
    );
  }

  /// `Enter a whole number greater than 0.`
  String get g_key_t_43 {
    return Intl.message(
      'Enter a whole number greater than 0.',
      name: 'g_key_t_43',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get data`
  String get g_key_t_44 {
    return Intl.message(
      'Failed to get data',
      name: 'g_key_t_44',
      desc: '',
      args: [],
    );
  }

  /// `Failed to get "{value}" account`
  String g_key_t_45(Object value) {
    return Intl.message(
      'Failed to get "$value" account',
      name: 'g_key_t_45',
      desc: '',
      args: [value],
    );
  }

  /// `Check receiving address account`
  String get g_key_t_46 {
    return Intl.message(
      'Check receiving address account',
      name: 'g_key_t_46',
      desc: '',
      args: [],
    );
  }

  /// `Find`
  String get g_key_t_47 {
    return Intl.message('Find', name: 'g_key_t_47', desc: '', args: []);
  }

  /// `No account`
  String get g_key_t_49 {
    return Intl.message('No account', name: 'g_key_t_49', desc: '', args: []);
  }

  /// `Invalid address`
  String get g_key_t_50 {
    return Intl.message(
      'Invalid address',
      name: 'g_key_t_50',
      desc: '',
      args: [],
    );
  }

  /// `Account verification succeeded`
  String get g_key_t_51 {
    return Intl.message(
      'Account verification succeeded',
      name: 'g_key_t_51',
      desc: '',
      args: [],
    );
  }

  /// `Minimum {value} XRP for first transfer`
  String g_key_t_52(Object value) {
    return Intl.message(
      'Minimum $value XRP for first transfer',
      name: 'g_key_t_52',
      desc: '',
      args: [value],
    );
  }

  /// `Profile`
  String get g_home_key1 {
    return Intl.message('Profile', name: 'g_home_key1', desc: '', args: []);
  }

  /// `News`
  String get g_home_key2 {
    return Intl.message('News', name: 'g_home_key2', desc: '', args: []);
  }

  /// `Verification`
  String get g_home_key3 {
    return Intl.message(
      'Verification',
      name: 'g_home_key3',
      desc: '',
      args: [],
    );
  }

  /// `Invite a friend`
  String get g_home_key9 {
    return Intl.message(
      'Invite a friend',
      name: 'g_home_key9',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get login_email {
    return Intl.message('Email', name: 'login_email', desc: '', args: []);
  }

  /// `Transactions`
  String get g_coin_key_1 {
    return Intl.message(
      'Transactions',
      name: 'g_coin_key_1',
      desc: '',
      args: [],
    );
  }

  /// `Verification Status`
  String get g_mining_key_5 {
    return Intl.message(
      'Verification Status',
      name: 'g_mining_key_5',
      desc: '',
      args: [],
    );
  }

  /// `Lock N to start verifying rewards.`
  String get g_mining_key_6 {
    return Intl.message(
      'Lock N to start verifying rewards.',
      name: 'g_mining_key_6',
      desc: '',
      args: [],
    );
  }

  /// `Unlock Date`
  String get g_mining_key_7 {
    return Intl.message(
      'Unlock Date',
      name: 'g_mining_key_7',
      desc: '',
      args: [],
    );
  }

  /// `Background Verification`
  String get g_mining_key_9 {
    return Intl.message(
      'Background Verification',
      name: 'g_mining_key_9',
      desc: '',
      args: [],
    );
  }

  /// `Today's reward`
  String get g_mining_key_10 {
    return Intl.message(
      'Today\'s reward',
      name: 'g_mining_key_10',
      desc: '',
      args: [],
    );
  }

  /// `Yesterday’s Rewards`
  String get g_mining_key_11 {
    return Intl.message(
      'Yesterday’s Rewards',
      name: 'g_mining_key_11',
      desc: '',
      args: [],
    );
  }

  /// `Reward accumulates daily and is only sent to your N wallet when it reaches ~0.5 N.`
  String get g_mining_key_12 {
    return Intl.message(
      'Reward accumulates daily and is only sent to your N wallet when it reaches ~0.5 N.',
      name: 'g_mining_key_12',
      desc: '',
      args: [],
    );
  }

  /// `Total Rewards`
  String get g_mining_key_13 {
    return Intl.message(
      'Total Rewards',
      name: 'g_mining_key_13',
      desc: '',
      args: [],
    );
  }

  /// `Mined Value`
  String get g_mining_key_14 {
    return Intl.message(
      'Mined Value',
      name: 'g_mining_key_14',
      desc: '',
      args: [],
    );
  }

  /// `Task detail`
  String get g_mining_key_15 {
    return Intl.message(
      'Task detail',
      name: 'g_mining_key_15',
      desc: '',
      args: [],
    );
  }

  /// `Profit count`
  String get g_mining_key_23 {
    return Intl.message(
      'Profit count',
      name: 'g_mining_key_23',
      desc: '',
      args: [],
    );
  }

  /// `Select Plans`
  String get g_mining_key_31 {
    return Intl.message(
      'Select Plans',
      name: 'g_mining_key_31',
      desc: '',
      args: [],
    );
  }

  /// `Unlock Period: Unlockable at any time`
  String get g_mining_key_32 {
    return Intl.message(
      'Unlock Period: Unlockable at any time',
      name: 'g_mining_key_32',
      desc: '',
      args: [],
    );
  }

  /// `Unlock Period:`
  String get g_mining_unlock_period {
    return Intl.message(
      'Unlock Period:',
      name: 'g_mining_unlock_period',
      desc: '',
      args: [],
    );
  }

  /// `Unlockable at any time`
  String get g_mining_unlockable_anytime {
    return Intl.message(
      'Unlockable at any time',
      name: 'g_mining_unlockable_anytime',
      desc: '',
      args: [],
    );
  }

  /// `Max Reward Annually`
  String get g_mining_key_33 {
    return Intl.message(
      'Max Reward Annually',
      name: 'g_mining_key_33',
      desc: '',
      args: [],
    );
  }

  /// `Reward Distribution`
  String get g_mining_key_34 {
    return Intl.message(
      'Reward Distribution',
      name: 'g_mining_key_34',
      desc: '',
      args: [],
    );
  }

  /// `Daily Limit`
  String get g_mining_key_35 {
    return Intl.message(
      'Daily Limit',
      name: 'g_mining_key_35',
      desc: '',
      args: [],
    );
  }

  /// `Speed`
  String get g_mining_key_36 {
    return Intl.message('Speed', name: 'g_mining_key_36', desc: '', args: []);
  }

  /// `Verification Plans`
  String get g_mining_key_37 {
    return Intl.message(
      'Verification Plans',
      name: 'g_mining_key_37',
      desc: '',
      args: [],
    );
  }

  /// `Select the payment method`
  String get g_mining_key_38 {
    return Intl.message(
      'Select the payment method',
      name: 'g_mining_key_38',
      desc: '',
      args: [],
    );
  }

  /// `Payment Methods`
  String get g_mining_key_39 {
    return Intl.message(
      'Payment Methods',
      name: 'g_mining_key_39',
      desc: '',
      args: [],
    );
  }

  /// `Pay using N`
  String get g_mining_key_40 {
    return Intl.message(
      'Pay using N',
      name: 'g_mining_key_40',
      desc: '',
      args: [],
    );
  }

  /// `Wallet Balance`
  String get g_mining_key_42 {
    return Intl.message(
      'Wallet Balance',
      name: 'g_mining_key_42',
      desc: '',
      args: [],
    );
  }

  /// `You do not have enough N for this transaction`
  String get g_mining_key_43 {
    return Intl.message(
      'You do not have enough N for this transaction',
      name: 'g_mining_key_43',
      desc: '',
      args: [],
    );
  }

  /// `Disabled`
  String get g_mining_key_47 {
    return Intl.message(
      'Disabled',
      name: 'g_mining_key_47',
      desc: '',
      args: [],
    );
  }

  /// `View more`
  String get g_mining_key_49 {
    return Intl.message(
      'View more',
      name: 'g_mining_key_49',
      desc: '',
      args: [],
    );
  }

  /// `Entry`
  String get g_mining_key_62 {
    return Intl.message('Entry', name: 'g_mining_key_62', desc: '', args: []);
  }

  /// `Advanced Node`
  String get g_mining_key_66 {
    return Intl.message(
      'Advanced Node',
      name: 'g_mining_key_66',
      desc: '',
      args: [],
    );
  }

  /// `Entry Node`
  String get g_mining_key_67 {
    return Intl.message(
      'Entry Node',
      name: 'g_mining_key_67',
      desc: '',
      args: [],
    );
  }

  /// `Pro Node`
  String get g_mining_key_68 {
    return Intl.message(
      'Pro Node',
      name: 'g_mining_key_68',
      desc: '',
      args: [],
    );
  }

  /// `500 blocks/day~70 mins`
  String get g_mining_key_69 {
    return Intl.message(
      '500 blocks/day~70 mins',
      name: 'g_mining_key_69',
      desc: '',
      args: [],
    );
  }

  /// `100 blocks/day~15 mins`
  String get g_mining_key_70 {
    return Intl.message(
      '100 blocks/day~15 mins',
      name: 'g_mining_key_70',
      desc: '',
      args: [],
    );
  }

  /// `{value} N every {value1} blocks mined`
  String g_mining_key_71(Object value, Object value1) {
    return Intl.message(
      '$value N every $value1 blocks mined',
      name: 'g_mining_key_71',
      desc: '',
      args: [value, value1],
    );
  }

  /// `128 seconds per check`
  String get g_mining_key_72 {
    return Intl.message(
      '128 seconds per check',
      name: 'g_mining_key_72',
      desc: '',
      args: [],
    );
  }

  /// `The test chain is being upgraded and blocks cannot be verified temporarily.`
  String get g_mining_key_74 {
    return Intl.message(
      'The test chain is being upgraded and blocks cannot be verified temporarily.',
      name: 'g_mining_key_74',
      desc: '',
      args: [],
    );
  }

  /// `Failing to complete tasks for four consecutive days will result in no earnings and a risk of penalty.`
  String get g_mining_key_75 {
    return Intl.message(
      'Failing to complete tasks for four consecutive days will result in no earnings and a risk of penalty.',
      name: 'g_mining_key_75',
      desc: '',
      args: [],
    );
  }

  /// `Risk Score`
  String get g_mining_key_76 {
    return Intl.message(
      'Risk Score',
      name: 'g_mining_key_76',
      desc: '',
      args: [],
    );
  }

  /// `Redeem`
  String get g_mining_key_77 {
    return Intl.message('Redeem', name: 'g_mining_key_77', desc: '', args: []);
  }

  /// `Please save the verifier's public and private key pair first.`
  String get g_mining_key_78 {
    return Intl.message(
      'Please save the verifier\'s public and private key pair first.',
      name: 'g_mining_key_78',
      desc: '',
      args: [],
    );
  }

  /// `Export`
  String get g_mining_key_79 {
    return Intl.message('Export', name: 'g_mining_key_79', desc: '', args: []);
  }

  /// `Insufficient funds for transfer.`
  String get g_mining_key_80 {
    return Intl.message(
      'Insufficient funds for transfer.',
      name: 'g_mining_key_80',
      desc: '',
      args: [],
    );
  }

  /// `Validator List`
  String get g_mining_key_81 {
    return Intl.message(
      'Validator List',
      name: 'g_mining_key_81',
      desc: '',
      args: [],
    );
  }

  /// `Import validator`
  String get g_mining_key_82 {
    return Intl.message(
      'Import validator',
      name: 'g_mining_key_82',
      desc: '',
      args: [],
    );
  }

  /// `The validator already exists`
  String get g_mining_key_83 {
    return Intl.message(
      'The validator already exists',
      name: 'g_mining_key_83',
      desc: '',
      args: [],
    );
  }

  /// `Low Risk`
  String get g_mining_key_84 {
    return Intl.message(
      'Low Risk',
      name: 'g_mining_key_84',
      desc: '',
      args: [],
    );
  }

  /// `Moderately Risk`
  String get g_mining_key_85 {
    return Intl.message(
      'Moderately Risk',
      name: 'g_mining_key_85',
      desc: '',
      args: [],
    );
  }

  /// `7-Day Rewards`
  String get g_mining_key_86 {
    return Intl.message(
      '7-Day Rewards',
      name: 'g_mining_key_86',
      desc: '',
      args: [],
    );
  }

  /// `High Risk`
  String get g_mining_key_87 {
    return Intl.message(
      'High Risk',
      name: 'g_mining_key_87',
      desc: '',
      args: [],
    );
  }

  /// `The contract is loading and cannot be verified at this time. Please wait a moment!`
  String get g_mining_key_88 {
    return Intl.message(
      'The contract is loading and cannot be verified at this time. Please wait a moment!',
      name: 'g_mining_key_88',
      desc: '',
      args: [],
    );
  }

  /// `Safety Tips`
  String get g_mining_key_89 {
    return Intl.message(
      'Safety Tips',
      name: 'g_mining_key_89',
      desc: '',
      args: [],
    );
  }

  /// `Please keep your private key or mnemonic phrase safe.`
  String get g_mining_key_90 {
    return Intl.message(
      'Please keep your private key or mnemonic phrase safe.',
      name: 'g_mining_key_90',
      desc: '',
      args: [],
    );
  }

  /// `Your private key or mnemonic phrase is the only credential for accessing your wallet assets.`
  String get g_mining_key_91 {
    return Intl.message(
      'Your private key or mnemonic phrase is the only credential for accessing your wallet assets.',
      name: 'g_mining_key_91',
      desc: '',
      args: [],
    );
  }

  /// `Please keep it in a safe place (paper, password manager, etc.).`
  String get g_mining_key_92 {
    return Intl.message(
      'Please keep it in a safe place (paper, password manager, etc.).',
      name: 'g_mining_key_92',
      desc: '',
      args: [],
    );
  }

  /// `Do not take screenshots, upload them to the internet, or share them with anyone.`
  String get g_mining_key_93 {
    return Intl.message(
      'Do not take screenshots, upload them to the internet, or share them with anyone.',
      name: 'g_mining_key_93',
      desc: '',
      args: [],
    );
  }

  /// `Once lost or compromised, your wallet assets cannot be recovered.`
  String get g_mining_key_94 {
    return Intl.message(
      'Once lost or compromised, your wallet assets cannot be recovered.',
      name: 'g_mining_key_94',
      desc: '',
      args: [],
    );
  }

  /// `Confirm and save`
  String get g_mining_key_95 {
    return Intl.message(
      'Confirm and save',
      name: 'g_mining_key_95',
      desc: '',
      args: [],
    );
  }

  /// `Set a password and encrypt`
  String get g_mining_key_96 {
    return Intl.message(
      'Set a password and encrypt',
      name: 'g_mining_key_96',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the encryption password`
  String get g_mining_key_97 {
    return Intl.message(
      'Please enter the encryption password',
      name: 'g_mining_key_97',
      desc: '',
      args: [],
    );
  }

  /// `Must be {value} characters`
  String g_mining_key_98(Object value) {
    return Intl.message(
      'Must be $value characters',
      name: 'g_mining_key_98',
      desc: '',
      args: [value],
    );
  }

  /// `Please re-enter your password to ensure it's correct`
  String get g_mining_key_99 {
    return Intl.message(
      'Please re-enter your password to ensure it\'s correct',
      name: 'g_mining_key_99',
      desc: '',
      args: [],
    );
  }

  /// `Please treat the data below as an important key. We recommend copying and backing it up to a trusted location immediately.`
  String get g_mining_key_100 {
    return Intl.message(
      'Please treat the data below as an important key. We recommend copying and backing it up to a trusted location immediately.',
      name: 'g_mining_key_100',
      desc: '',
      args: [],
    );
  }

  /// `Copy Data`
  String get g_mining_key_101 {
    return Intl.message(
      'Copy Data',
      name: 'g_mining_key_101',
      desc: '',
      args: [],
    );
  }

  /// `Inactive`
  String get g_mining_key_102 {
    return Intl.message(
      'Inactive',
      name: 'g_mining_key_102',
      desc: '',
      args: [],
    );
  }

  /// `Import successful`
  String get g_mining_key_104 {
    return Intl.message(
      'Import successful',
      name: 'g_mining_key_104',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted data cannot be empty!`
  String get g_mining_key_105 {
    return Intl.message(
      'Encrypted data cannot be empty!',
      name: 'g_mining_key_105',
      desc: '',
      args: [],
    );
  }

  /// `Password cannot be empty!`
  String get g_mining_key_106 {
    return Intl.message(
      'Password cannot be empty!',
      name: 'g_mining_key_106',
      desc: '',
      args: [],
    );
  }

  /// `Decryption failed. Please check if the password is correct!`
  String get g_mining_key_107 {
    return Intl.message(
      'Decryption failed. Please check if the password is correct!',
      name: 'g_mining_key_107',
      desc: '',
      args: [],
    );
  }

  /// `Unsupported encrypted data format!`
  String get g_mining_key_108 {
    return Intl.message(
      'Unsupported encrypted data format!',
      name: 'g_mining_key_108',
      desc: '',
      args: [],
    );
  }

  /// `Import failed:{value}`
  String g_mining_key_109(Object value) {
    return Intl.message(
      'Import failed:$value',
      name: 'g_mining_key_109',
      desc: '',
      args: [value],
    );
  }

  /// `Encrypted data`
  String get g_mining_key_110 {
    return Intl.message(
      'Encrypted data',
      name: 'g_mining_key_110',
      desc: '',
      args: [],
    );
  }

  /// `Import files`
  String get g_mining_key_111 {
    return Intl.message(
      'Import files',
      name: 'g_mining_key_111',
      desc: '',
      args: [],
    );
  }

  /// `Please enter encrypted data.`
  String get g_mining_key_112 {
    return Intl.message(
      'Please enter encrypted data.',
      name: 'g_mining_key_112',
      desc: '',
      args: [],
    );
  }

  /// `Importing...`
  String get g_mining_key_113 {
    return Intl.message(
      'Importing...',
      name: 'g_mining_key_113',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation`
  String get g_mining_key_114 {
    return Intl.message(
      'Confirmation',
      name: 'g_mining_key_114',
      desc: '',
      args: [],
    );
  }

  /// `Redemption takes some time, please wait a moment!`
  String get g_mining_key_115 {
    return Intl.message(
      'Redemption takes some time, please wait a moment!',
      name: 'g_mining_key_115',
      desc: '',
      args: [],
    );
  }

  /// `A staking balance of at least {value} is required to earn rewards.`
  String g_mining_key_116(Object value) {
    return Intl.message(
      'A staking balance of at least $value is required to earn rewards.',
      name: 'g_mining_key_116',
      desc: '',
      args: [value],
    );
  }

  /// `Unlock N?`
  String get g_mining_key20 {
    return Intl.message(
      'Unlock N?',
      name: 'g_mining_key20',
      desc: '',
      args: [],
    );
  }

  /// `Cloud Verification Activity`
  String get g_mining_key31 {
    return Intl.message(
      'Cloud Verification Activity',
      name: 'g_mining_key31',
      desc: '',
      args: [],
    );
  }

  /// `Setup requires a small amount for gas.`
  String get g_mining_key46 {
    return Intl.message(
      'Setup requires a small amount for gas.',
      name: 'g_mining_key46',
      desc: '',
      args: [],
    );
  }

  /// `You have successfully joined a Group Node on N42Wallet. Share the link to invite friends, activate the Node and start verification!`
  String get g_mining_key60 {
    return Intl.message(
      'You have successfully joined a Group Node on N42Wallet. Share the link to invite friends, activate the Node and start verification!',
      name: 'g_mining_key60',
      desc: '',
      args: [],
    );
  }

  /// `Share to friends`
  String get g_mining_key61 {
    return Intl.message(
      'Share to friends',
      name: 'g_mining_key61',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get g_mining_key62 {
    return Intl.message('Continue', name: 'g_mining_key62', desc: '', args: []);
  }

  /// `You have successfully set up a {value} and will begin verification with N42Wallet!`
  String g_mining_key63(Object value) {
    return Intl.message(
      'You have successfully set up a $value and will begin verification with N42Wallet!',
      name: 'g_mining_key63',
      desc: '',
      args: [value],
    );
  }

  /// `Join my {value} group on @N42Wallet to be an early miner of a Layer 1 chain, and get crypto on your phone!`
  String g_mining_key73(Object value) {
    return Intl.message(
      'Join my $value group on @N42Wallet to be an early miner of a Layer 1 chain, and get crypto on your phone!',
      name: 'g_mining_key73',
      desc: '',
      args: [value],
    );
  }

  /// `I just set up a node on @N42Wallet and started verification on mobile devices! Come and join me. The decentralized future is mobile!`
  String get g_mining_key74 {
    return Intl.message(
      'I just set up a node on @N42Wallet and started verification on mobile devices! Come and join me. The decentralized future is mobile!',
      name: 'g_mining_key74',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to lock {value} N until {value1} to run a node?`
  String g_mining_key76(String value, String value1) {
    return Intl.message(
      'Are you sure you want to lock $value N until $value1 to run a node?',
      name: 'g_mining_key76',
      desc: '',
      args: [value, value1],
    );
  }

  /// `Redemption available after 768s.`
  String get g_mining_key86 {
    return Intl.message(
      'Redemption available after 768s.',
      name: 'g_mining_key86',
      desc: '',
      args: [],
    );
  }

  /// `Requests before that will not be processed.`
  String get g_mining_key87 {
    return Intl.message(
      'Requests before that will not be processed.',
      name: 'g_mining_key87',
      desc: '',
      args: [],
    );
  }

  /// `Time`
  String get g_key_wallet_k25 {
    return Intl.message('Time', name: 'g_key_wallet_k25', desc: '', args: []);
  }

  /// `Result`
  String get g_key_wallet_k33 {
    return Intl.message('Result', name: 'g_key_wallet_k33', desc: '', args: []);
  }

  /// `Transaction hash`
  String get g_key_wallet_k37 {
    return Intl.message(
      'Transaction hash',
      name: 'g_key_wallet_k37',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get g_key_wallet_k47 {
    return Intl.message('Add', name: 'g_key_wallet_k47', desc: '', args: []);
  }

  /// `Path`
  String get g_key_wallet_k53 {
    return Intl.message('Path', name: 'g_key_wallet_k53', desc: '', args: []);
  }

  /// `Block`
  String get g_key_wallet_k54 {
    return Intl.message('Block', name: 'g_key_wallet_k54', desc: '', args: []);
  }

  /// `Value`
  String get g_key_wallet_k55 {
    return Intl.message('Value', name: 'g_key_wallet_k55', desc: '', args: []);
  }

  /// `Nonce`
  String get g_key_wallet_k56 {
    return Intl.message('Nonce', name: 'g_key_wallet_k56', desc: '', args: []);
  }

  /// `Accelerate`
  String get g_key_wallet_k57 {
    return Intl.message(
      'Accelerate',
      name: 'g_key_wallet_k57',
      desc: '',
      args: [],
    );
  }

  /// `Note`
  String get g_key_wallet_k58 {
    return Intl.message('Note', name: 'g_key_wallet_k58', desc: '', args: []);
  }

  /// `No {value} chain added.`
  String g_key_wallet_m1(Object value) {
    return Intl.message(
      'No $value chain added.',
      name: 'g_key_wallet_m1',
      desc: '',
      args: [value],
    );
  }

  /// `The current token has not been added.`
  String get g_key_wallet_m2 {
    return Intl.message(
      'The current token has not been added.',
      name: 'g_key_wallet_m2',
      desc: '',
      args: [],
    );
  }

  /// `No address found for {value}.`
  String g_key_wallet_m3(Object value) {
    return Intl.message(
      'No address found for $value.',
      name: 'g_key_wallet_m3',
      desc: '',
      args: [value],
    );
  }

  /// `The current token balance is insufficient.`
  String get g_key_wallet_m4 {
    return Intl.message(
      'The current token balance is insufficient.',
      name: 'g_key_wallet_m4',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient balance of {value}.`
  String g_key_wallet_m5(Object value) {
    return Intl.message(
      'Insufficient balance of $value.',
      name: 'g_key_wallet_m5',
      desc: '',
      args: [value],
    );
  }

  /// `Signing error`
  String get g_key_wallet_m6 {
    return Intl.message(
      'Signing error',
      name: 'g_key_wallet_m6',
      desc: '',
      args: [],
    );
  }

  /// `{value} has unfinished transactions, please try again later.`
  String g_key_wallet_m19(Object value) {
    return Intl.message(
      '$value has unfinished transactions, please try again later.',
      name: 'g_key_wallet_m19',
      desc: '',
      args: [value],
    );
  }

  /// `Enter your seed phrase with words separated by spaces`
  String get g_key_wallet_m21 {
    return Intl.message(
      'Enter your seed phrase with words separated by spaces',
      name: 'g_key_wallet_m21',
      desc: '',
      args: [],
    );
  }

  /// `Import Wallet`
  String get g_key_wallet_m22 {
    return Intl.message(
      'Import Wallet',
      name: 'g_key_wallet_m22',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get g_key_wallet_c4 {
    return Intl.message('Start', name: 'g_key_wallet_c4', desc: '', args: []);
  }

  /// `Check Seed Phrase`
  String get g_key_wallet_c6 {
    return Intl.message(
      'Check Seed Phrase',
      name: 'g_key_wallet_c6',
      desc: '',
      args: [],
    );
  }

  /// `Now enter your seed phrase.`
  String get g_key_wallet_c7 {
    return Intl.message(
      'Now enter your seed phrase.',
      name: 'g_key_wallet_c7',
      desc: '',
      args: [],
    );
  }

  /// `Set Phrase`
  String get g_key_wallet_c8 {
    return Intl.message(
      'Set Phrase',
      name: 'g_key_wallet_c8',
      desc: '',
      args: [],
    );
  }

  /// `Please make sure you record your seed phrase and store it safely. You'll need it to import or recover your cryptocurrency wallet.`
  String get g_key_wallet_c9 {
    return Intl.message(
      'Please make sure you record your seed phrase and store it safely. You\'ll need it to import or recover your cryptocurrency wallet.',
      name: 'g_key_wallet_c9',
      desc: '',
      args: [],
    );
  }

  /// `View Seed Phrase`
  String get g_key_wallet_c10 {
    return Intl.message(
      'View Seed Phrase',
      name: 'g_key_wallet_c10',
      desc: '',
      args: [],
    );
  }

  /// `Now try to put your seed phrase again.`
  String get g_key_wallet_c12 {
    return Intl.message(
      'Now try to put your seed phrase again.',
      name: 'g_key_wallet_c12',
      desc: '',
      args: [],
    );
  }

  /// `Import Account`
  String get g_key_wallet_c13 {
    return Intl.message(
      'Import Account',
      name: 'g_key_wallet_c13',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get g_key_wallet_c14 {
    return Intl.message(
      'Create Account',
      name: 'g_key_wallet_c14',
      desc: '',
      args: [],
    );
  }

  /// `You’re all done!`
  String get g_key_wallet_c15 {
    return Intl.message(
      'You’re all done!',
      name: 'g_key_wallet_c15',
      desc: '',
      args: [],
    );
  }

  /// `You can now fully enjoy your wallet.`
  String get g_key_wallet_c16 {
    return Intl.message(
      'You can now fully enjoy your wallet.',
      name: 'g_key_wallet_c16',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get g_key_wallet_c17 {
    return Intl.message(
      'Get Started',
      name: 'g_key_wallet_c17',
      desc: '',
      args: [],
    );
  }

  /// `Skip for now`
  String get g_key_wallet_c18 {
    return Intl.message(
      'Skip for now',
      name: 'g_key_wallet_c18',
      desc: '',
      args: [],
    );
  }

  /// `You can skip backing up the seed phrase for now, and do it again in Settings at any time if you need to.`
  String get g_key_wallet_c19 {
    return Intl.message(
      'You can skip backing up the seed phrase for now, and do it again in Settings at any time if you need to.',
      name: 'g_key_wallet_c19',
      desc: '',
      args: [],
    );
  }

  /// `Create directly`
  String get g_key_wallet_c21 {
    return Intl.message(
      'Create directly',
      name: 'g_key_wallet_c21',
      desc: '',
      args: [],
    );
  }

  /// `created successfully`
  String get g_key_wallet_c22 {
    return Intl.message(
      'created successfully',
      name: 'g_key_wallet_c22',
      desc: '',
      args: [],
    );
  }

  /// `If you want to check your wallet detail or export keystore, you can go to Sidebar > Manage Wallet `
  String get g_key_wallet_c23 {
    return Intl.message(
      'If you want to check your wallet detail or export keystore, you can go to Sidebar > Manage Wallet ',
      name: 'g_key_wallet_c23',
      desc: '',
      args: [],
    );
  }

  /// `Export my keystore`
  String get g_key_wallet_c24 {
    return Intl.message(
      'Export my keystore',
      name: 'g_key_wallet_c24',
      desc: '',
      args: [],
    );
  }

  /// `Secure your wallet by backing it up`
  String get g_key_wallet_c25 {
    return Intl.message(
      'Secure your wallet by backing it up',
      name: 'g_key_wallet_c25',
      desc: '',
      args: [],
    );
  }

  /// `A keystore is a repository of security certificates and associated private keys.`
  String get g_key_wallet_c26 {
    return Intl.message(
      'A keystore is a repository of security certificates and associated private keys.',
      name: 'g_key_wallet_c26',
      desc: '',
      args: [],
    );
  }

  /// `Step 1: Go to Manage Wallet.`
  String get g_key_wallet_c27 {
    return Intl.message(
      'Step 1: Go to Manage Wallet.',
      name: 'g_key_wallet_c27',
      desc: '',
      args: [],
    );
  }

  /// `Step 2: Select Wallet Address.`
  String get g_key_wallet_c28 {
    return Intl.message(
      'Step 2: Select Wallet Address.',
      name: 'g_key_wallet_c28',
      desc: '',
      args: [],
    );
  }

  /// `Step 3: Press Export Keystore.`
  String get g_key_wallet_c29 {
    return Intl.message(
      'Step 3: Press Export Keystore.',
      name: 'g_key_wallet_c29',
      desc: '',
      args: [],
    );
  }

  /// `Go to Manage Wallet`
  String get g_key_wallet_c30 {
    return Intl.message(
      'Go to Manage Wallet',
      name: 'g_key_wallet_c30',
      desc: '',
      args: [],
    );
  }

  /// `Back to homepage`
  String get g_key_wallet_c31 {
    return Intl.message(
      'Back to homepage',
      name: 'g_key_wallet_c31',
      desc: '',
      args: [],
    );
  }

  /// `Add Wallet`
  String get g_key_wallet_c32 {
    return Intl.message(
      'Add Wallet',
      name: 'g_key_wallet_c32',
      desc: '',
      args: [],
    );
  }

  /// `Create a wallet using a seed phrase.`
  String get g_key_wallet_c33 {
    return Intl.message(
      'Create a wallet using a seed phrase.',
      name: 'g_key_wallet_c33',
      desc: '',
      args: [],
    );
  }

  /// `Enter a wallet name`
  String get g_key_wallet_c34 {
    return Intl.message(
      'Enter a wallet name',
      name: 'g_key_wallet_c34',
      desc: '',
      args: [],
    );
  }

  /// `You haven't backed up your wallet seed phrase!`
  String get g_key_wallet_c35 {
    return Intl.message(
      'You haven\'t backed up your wallet seed phrase!',
      name: 'g_key_wallet_c35',
      desc: '',
      args: [],
    );
  }

  /// `Backup Now`
  String get g_key_wallet_c36 {
    return Intl.message(
      'Backup Now',
      name: 'g_key_wallet_c36',
      desc: '',
      args: [],
    );
  }

  /// `Set Wallet Password`
  String get g_key_wallet_c37 {
    return Intl.message(
      'Set Wallet Password',
      name: 'g_key_wallet_c37',
      desc: '',
      args: [],
    );
  }

  /// `Backup Wallet`
  String get g_key_wallet_c38 {
    return Intl.message(
      'Backup Wallet',
      name: 'g_key_wallet_c38',
      desc: '',
      args: [],
    );
  }

  /// `Please record the following seed phrase`
  String get g_key_wallet_c39 {
    return Intl.message(
      'Please record the following seed phrase',
      name: 'g_key_wallet_c39',
      desc: '',
      args: [],
    );
  }

  /// `Internet-connected devices may expose your information. We recommend that you write down the seed phrase and store it securely.`
  String get g_key_wallet_c40 {
    return Intl.message(
      'Internet-connected devices may expose your information. We recommend that you write down the seed phrase and store it securely.',
      name: 'g_key_wallet_c40',
      desc: '',
      args: [],
    );
  }

  /// `Warning: Do not disclose your seed phrase to anyone. N42Wallet will never ask you for this information. Please be extremely cautious and store it offline securely. If your seed phrase is exposed, you may lose all your assets and be unable to recover them.`
  String get g_key_wallet_c41 {
    return Intl.message(
      'Warning: Do not disclose your seed phrase to anyone. N42Wallet will never ask you for this information. Please be extremely cautious and store it offline securely. If your seed phrase is exposed, you may lose all your assets and be unable to recover them.',
      name: 'g_key_wallet_c41',
      desc: '',
      args: [],
    );
  }

  /// `Warning: The seed phrase is the only way to recover your wallet assets.`
  String get g_key_wallet_c42 {
    return Intl.message(
      'Warning: The seed phrase is the only way to recover your wallet assets.',
      name: 'g_key_wallet_c42',
      desc: '',
      args: [],
    );
  }

  /// `Next step`
  String get g_key_wallet_c43 {
    return Intl.message(
      'Next step',
      name: 'g_key_wallet_c43',
      desc: '',
      args: [],
    );
  }

  /// `Click to view seed phrase`
  String get g_key_wallet_c44 {
    return Intl.message(
      'Click to view seed phrase',
      name: 'g_key_wallet_c44',
      desc: '',
      args: [],
    );
  }

  /// `Please make sure there are no other people or cameras around`
  String get g_key_wallet_c45 {
    return Intl.message(
      'Please make sure there are no other people or cameras around',
      name: 'g_key_wallet_c45',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Seed Phrase`
  String get g_key_wallet_c46 {
    return Intl.message(
      'Confirm Seed Phrase',
      name: 'g_key_wallet_c46',
      desc: '',
      args: [],
    );
  }

  /// `Wallet Information`
  String get g_key_wallet_c47 {
    return Intl.message(
      'Wallet Information',
      name: 'g_key_wallet_c47',
      desc: '',
      args: [],
    );
  }

  /// `Wallet name`
  String get g_key_wallet_c48 {
    return Intl.message(
      'Wallet name',
      name: 'g_key_wallet_c48',
      desc: '',
      args: [],
    );
  }

  /// `Please backup your wallet seed phrase first!`
  String get g_key_wallet_c49 {
    return Intl.message(
      'Please backup your wallet seed phrase first!',
      name: 'g_key_wallet_c49',
      desc: '',
      args: [],
    );
  }

  /// `Manage Wallet`
  String get g_key_wallet_manage {
    return Intl.message(
      'Manage Wallet',
      name: 'g_key_wallet_manage',
      desc: '',
      args: [],
    );
  }

  /// `Export Keystore`
  String get g_key_ex_keystore {
    return Intl.message(
      'Export Keystore',
      name: 'g_key_ex_keystore',
      desc: '',
      args: [],
    );
  }

  /// `Backup Tips`
  String get g_key_ex_keystore_1 {
    return Intl.message(
      'Backup Tips',
      name: 'g_key_ex_keystore_1',
      desc: '',
      args: [],
    );
  }

  /// `Obtaining Keystore and password will give the holder full control over wallet assets.`
  String get g_key_ex_keystore_2 {
    return Intl.message(
      'Obtaining Keystore and password will give the holder full control over wallet assets.',
      name: 'g_key_ex_keystore_2',
      desc: '',
      args: [],
    );
  }

  /// `Record carefully and store in a secure location. Keeping multiple physical copies is the safest storage method.`
  String get g_key_ex_keystore_3 {
    return Intl.message(
      'Record carefully and store in a secure location. Keeping multiple physical copies is the safest storage method.',
      name: 'g_key_ex_keystore_3',
      desc: '',
      args: [],
    );
  }

  /// `If your private key is lost, it cannot be retrieved. Back it up physically and store it securely.`
  String get g_key_ex_keystore_4 {
    return Intl.message(
      'If your private key is lost, it cannot be retrieved. Back it up physically and store it securely.',
      name: 'g_key_ex_keystore_4',
      desc: '',
      args: [],
    );
  }

  /// `Save offline`
  String get g_key_ex_keystore_5 {
    return Intl.message(
      'Save offline',
      name: 'g_key_ex_keystore_5',
      desc: '',
      args: [],
    );
  }

  /// `Do not save to any mailbox, notepad, network disk or chat software that isn't secure.`
  String get g_key_ex_keystore_6 {
    return Intl.message(
      'Do not save to any mailbox, notepad, network disk or chat software that isn\'t secure.',
      name: 'g_key_ex_keystore_6',
      desc: '',
      args: [],
    );
  }

  /// `Do not send it over the network`
  String get g_key_ex_keystore_7 {
    return Intl.message(
      'Do not send it over the network',
      name: 'g_key_ex_keystore_7',
      desc: '',
      args: [],
    );
  }

  /// `Never send it through network tools. If hackers obtain it, the loss cannot be recovered.`
  String get g_key_ex_keystore_8 {
    return Intl.message(
      'Never send it through network tools. If hackers obtain it, the loss cannot be recovered.',
      name: 'g_key_ex_keystore_8',
      desc: '',
      args: [],
    );
  }

  /// `Use tools to save`
  String get g_key_ex_keystore_9 {
    return Intl.message(
      'Use tools to save',
      name: 'g_key_ex_keystore_9',
      desc: '',
      args: [],
    );
  }

  /// `Use a password management tool to store.`
  String get g_key_ex_keystore_10 {
    return Intl.message(
      'Use a password management tool to store.',
      name: 'g_key_ex_keystore_10',
      desc: '',
      args: [],
    );
  }

  /// `Copied`
  String get g_key_ex_keystore_11 {
    return Intl.message(
      'Copied',
      name: 'g_key_ex_keystore_11',
      desc: '',
      args: [],
    );
  }

  /// `Copy cancelled`
  String get g_key_ex_keystore_12 {
    return Intl.message(
      'Copy cancelled',
      name: 'g_key_ex_keystore_12',
      desc: '',
      args: [],
    );
  }

  /// `I understand that anyone who obtains this file and password has full control over my funds — loss is permanent and unrecoverable`
  String get g_key_ex_keystore_confirm_risk {
    return Intl.message(
      'I understand that anyone who obtains this file and password has full control over my funds — loss is permanent and unrecoverable',
      name: 'g_key_ex_keystore_confirm_risk',
      desc: '',
      args: [],
    );
  }

  /// `Enter wallet password to confirm export`
  String get g_key_ex_keystore_pwd_title {
    return Intl.message(
      'Enter wallet password to confirm export',
      name: 'g_key_ex_keystore_pwd_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter wallet password to view private key`
  String get g_key_ex_pk_pwd_title {
    return Intl.message(
      'Enter wallet password to view private key',
      name: 'g_key_ex_pk_pwd_title',
      desc: '',
      args: [],
    );
  }

  /// `Identity wallet`
  String get g_key_ex_keystore_13 {
    return Intl.message(
      'Identity wallet',
      name: 'g_key_ex_keystore_13',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted private key file.`
  String get g_key_ex_keystore_15 {
    return Intl.message(
      'Encrypted private key file.',
      name: 'g_key_ex_keystore_15',
      desc: '',
      args: [],
    );
  }

  /// `Import method`
  String get g_key_ex_keystore_16 {
    return Intl.message(
      'Import method',
      name: 'g_key_ex_keystore_16',
      desc: '',
      args: [],
    );
  }

  /// `Keystore file`
  String get g_key_ex_keystore_17 {
    return Intl.message(
      'Keystore file',
      name: 'g_key_ex_keystore_17',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the Keystore information.`
  String get g_key_ex_keystore_18 {
    return Intl.message(
      'Please enter the Keystore information.',
      name: 'g_key_ex_keystore_18',
      desc: '',
      args: [],
    );
  }

  /// `Export PrivateKey`
  String get g_key_ex_keystore_19 {
    return Intl.message(
      'Export PrivateKey',
      name: 'g_key_ex_keystore_19',
      desc: '',
      args: [],
    );
  }

  /// `A current currency wallet already exists.`
  String get g_key_keystore_19 {
    return Intl.message(
      'A current currency wallet already exists.',
      name: 'g_key_keystore_19',
      desc: '',
      args: [],
    );
  }

  /// `Could not read Keystore`
  String get g_key_keystore_21 {
    return Intl.message(
      'Could not read Keystore',
      name: 'g_key_keystore_21',
      desc: '',
      args: [],
    );
  }

  /// `Keystore`
  String get g_key_keystore_22 {
    return Intl.message(
      'Keystore',
      name: 'g_key_keystore_22',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get g_key_nft_2 {
    return Intl.message('Name', name: 'g_key_nft_2', desc: '', args: []);
  }

  /// `Transaction submitted`
  String get g_key_nft_41 {
    return Intl.message(
      'Transaction submitted',
      name: 'g_key_nft_41',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get g_key_nft_141 {
    return Intl.message('Total', name: 'g_key_nft_141', desc: '', args: []);
  }

  /// `Back`
  String get g_key_nft_220 {
    return Intl.message('Back', name: 'g_key_nft_220', desc: '', args: []);
  }

  /// `Enter the seed phrase for the wallet you want to import.`
  String get w_key_8 {
    return Intl.message(
      'Enter the seed phrase for the wallet you want to import.',
      name: 'w_key_8',
      desc: '',
      args: [],
    );
  }

  /// `Seed phrase incorrect.`
  String get w_key_12 {
    return Intl.message(
      'Seed phrase incorrect.',
      name: 'w_key_12',
      desc: '',
      args: [],
    );
  }

  /// `If I lose my secret phrase, my funds will be lost forever.`
  String get w_item_1 {
    return Intl.message(
      'If I lose my secret phrase, my funds will be lost forever.',
      name: 'w_item_1',
      desc: '',
      args: [],
    );
  }

  /// `If I reveal or share my seed phrase to anybody, my funds can get stolen.`
  String get w_item_2 {
    return Intl.message(
      'If I reveal or share my seed phrase to anybody, my funds can get stolen.',
      name: 'w_item_2',
      desc: '',
      args: [],
    );
  }

  /// `It is my responsibility to keep my seed phrase secure.`
  String get w_item_3 {
    return Intl.message(
      'It is my responsibility to keep my seed phrase secure.',
      name: 'w_item_3',
      desc: '',
      args: [],
    );
  }

  /// `Touch ID and Face ID`
  String get g_lock_key1 {
    return Intl.message(
      'Touch ID and Face ID',
      name: 'g_lock_key1',
      desc: '',
      args: [],
    );
  }

  /// `Succeeded`
  String get g_lock_key5 {
    return Intl.message('Succeeded', name: 'g_lock_key5', desc: '', args: []);
  }

  /// `Failed`
  String get g_lock_key6 {
    return Intl.message('Failed', name: 'g_lock_key6', desc: '', args: []);
  }

  /// `Biometric recognition is not enabled`
  String get g_lock_key7 {
    return Intl.message(
      'Biometric recognition is not enabled',
      name: 'g_lock_key7',
      desc: '',
      args: [],
    );
  }

  /// `Add biometric verification?`
  String get g_lock_key8 {
    return Intl.message(
      'Add biometric verification?',
      name: 'g_lock_key8',
      desc: '',
      args: [],
    );
  }

  /// `Add Wallet Password?`
  String get g_lock_key24 {
    return Intl.message(
      'Add Wallet Password?',
      name: 'g_lock_key24',
      desc: '',
      args: [],
    );
  }

  /// `Transfer Verification`
  String get g_lock_key26 {
    return Intl.message(
      'Transfer Verification',
      name: 'g_lock_key26',
      desc: '',
      args: [],
    );
  }

  /// `Require biometric authentication (Face ID / fingerprint) to confirm each wallet transfer.`
  String get g_lock_key27 {
    return Intl.message(
      'Require biometric authentication (Face ID / fingerprint) to confirm each wallet transfer.',
      name: 'g_lock_key27',
      desc: '',
      args: [],
    );
  }

  /// `Gesture Password`
  String get g_lock_key16 {
    return Intl.message(
      'Gesture Password',
      name: 'g_lock_key16',
      desc: '',
      args: [],
    );
  }

  /// `Set Gesture Password`
  String get g_lock_key17 {
    return Intl.message(
      'Set Gesture Password',
      name: 'g_lock_key17',
      desc: '',
      args: [],
    );
  }

  /// `Draw your gesture pattern`
  String get g_lock_key18 {
    return Intl.message(
      'Draw your gesture pattern',
      name: 'g_lock_key18',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your gesture pattern`
  String get g_lock_key19 {
    return Intl.message(
      'Confirm your gesture pattern',
      name: 'g_lock_key19',
      desc: '',
      args: [],
    );
  }

  /// `Draw current gesture`
  String get g_lock_key20 {
    return Intl.message(
      'Draw current gesture',
      name: 'g_lock_key20',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect pattern, {value} attempts remaining`
  String g_lock_key21(String value) {
    return Intl.message(
      'Incorrect pattern, $value attempts remaining',
      name: 'g_lock_key21',
      desc: '',
      args: [value],
    );
  }

  /// `Reset Gesture Password`
  String get g_lock_key22 {
    return Intl.message(
      'Reset Gesture Password',
      name: 'g_lock_key22',
      desc: '',
      args: [],
    );
  }

  /// `Too many failed attempts, please retry`
  String get g_lock_key23 {
    return Intl.message(
      'Too many failed attempts, please retry',
      name: 'g_lock_key23',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect pattern, {value} attempt remaining`
  String g_lock_key25(String value) {
    return Intl.message(
      'Incorrect pattern, $value attempt remaining',
      name: 'g_lock_key25',
      desc: '',
      args: [value],
    );
  }

  /// `Gesture password not set`
  String get g_lock_key28 {
    return Intl.message(
      'Gesture password not set',
      name: 'g_lock_key28',
      desc: '',
      args: [],
    );
  }

  /// `Require gesture authentication to confirm each wallet transfer.`
  String get g_lock_key29 {
    return Intl.message(
      'Require gesture authentication to confirm each wallet transfer.',
      name: 'g_lock_key29',
      desc: '',
      args: [],
    );
  }

  /// `Google Authenticator`
  String get g_google_auth_key1 {
    return Intl.message(
      'Google Authenticator',
      name: 'g_google_auth_key1',
      desc: '',
      args: [],
    );
  }

  /// `Scan the QR code with Google Authenticator app`
  String get g_google_auth_key2 {
    return Intl.message(
      'Scan the QR code with Google Authenticator app',
      name: 'g_google_auth_key2',
      desc: '',
      args: [],
    );
  }

  /// `Or enter the key manually:`
  String get g_google_auth_key3 {
    return Intl.message(
      'Or enter the key manually:',
      name: 'g_google_auth_key3',
      desc: '',
      args: [],
    );
  }

  /// `Enter 6-digit verification code`
  String get g_google_auth_key4 {
    return Intl.message(
      'Enter 6-digit verification code',
      name: 'g_google_auth_key4',
      desc: '',
      args: [],
    );
  }

  /// `Require Google Authenticator to confirm each wallet transfer.`
  String get g_google_auth_key5 {
    return Intl.message(
      'Require Google Authenticator to confirm each wallet transfer.',
      name: 'g_google_auth_key5',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect code, please try again`
  String get g_google_auth_key6 {
    return Intl.message(
      'Incorrect code, please try again',
      name: 'g_google_auth_key6',
      desc: '',
      args: [],
    );
  }

  /// `Google Authenticator not configured`
  String get g_google_auth_key7 {
    return Intl.message(
      'Google Authenticator not configured',
      name: 'g_google_auth_key7',
      desc: '',
      args: [],
    );
  }

  /// `Binding successful`
  String get g_google_auth_key8 {
    return Intl.message(
      'Binding successful',
      name: 'g_google_auth_key8',
      desc: '',
      args: [],
    );
  }

  /// `Link`
  String get google_verification_message10 {
    return Intl.message(
      'Link',
      name: 'google_verification_message10',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get g_key_login {
    return Intl.message('Log In', name: 'g_key_login', desc: '', args: []);
  }

  /// `Log Out`
  String get g_key_logout {
    return Intl.message('Log Out', name: 'g_key_logout', desc: '', args: []);
  }

  /// `Are you sure you want to exit the app?`
  String get g_key_logout_sure {
    return Intl.message(
      'Are you sure you want to exit the app?',
      name: 'g_key_logout_sure',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
  }

  /// `Choose a password(8~18 characters)`
  String get rest_Choose_password {
    return Intl.message(
      'Choose a password(8~18 characters)',
      name: 'rest_Choose_password',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get Verification {
    return Intl.message(
      'Verification',
      name: 'Verification',
      desc: '',
      args: [],
    );
  }

  /// `verification`
  String get verification {
    return Intl.message(
      'verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Copied successfully`
  String get copy {
    return Intl.message(
      'Copied successfully',
      name: 'copy',
      desc: '',
      args: [],
    );
  }

  /// `Photograph`
  String get photograph {
    return Intl.message('Photograph', name: 'photograph', desc: '', args: []);
  }

  /// `0~{value} characters`
  String nicknameMessage(Object value) {
    return Intl.message(
      '0~$value characters',
      name: 'nicknameMessage',
      desc: '',
      args: [value],
    );
  }

  /// `Edit`
  String get Edit {
    return Intl.message('Edit', name: 'Edit', desc: '', args: []);
  }

  /// `Copy Address`
  String get copyAddress {
    return Intl.message(
      'Copy Address',
      name: 'copyAddress',
      desc: '',
      args: [],
    );
  }

  /// `Address Information`
  String get address_Information {
    return Intl.message(
      'Address Information',
      name: 'address_Information',
      desc: '',
      args: [],
    );
  }

  /// `Please Input Address`
  String get please_input_address {
    return Intl.message(
      'Please Input Address',
      name: 'please_input_address',
      desc: '',
      args: [],
    );
  }

  /// `Description(Optional)`
  String get descO {
    return Intl.message(
      'Description(Optional)',
      name: 'descO',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter Password`
  String get repeatPassword {
    return Intl.message(
      'Re-enter Password',
      name: 'repeatPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get rest_Confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'rest_Confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Edit Profile`
  String get personalInformation {
    return Intl.message(
      'Edit Profile',
      name: 'personalInformation',
      desc: '',
      args: [],
    );
  }

  /// `Select from phone gallery`
  String get g_key_personal_1 {
    return Intl.message(
      'Select from phone gallery',
      name: 'g_key_personal_1',
      desc: '',
      args: [],
    );
  }

  /// `Wallet edit`
  String get g_key_wallet_edit {
    return Intl.message(
      'Wallet edit',
      name: 'g_key_wallet_edit',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get login_password {
    return Intl.message('Password', name: 'login_password', desc: '', args: []);
  }

  /// `Important Notice`
  String get importantNotice {
    return Intl.message(
      'Important Notice',
      name: 'importantNotice',
      desc: '',
      args: [],
    );
  }

  /// `File`
  String get file {
    return Intl.message('File', name: 'file', desc: '', args: []);
  }

  /// `Address`
  String get g_key_address {
    return Intl.message('Address', name: 'g_key_address', desc: '', args: []);
  }

  /// `Please enter a name`
  String get g_key_address_1 {
    return Intl.message(
      'Please enter a name',
      name: 'g_key_address_1',
      desc: '',
      args: [],
    );
  }

  /// `Please enter address`
  String get g_key_address_2 {
    return Intl.message(
      'Please enter address',
      name: 'g_key_address_2',
      desc: '',
      args: [],
    );
  }

  /// `Please select a coin type`
  String get g_key_address_3 {
    return Intl.message(
      'Please select a coin type',
      name: 'g_key_address_3',
      desc: '',
      args: [],
    );
  }

  /// `Edit address`
  String get g_key_address_4 {
    return Intl.message(
      'Edit address',
      name: 'g_key_address_4',
      desc: '',
      args: [],
    );
  }

  /// `Successfully deleted`
  String get g_key_address_5 {
    return Intl.message(
      'Successfully deleted',
      name: 'g_key_address_5',
      desc: '',
      args: [],
    );
  }

  /// `Choose Coins`
  String get g_key_address_6 {
    return Intl.message(
      'Choose Coins',
      name: 'g_key_address_6',
      desc: '',
      args: [],
    );
  }

  /// `Search coins`
  String get g_key_address_7 {
    return Intl.message(
      'Search coins',
      name: 'g_key_address_7',
      desc: '',
      args: [],
    );
  }

  /// `Please enter seed phrase`
  String get g_key_mnemonic {
    return Intl.message(
      'Please enter seed phrase',
      name: 'g_key_mnemonic',
      desc: '',
      args: [],
    );
  }

  /// `Find the latest version`
  String get g_key_v_k1 {
    return Intl.message(
      'Find the latest version',
      name: 'g_key_v_k1',
      desc: '',
      args: [],
    );
  }

  /// `Update immediately`
  String get g_key_v_k2 {
    return Intl.message(
      'Update immediately',
      name: 'g_key_v_k2',
      desc: '',
      args: [],
    );
  }

  /// `New version found`
  String get g_key_v_k3 {
    return Intl.message(
      'New version found',
      name: 'g_key_v_k3',
      desc: '',
      args: [],
    );
  }

  /// `Already the latest version`
  String get g_key_v_k4 {
    return Intl.message(
      'Already the latest version',
      name: 'g_key_v_k4',
      desc: '',
      args: [],
    );
  }

  /// `Share QR code`
  String get g_key_share_code {
    return Intl.message(
      'Share QR code',
      name: 'g_key_share_code',
      desc: '',
      args: [],
    );
  }

  /// `Share link`
  String get g_key_share_link {
    return Intl.message(
      'Share link',
      name: 'g_key_share_link',
      desc: '',
      args: [],
    );
  }

  /// `Share method`
  String get g_key_share_method {
    return Intl.message(
      'Share method',
      name: 'g_key_share_method',
      desc: '',
      args: [],
    );
  }

  /// `Share`
  String get g_share_v2_key_5 {
    return Intl.message('Share', name: 'g_share_v2_key_5', desc: '', args: []);
  }

  /// `Referral`
  String get g_share_v3_key_2 {
    return Intl.message(
      'Referral',
      name: 'g_share_v3_key_2',
      desc: '',
      args: [],
    );
  }

  /// `Refer friends and get N Tokens!`
  String get g_share_v3_key_3 {
    return Intl.message(
      'Refer friends and get N Tokens!',
      name: 'g_share_v3_key_3',
      desc: '',
      args: [],
    );
  }

  /// `You get up to `
  String get g_share_v3_key_4 {
    return Intl.message(
      'You get up to ',
      name: 'g_share_v3_key_4',
      desc: '',
      args: [],
    );
  }

  /// ` N when your referral starts verification!`
  String get g_share_v3_key_5 {
    return Intl.message(
      ' N when your referral starts verification!',
      name: 'g_share_v3_key_5',
      desc: '',
      args: [],
    );
  }

  /// `Refer via`
  String get g_share_v3_key_6 {
    return Intl.message(
      'Refer via',
      name: 'g_share_v3_key_6',
      desc: '',
      args: [],
    );
  }

  /// `Link`
  String get g_share_v3_key_7 {
    return Intl.message('Link', name: 'g_share_v3_key_7', desc: '', args: []);
  }

  /// `code`
  String get g_share_v3_key_8 {
    return Intl.message('code', name: 'g_share_v3_key_8', desc: '', args: []);
  }

  /// `Agree`
  String get g_chat_key_50 {
    return Intl.message('Agree', name: 'g_chat_key_50', desc: '', args: []);
  }

  /// `The message has been deleted`
  String get g_chat_key_67 {
    return Intl.message(
      'The message has been deleted',
      name: 'g_chat_key_67',
      desc: '',
      args: [],
    );
  }

  /// `Chat`
  String get g_key_squad {
    return Intl.message('Chat', name: 'g_key_squad', desc: '', args: []);
  }

  /// `Reserved`
  String get g_key_xml_0 {
    return Intl.message('Reserved', name: 'g_key_xml_0', desc: '', args: []);
  }

  /// `Base Reserve`
  String get g_key_xml_1 {
    return Intl.message(
      'Base Reserve',
      name: 'g_key_xml_1',
      desc: '',
      args: [],
    );
  }

  /// `Every XRP account must reserve {value} XRP ({value1} drops) as a baseline, which cannot be spent.`
  String g_key_xml_11(Object value, Object value1) {
    return Intl.message(
      'Every XRP account must reserve $value XRP ($value1 drops) as a baseline, which cannot be spent.',
      name: 'g_key_xml_11',
      desc: '',
      args: [value, value1],
    );
  }

  /// `Incremental Reserve`
  String get g_key_xml_2 {
    return Intl.message(
      'Incremental Reserve',
      name: 'g_key_xml_2',
      desc: '',
      args: [],
    );
  }

  /// `For every object the account owns, {value} XRP ({value1} drops) is added to the reserve.`
  String g_key_xml_22(Object value, Object value1) {
    return Intl.message(
      'For every object the account owns, $value XRP ($value1 drops) is added to the reserve.',
      name: 'g_key_xml_22',
      desc: '',
      args: [value, value1],
    );
  }

  /// `Owned Objects Count`
  String get g_key_xml_3 {
    return Intl.message(
      'Owned Objects Count',
      name: 'g_key_xml_3',
      desc: '',
      args: [],
    );
  }

  /// `This account owns {value} objects, which means an additional {value1} XRP is reserved.`
  String g_key_xml_33(Object value, Object value1) {
    return Intl.message(
      'This account owns $value objects, which means an additional $value1 XRP is reserved.',
      name: 'g_key_xml_33',
      desc: '',
      args: [value, value1],
    );
  }

  /// `How to calculate total reserved amount`
  String get g_key_xml_4 {
    return Intl.message(
      'How to calculate total reserved amount',
      name: 'g_key_xml_4',
      desc: '',
      args: [],
    );
  }

  /// `Total Reserve = Base Reserve + (Owned Objects Count × Incremental Reserve)`
  String get g_key_xml_44 {
    return Intl.message(
      'Total Reserve = Base Reserve + (Owned Objects Count × Incremental Reserve)',
      name: 'g_key_xml_44',
      desc: '',
      args: [],
    );
  }

  /// `Slow`
  String get g_key_gas_slow {
    return Intl.message('Slow', name: 'g_key_gas_slow', desc: '', args: []);
  }

  /// `Standard`
  String get g_key_gas_standard {
    return Intl.message(
      'Standard',
      name: 'g_key_gas_standard',
      desc: '',
      args: [],
    );
  }

  /// `Fast`
  String get g_key_gas_fast {
    return Intl.message('Fast', name: 'g_key_gas_fast', desc: '', args: []);
  }

  /// `Gas Settings`
  String get g_key_gas_settings {
    return Intl.message(
      'Gas Settings',
      name: 'g_key_gas_settings',
      desc: '',
      args: [],
    );
  }

  /// `Base Fee`
  String get g_key_gas_base_fee {
    return Intl.message(
      'Base Fee',
      name: 'g_key_gas_base_fee',
      desc: '',
      args: [],
    );
  }

  /// `Priority Fee`
  String get g_key_gas_priority_fee {
    return Intl.message(
      'Priority Fee',
      name: 'g_key_gas_priority_fee',
      desc: '',
      args: [],
    );
  }

  /// `Max Fee`
  String get g_key_gas_max_fee {
    return Intl.message(
      'Max Fee',
      name: 'g_key_gas_max_fee',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get g_key_gas_custom {
    return Intl.message('Custom', name: 'g_key_gas_custom', desc: '', args: []);
  }

  /// `Network is busy`
  String get g_key_gas_network_busy {
    return Intl.message(
      'Network is busy',
      name: 'g_key_gas_network_busy',
      desc: '',
      args: [],
    );
  }

  /// `Network is normal`
  String get g_key_gas_network_normal {
    return Intl.message(
      'Network is normal',
      name: 'g_key_gas_network_normal',
      desc: '',
      args: [],
    );
  }

  /// `Network is idle`
  String get g_key_gas_network_idle {
    return Intl.message(
      'Network is idle',
      name: 'g_key_gas_network_idle',
      desc: '',
      args: [],
    );
  }

  /// `Bridge`
  String get g_key_bridge_title {
    return Intl.message(
      'Bridge',
      name: 'g_key_bridge_title',
      desc: '',
      args: [],
    );
  }

  /// `Get Quote`
  String get g_key_bridge_get_quote {
    return Intl.message(
      'Get Quote',
      name: 'g_key_bridge_get_quote',
      desc: '',
      args: [],
    );
  }

  /// `Route`
  String get g_key_bridge_route {
    return Intl.message(
      'Route',
      name: 'g_key_bridge_route',
      desc: '',
      args: [],
    );
  }

  /// `Bridge History`
  String get g_key_bridge_history {
    return Intl.message(
      'Bridge History',
      name: 'g_key_bridge_history',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get g_key_bridge_refresh {
    return Intl.message(
      'Refresh',
      name: 'g_key_bridge_refresh',
      desc: '',
      args: [],
    );
  }

  /// `Search chain...`
  String get g_key_bridge_search_chain {
    return Intl.message(
      'Search chain...',
      name: 'g_key_bridge_search_chain',
      desc: '',
      args: [],
    );
  }

  /// `Select Token`
  String get g_key_bridge_select_token {
    return Intl.message(
      'Select Token',
      name: 'g_key_bridge_select_token',
      desc: '',
      args: [],
    );
  }

  /// `You will receive (estimated)`
  String get g_key_bridge_estimated_receive {
    return Intl.message(
      'You will receive (estimated)',
      name: 'g_key_bridge_estimated_receive',
      desc: '',
      args: [],
    );
  }

  /// `No routes available`
  String get g_key_bridge_no_routes {
    return Intl.message(
      'No routes available',
      name: 'g_key_bridge_no_routes',
      desc: '',
      args: [],
    );
  }

  /// `Transaction Pending`
  String get g_key_bridge_tx_pending {
    return Intl.message(
      'Transaction Pending',
      name: 'g_key_bridge_tx_pending',
      desc: '',
      args: [],
    );
  }

  /// `Bridge Successful`
  String get g_key_bridge_tx_success {
    return Intl.message(
      'Bridge Successful',
      name: 'g_key_bridge_tx_success',
      desc: '',
      args: [],
    );
  }

  /// `Bridge Failed`
  String get g_key_bridge_tx_failed {
    return Intl.message(
      'Bridge Failed',
      name: 'g_key_bridge_tx_failed',
      desc: '',
      args: [],
    );
  }

  /// `Slippage`
  String get g_key_bridge_slippage {
    return Intl.message(
      'Slippage',
      name: 'g_key_bridge_slippage',
      desc: '',
      args: [],
    );
  }

  /// `Recommended`
  String get g_key_bridge_recommended {
    return Intl.message(
      'Recommended',
      name: 'g_key_bridge_recommended',
      desc: '',
      args: [],
    );
  }

  /// `Fastest`
  String get g_key_bridge_fastest {
    return Intl.message(
      'Fastest',
      name: 'g_key_bridge_fastest',
      desc: '',
      args: [],
    );
  }

  /// `Cheapest`
  String get g_key_bridge_cheapest {
    return Intl.message(
      'Cheapest',
      name: 'g_key_bridge_cheapest',
      desc: '',
      args: [],
    );
  }

  /// `Staking`
  String get g_key_stake_title {
    return Intl.message(
      'Staking',
      name: 'g_key_stake_title',
      desc: '',
      args: [],
    );
  }

  /// `Stake`
  String get g_key_stake_stake {
    return Intl.message('Stake', name: 'g_key_stake_stake', desc: '', args: []);
  }

  /// `Unstake`
  String get g_key_stake_unstake {
    return Intl.message(
      'Unstake',
      name: 'g_key_stake_unstake',
      desc: '',
      args: [],
    );
  }

  /// `APY`
  String get g_key_stake_apy {
    return Intl.message('APY', name: 'g_key_stake_apy', desc: '', args: []);
  }

  /// `Rewards`
  String get g_key_stake_rewards {
    return Intl.message(
      'Rewards',
      name: 'g_key_stake_rewards',
      desc: '',
      args: [],
    );
  }

  /// `Unbonding`
  String get g_key_stake_unbonding {
    return Intl.message(
      'Unbonding',
      name: 'g_key_stake_unbonding',
      desc: '',
      args: [],
    );
  }

  /// `Validator`
  String get g_key_stake_validator {
    return Intl.message(
      'Validator',
      name: 'g_key_stake_validator',
      desc: '',
      args: [],
    );
  }

  /// `Select Validator`
  String get g_key_stake_select_validator {
    return Intl.message(
      'Select Validator',
      name: 'g_key_stake_select_validator',
      desc: '',
      args: [],
    );
  }

  /// `Commission`
  String get g_key_stake_commission {
    return Intl.message(
      'Commission',
      name: 'g_key_stake_commission',
      desc: '',
      args: [],
    );
  }

  /// `Minimum Stake`
  String get g_key_stake_min_stake {
    return Intl.message(
      'Minimum Stake',
      name: 'g_key_stake_min_stake',
      desc: '',
      args: [],
    );
  }

  /// `My Positions`
  String get g_key_stake_positions {
    return Intl.message(
      'My Positions',
      name: 'g_key_stake_positions',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get g_key_stake_active {
    return Intl.message(
      'Active',
      name: 'g_key_stake_active',
      desc: '',
      args: [],
    );
  }

  /// `Protocols`
  String get g_key_stake_protocols {
    return Intl.message(
      'Protocols',
      name: 'g_key_stake_protocols',
      desc: '',
      args: [],
    );
  }

  /// `Liquid`
  String get g_key_stake_liquid_tag {
    return Intl.message(
      'Liquid',
      name: 'g_key_stake_liquid_tag',
      desc: '',
      args: [],
    );
  }

  /// `No lock`
  String get g_key_stake_no_lock {
    return Intl.message(
      'No lock',
      name: 'g_key_stake_no_lock',
      desc: '',
      args: [],
    );
  }

  /// `{value}d unbond`
  String g_key_stake_d_unbond(Object value) {
    return Intl.message(
      '${value}d unbond',
      name: 'g_key_stake_d_unbond',
      desc: '',
      args: [value],
    );
  }

  /// `No staking positions yet`
  String get g_key_stake_no_positions_yet {
    return Intl.message(
      'No staking positions yet',
      name: 'g_key_stake_no_positions_yet',
      desc: '',
      args: [],
    );
  }

  /// `Start Staking`
  String get g_key_stake_start_staking {
    return Intl.message(
      'Start Staking',
      name: 'g_key_stake_start_staking',
      desc: '',
      args: [],
    );
  }

  /// `Total Staking Overview`
  String get g_key_stake_overview {
    return Intl.message(
      'Total Staking Overview',
      name: 'g_key_stake_overview',
      desc: '',
      args: [],
    );
  }

  /// `Active Positions`
  String get g_key_stake_active_positions {
    return Intl.message(
      'Active Positions',
      name: 'g_key_stake_active_positions',
      desc: '',
      args: [],
    );
  }

  /// `Avg APY`
  String get g_key_stake_avg_apy {
    return Intl.message(
      'Avg APY',
      name: 'g_key_stake_avg_apy',
      desc: '',
      args: [],
    );
  }

  /// `Staked`
  String get g_key_stake_staked {
    return Intl.message(
      'Staked',
      name: 'g_key_stake_staked',
      desc: '',
      args: [],
    );
  }

  /// `{value} days remaining`
  String g_key_stake_days_remaining(Object value) {
    return Intl.message(
      '$value days remaining',
      name: 'g_key_stake_days_remaining',
      desc: '',
      args: [value],
    );
  }

  /// `Amount`
  String get g_key_stake_amount {
    return Intl.message(
      'Amount',
      name: 'g_key_stake_amount',
      desc: '',
      args: [],
    );
  }

  /// `Amount to Unstake`
  String get g_key_stake_amount_unstake {
    return Intl.message(
      'Amount to Unstake',
      name: 'g_key_stake_amount_unstake',
      desc: '',
      args: [],
    );
  }

  /// `Est. Daily Reward`
  String get g_key_stake_estimated_daily {
    return Intl.message(
      'Est. Daily Reward',
      name: 'g_key_stake_estimated_daily',
      desc: '',
      args: [],
    );
  }

  /// `Est. Yearly Reward`
  String get g_key_stake_estimated_yearly {
    return Intl.message(
      'Est. Yearly Reward',
      name: 'g_key_stake_estimated_yearly',
      desc: '',
      args: [],
    );
  }

  /// `You will receive`
  String get g_key_stake_you_receive {
    return Intl.message(
      'You will receive',
      name: 'g_key_stake_you_receive',
      desc: '',
      args: [],
    );
  }

  /// `Go to Swap`
  String get g_key_stake_go_to_swap {
    return Intl.message(
      'Go to Swap',
      name: 'g_key_stake_go_to_swap',
      desc: '',
      args: [],
    );
  }

  /// `Liquid Staking`
  String get g_key_stake_liquid_staking_label {
    return Intl.message(
      'Liquid Staking',
      name: 'g_key_stake_liquid_staking_label',
      desc: '',
      args: [],
    );
  }

  /// `Your liquid token can be traded on DEX directly. Use Swap to exchange it back to the native asset.`
  String get g_key_stake_liquid_unstake_desc {
    return Intl.message(
      'Your liquid token can be traded on DEX directly. Use Swap to exchange it back to the native asset.',
      name: 'g_key_stake_liquid_unstake_desc',
      desc: '',
      args: [],
    );
  }

  /// `Unstaking takes {value} days. Your tokens will be locked during this period.`
  String g_key_stake_unbonding_warning(Object value) {
    return Intl.message(
      'Unstaking takes $value days. Your tokens will be locked during this period.',
      name: 'g_key_stake_unbonding_warning',
      desc: '',
      args: [value],
    );
  }

  /// `No active positions to unstake`
  String get g_key_stake_no_active_positions {
    return Intl.message(
      'No active positions to unstake',
      name: 'g_key_stake_no_active_positions',
      desc: '',
      args: [],
    );
  }

  /// `Select a position to unstake`
  String get g_key_stake_select_position {
    return Intl.message(
      'Select a position to unstake',
      name: 'g_key_stake_select_position',
      desc: '',
      args: [],
    );
  }

  /// `Transaction prepared successfully`
  String get g_key_stake_tx_prepared {
    return Intl.message(
      'Transaction prepared successfully',
      name: 'g_key_stake_tx_prepared',
      desc: '',
      args: [],
    );
  }

  /// `Staking transaction submitted`
  String get g_key_stake_submitted {
    return Intl.message(
      'Staking transaction submitted',
      name: 'g_key_stake_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Transaction built, but in-wallet broadcasting for this chain is not supported yet.`
  String get g_key_stake_broadcast_unsupported {
    return Intl.message(
      'Transaction built, but in-wallet broadcasting for this chain is not supported yet.',
      name: 'g_key_stake_broadcast_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Wallet address not available`
  String get g_key_stake_no_wallet {
    return Intl.message(
      'Wallet address not available',
      name: 'g_key_stake_no_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Search validators...`
  String get g_key_stake_search_validator {
    return Intl.message(
      'Search validators...',
      name: 'g_key_stake_search_validator',
      desc: '',
      args: [],
    );
  }

  /// `Sort by`
  String get g_key_stake_sort_by {
    return Intl.message(
      'Sort by',
      name: 'g_key_stake_sort_by',
      desc: '',
      args: [],
    );
  }

  /// `No validators found`
  String get g_key_stake_no_validators {
    return Intl.message(
      'No validators found',
      name: 'g_key_stake_no_validators',
      desc: '',
      args: [],
    );
  }

  /// `Select a validator`
  String get g_key_stake_select_a_validator {
    return Intl.message(
      'Select a validator',
      name: 'g_key_stake_select_a_validator',
      desc: '',
      args: [],
    );
  }

  /// `Updating...`
  String get g_key_stake_updating {
    return Intl.message(
      'Updating...',
      name: 'g_key_stake_updating',
      desc: '',
      args: [],
    );
  }

  /// `BTC Self-Custody Staking`
  String get g_key_btc_stake_title {
    return Intl.message(
      'BTC Self-Custody Staking',
      name: 'g_key_btc_stake_title',
      desc: '',
      args: [],
    );
  }

  /// `How It Works`
  String get g_key_btc_stake_how_it_works {
    return Intl.message(
      'How It Works',
      name: 'g_key_btc_stake_how_it_works',
      desc: '',
      args: [],
    );
  }

  /// `Lock Your BTC`
  String get g_key_btc_stake_step1_title {
    return Intl.message(
      'Lock Your BTC',
      name: 'g_key_btc_stake_step1_title',
      desc: '',
      args: [],
    );
  }

  /// `Your BTC is locked in a 2-of-2 multisig address with a time-lock (CLTV), secured by your key and the N42 canister key.`
  String get g_key_btc_stake_step1_desc {
    return Intl.message(
      'Your BTC is locked in a 2-of-2 multisig address with a time-lock (CLTV), secured by your key and the N42 canister key.',
      name: 'g_key_btc_stake_step1_desc',
      desc: '',
      args: [],
    );
  }

  /// `Mint vBTC`
  String get g_key_btc_stake_step2_title {
    return Intl.message(
      'Mint vBTC',
      name: 'g_key_btc_stake_step2_title',
      desc: '',
      args: [],
    );
  }

  /// `After on-chain confirmation, vBTC is minted to your wallet at a 1:1 ratio.`
  String get g_key_btc_stake_step2_desc {
    return Intl.message(
      'After on-chain confirmation, vBTC is minted to your wallet at a 1:1 ratio.',
      name: 'g_key_btc_stake_step2_desc',
      desc: '',
      args: [],
    );
  }

  /// `Earn Rewards`
  String get g_key_btc_stake_step3_title {
    return Intl.message(
      'Earn Rewards',
      name: 'g_key_btc_stake_step3_title',
      desc: '',
      args: [],
    );
  }

  /// `Hold vBTC to earn staking rewards. vBTC is also usable in DeFi protocols.`
  String get g_key_btc_stake_step3_desc {
    return Intl.message(
      'Hold vBTC to earn staking rewards. vBTC is also usable in DeFi protocols.',
      name: 'g_key_btc_stake_step3_desc',
      desc: '',
      args: [],
    );
  }

  /// `Redeem After Unlock`
  String get g_key_btc_stake_step4_title {
    return Intl.message(
      'Redeem After Unlock',
      name: 'g_key_btc_stake_step4_title',
      desc: '',
      args: [],
    );
  }

  /// `When the lock period expires, burn your vBTC to receive your original BTC back.`
  String get g_key_btc_stake_step4_desc {
    return Intl.message(
      'When the lock period expires, burn your vBTC to receive your original BTC back.',
      name: 'g_key_btc_stake_step4_desc',
      desc: '',
      args: [],
    );
  }

  /// `Risk Warning`
  String get g_key_btc_stake_risk_warning {
    return Intl.message(
      'Risk Warning',
      name: 'g_key_btc_stake_risk_warning',
      desc: '',
      args: [],
    );
  }

  /// `Your BTC will be locked for the full staking period. Early withdrawal is not possible.`
  String get g_key_btc_stake_risk1 {
    return Intl.message(
      'Your BTC will be locked for the full staking period. Early withdrawal is not possible.',
      name: 'g_key_btc_stake_risk1',
      desc: '',
      args: [],
    );
  }

  /// `The lock is enforced by Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) and cannot be bypassed.`
  String get g_key_btc_stake_risk2 {
    return Intl.message(
      'The lock is enforced by Bitcoin OP_CHECKLOCKTIMEVERIFY (CLTV) and cannot be bypassed.',
      name: 'g_key_btc_stake_risk2',
      desc: '',
      args: [],
    );
  }

  /// `Smart contract risk: although audited, no protocol is entirely risk-free.`
  String get g_key_btc_stake_risk3 {
    return Intl.message(
      'Smart contract risk: although audited, no protocol is entirely risk-free.',
      name: 'g_key_btc_stake_risk3',
      desc: '',
      args: [],
    );
  }

  /// `Minimum staking: 0.001 BTC. Minimum lock period: 0.125 days (~3 hours).`
  String get g_key_btc_stake_risk4 {
    return Intl.message(
      'Minimum staking: 0.001 BTC. Minimum lock period: 0.125 days (~3 hours).',
      name: 'g_key_btc_stake_risk4',
      desc: '',
      args: [],
    );
  }

  /// `I understand the risks and wish to proceed`
  String get g_key_btc_stake_acknowledge {
    return Intl.message(
      'I understand the risks and wish to proceed',
      name: 'g_key_btc_stake_acknowledge',
      desc: '',
      args: [],
    );
  }

  /// `Continue to Stake`
  String get g_key_btc_stake_continue {
    return Intl.message(
      'Continue to Stake',
      name: 'g_key_btc_stake_continue',
      desc: '',
      args: [],
    );
  }

  /// `BTC will be locked until the timelock expires. Complete the staking process in the interface below.`
  String get g_key_btc_stake_reminder {
    return Intl.message(
      'BTC will be locked until the timelock expires. Complete the staking process in the interface below.',
      name: 'g_key_btc_stake_reminder',
      desc: '',
      args: [],
    );
  }

  /// `Redeem vBTC`
  String get g_key_btc_redeem_title {
    return Intl.message(
      'Redeem vBTC',
      name: 'g_key_btc_redeem_title',
      desc: '',
      args: [],
    );
  }

  /// `Locked until`
  String get g_key_btc_redeem_locked_until {
    return Intl.message(
      'Locked until',
      name: 'g_key_btc_redeem_locked_until',
      desc: '',
      args: [],
    );
  }

  /// `Unlocked — ready to redeem`
  String get g_key_btc_redeem_unlocked {
    return Intl.message(
      'Unlocked — ready to redeem',
      name: 'g_key_btc_redeem_unlocked',
      desc: '',
      args: [],
    );
  }

  /// `BTC still locked`
  String get g_key_btc_redeem_still_locked {
    return Intl.message(
      'BTC still locked',
      name: 'g_key_btc_redeem_still_locked',
      desc: '',
      args: [],
    );
  }

  /// `Verify the lock period has expired before submitting your redemption.`
  String get g_key_btc_redeem_reminder {
    return Intl.message(
      'Verify the lock period has expired before submitting your redemption.',
      name: 'g_key_btc_redeem_reminder',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get g_key_passwords_not_match {
    return Intl.message(
      'Passwords do not match',
      name: 'g_key_passwords_not_match',
      desc: '',
      args: [],
    );
  }

  /// `Add Account`
  String get g_key_hw_add_account {
    return Intl.message(
      'Add Account',
      name: 'g_key_hw_add_account',
      desc: '',
      args: [],
    );
  }

  /// `Batch Transfer`
  String get g_key_batch_title {
    return Intl.message(
      'Batch Transfer',
      name: 'g_key_batch_title',
      desc: '',
      args: [],
    );
  }

  /// `Add Recipient`
  String get g_key_batch_add_recipient {
    return Intl.message(
      'Add Recipient',
      name: 'g_key_batch_add_recipient',
      desc: '',
      args: [],
    );
  }

  /// `Recipients`
  String get g_key_batch_recipients {
    return Intl.message(
      'Recipients',
      name: 'g_key_batch_recipients',
      desc: '',
      args: [],
    );
  }

  /// `Total Amount`
  String get g_key_batch_total_amount {
    return Intl.message(
      'Total Amount',
      name: 'g_key_batch_total_amount',
      desc: '',
      args: [],
    );
  }

  /// `Import CSV`
  String get g_key_batch_import_csv {
    return Intl.message(
      'Import CSV',
      name: 'g_key_batch_import_csv',
      desc: '',
      args: [],
    );
  }

  /// `Export CSV`
  String get g_key_batch_export_csv {
    return Intl.message(
      'Export CSV',
      name: 'g_key_batch_export_csv',
      desc: '',
      args: [],
    );
  }

  /// `Clear All`
  String get g_key_batch_clear_all {
    return Intl.message(
      'Clear All',
      name: 'g_key_batch_clear_all',
      desc: '',
      args: [],
    );
  }

  /// `Invalid address at row {value}`
  String g_key_batch_invalid_address(Object value) {
    return Intl.message(
      'Invalid address at row $value',
      name: 'g_key_batch_invalid_address',
      desc: '',
      args: [value],
    );
  }

  /// `Invalid amount at row {value}`
  String g_key_batch_invalid_amount(Object value) {
    return Intl.message(
      'Invalid amount at row $value',
      name: 'g_key_batch_invalid_amount',
      desc: '',
      args: [value],
    );
  }

  /// `Duplicate address at row {value}`
  String g_key_batch_duplicate_address(Object value) {
    return Intl.message(
      'Duplicate address at row $value',
      name: 'g_key_batch_duplicate_address',
      desc: '',
      args: [value],
    );
  }

  /// `CSV Format: address,amount,label`
  String get g_key_batch_csv_format {
    return Intl.message(
      'CSV Format: address,amount,label',
      name: 'g_key_batch_csv_format',
      desc: '',
      args: [],
    );
  }

  /// `Maximum {value} recipients`
  String g_key_batch_max_recipients(Object value) {
    return Intl.message(
      'Maximum $value recipients',
      name: 'g_key_batch_max_recipients',
      desc: '',
      args: [value],
    );
  }

  /// `Available`
  String get g_key_mining_available {
    return Intl.message(
      'Available',
      name: 'g_key_mining_available',
      desc: '',
      args: [],
    );
  }

  /// `Requires staking`
  String get g_key_mining_requires_staking {
    return Intl.message(
      'Requires staking',
      name: 'g_key_mining_requires_staking',
      desc: '',
      args: [],
    );
  }

  /// `Earn`
  String get g_key_earn_title {
    return Intl.message('Earn', name: 'g_key_earn_title', desc: '', args: []);
  }

  /// `Total Earnings`
  String get g_key_earn_total_earnings {
    return Intl.message(
      'Total Earnings',
      name: 'g_key_earn_total_earnings',
      desc: '',
      args: [],
    );
  }

  /// `Earn More`
  String get g_key_earn_more {
    return Intl.message(
      'Earn More',
      name: 'g_key_earn_more',
      desc: '',
      args: [],
    );
  }

  /// `Quick Tools`
  String get g_key_earn_quick_tools {
    return Intl.message(
      'Quick Tools',
      name: 'g_key_earn_quick_tools',
      desc: '',
      args: [],
    );
  }

  /// `Active Products`
  String get g_key_earn_active_products {
    return Intl.message(
      'Active Products',
      name: 'g_key_earn_active_products',
      desc: '',
      args: [],
    );
  }

  /// `Recommended`
  String get g_key_earn_recommended {
    return Intl.message(
      'Recommended',
      name: 'g_key_earn_recommended',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get g_key_earn_view_all {
    return Intl.message(
      'View All',
      name: 'g_key_earn_view_all',
      desc: '',
      args: [],
    );
  }

  /// `Earn up to {value}% APY`
  String g_key_earn_up_to_apy(Object value) {
    return Intl.message(
      'Earn up to $value% APY',
      name: 'g_key_earn_up_to_apy',
      desc: '',
      args: [value],
    );
  }

  /// `Cross-chain transfer`
  String get g_key_earn_cross_chain {
    return Intl.message(
      'Cross-chain transfer',
      name: 'g_key_earn_cross_chain',
      desc: '',
      args: [],
    );
  }

  /// `Stake ETH with Lido`
  String get g_key_earn_stake_eth_lido {
    return Intl.message(
      'Stake ETH with Lido',
      name: 'g_key_earn_stake_eth_lido',
      desc: '',
      args: [],
    );
  }

  /// `Native Solana staking`
  String get g_key_earn_native_sol {
    return Intl.message(
      'Native Solana staking',
      name: 'g_key_earn_native_sol',
      desc: '',
      args: [],
    );
  }

  /// `Ledger`
  String get g_key_earn_ledger {
    return Intl.message(
      'Ledger',
      name: 'g_key_earn_ledger',
      desc: 'Ledger brand. This Earn shortcut opens hardware-wallet management; do not translate as an accounting ledger.',
      args: [],
    );
  }

  /// `Gas`
  String get g_key_earn_gas {
    return Intl.message('Gas', name: 'g_key_earn_gas', desc: '', args: []);
  }

  /// `Batch`
  String get g_key_earn_batch {
    return Intl.message('Batch', name: 'g_key_earn_batch', desc: '', args: []);
  }

  /// `Burn`
  String get g_key_earn_burn {
    return Intl.message('Burn', name: 'g_key_earn_burn', desc: '', args: []);
  }

  /// `Perps`
  String get g_key_earn_perps {
    return Intl.message('Perps', name: 'g_key_earn_perps', desc: '', args: []);
  }

  /// `Read-only market data. Order placement is not supported in this version.`
  String get g_key_perps_read_only {
    return Intl.message(
      'Read-only market data. Order placement is not supported in this version.',
      name: 'g_key_perps_read_only',
      desc: '',
      args: [],
    );
  }

  /// `Mining`
  String get g_key_earn_mining {
    return Intl.message(
      'Mining',
      name: 'g_key_earn_mining',
      desc: '',
      args: [],
    );
  }

  /// `Swap`
  String get g_key_earn_swap {
    return Intl.message('Swap', name: 'g_key_earn_swap', desc: '', args: []);
  }

  /// `Earn rewards by participating in node mining`
  String get g_key_earn_node_mining_desc {
    return Intl.message(
      'Earn rewards by participating in node mining',
      name: 'g_key_earn_node_mining_desc',
      desc: '',
      args: [],
    );
  }

  /// `No active positions`
  String get g_key_earn_no_positions {
    return Intl.message(
      'No active positions',
      name: 'g_key_earn_no_positions',
      desc: '',
      args: [],
    );
  }

  /// `Start Staking`
  String get g_key_earn_go_staking {
    return Intl.message(
      'Start Staking',
      name: 'g_key_earn_go_staking',
      desc: '',
      args: [],
    );
  }

  /// `Buy N`
  String get g_key_earn_buy_n {
    return Intl.message('Buy N', name: 'g_key_earn_buy_n', desc: '', args: []);
  }

  /// `Buy N with N42 protocol`
  String get g_key_earn_buy_n_desc {
    return Intl.message(
      'Buy N with N42 protocol',
      name: 'g_key_earn_buy_n_desc',
      desc: '',
      args: [],
    );
  }

  /// `DEX Swap`
  String get g_key_earn_dex_swap {
    return Intl.message(
      'DEX Swap',
      name: 'g_key_earn_dex_swap',
      desc: '',
      args: [],
    );
  }

  /// `Select Swap Type`
  String get g_key_earn_select_swap {
    return Intl.message(
      'Select Swap Type',
      name: 'g_key_earn_select_swap',
      desc: '',
      args: [],
    );
  }

  /// `Loading APY...`
  String get g_key_earn_loading_apy {
    return Intl.message(
      'Loading APY...',
      name: 'g_key_earn_loading_apy',
      desc: '',
      args: [],
    );
  }

  /// `To burn an NFT, please go to the NFT details page and tap the "Burn" button.`
  String get g_key_burn_nft_tip {
    return Intl.message(
      'To burn an NFT, please go to the NFT details page and tap the "Burn" button.',
      name: 'g_key_burn_nft_tip',
      desc: '',
      args: [],
    );
  }

  /// `Steps:`
  String get g_key_burn_nft_steps {
    return Intl.message(
      'Steps:',
      name: 'g_key_burn_nft_steps',
      desc: '',
      args: [],
    );
  }

  /// `1. Select a token with NFT support`
  String get g_key_burn_nft_step1 {
    return Intl.message(
      '1. Select a token with NFT support',
      name: 'g_key_burn_nft_step1',
      desc: '',
      args: [],
    );
  }

  /// `2. Go to NFT tab`
  String get g_key_burn_nft_step2 {
    return Intl.message(
      '2. Go to NFT tab',
      name: 'g_key_burn_nft_step2',
      desc: '',
      args: [],
    );
  }

  /// `3. Select the NFT you want to burn`
  String get g_key_burn_nft_step3 {
    return Intl.message(
      '3. Select the NFT you want to burn',
      name: 'g_key_burn_nft_step3',
      desc: '',
      args: [],
    );
  }

  /// `4. Tap "Burn" button`
  String get g_key_burn_nft_step4 {
    return Intl.message(
      '4. Tap "Burn" button',
      name: 'g_key_burn_nft_step4',
      desc: '',
      args: [],
    );
  }

  /// `Got it`
  String get g_key_burn_got_it {
    return Intl.message(
      'Got it',
      name: 'g_key_burn_got_it',
      desc: '',
      args: [],
    );
  }

  /// `Real-time Gas Prices`
  String get g_key_gas_realtime_prices {
    return Intl.message(
      'Real-time Gas Prices',
      name: 'g_key_gas_realtime_prices',
      desc: '',
      args: [],
    );
  }

  /// `Auto-refresh every {value} seconds`
  String g_key_gas_auto_refresh(Object value) {
    return Intl.message(
      'Auto-refresh every $value seconds',
      name: 'g_key_gas_auto_refresh',
      desc: '',
      args: [value],
    );
  }

  /// `Gas prices fluctuate based on network demand. Lower gas = slower confirmation, higher gas = faster confirmation.`
  String get g_key_gas_footer {
    return Intl.message(
      'Gas prices fluctuate based on network demand. Lower gas = slower confirmation, higher gas = faster confirmation.',
      name: 'g_key_gas_footer',
      desc: '',
      args: [],
    );
  }

  /// `Gas Tracker`
  String get g_key_gas_tracker {
    return Intl.message(
      'Gas Tracker',
      name: 'g_key_gas_tracker',
      desc: '',
      args: [],
    );
  }

  /// `Price Trend`
  String get g_key_gas_price_trend {
    return Intl.message(
      'Price Trend',
      name: 'g_key_gas_price_trend',
      desc: '',
      args: [],
    );
  }

  /// `Gas Alert`
  String get g_key_gas_alert {
    return Intl.message(
      'Gas Alert',
      name: 'g_key_gas_alert',
      desc: '',
      args: [],
    );
  }

  /// `Threshold (Gwei)`
  String get g_key_gas_alert_threshold {
    return Intl.message(
      'Threshold (Gwei)',
      name: 'g_key_gas_alert_threshold',
      desc: '',
      args: [],
    );
  }

  /// `Alert when below`
  String get g_key_gas_alert_below {
    return Intl.message(
      'Alert when below',
      name: 'g_key_gas_alert_below',
      desc: '',
      args: [],
    );
  }

  /// `Alert when above`
  String get g_key_gas_alert_above {
    return Intl.message(
      'Alert when above',
      name: 'g_key_gas_alert_above',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get g_key_gas_alert_save {
    return Intl.message(
      'Save',
      name: 'g_key_gas_alert_save',
      desc: '',
      args: [],
    );
  }

  /// `Select Token`
  String get g_key_batch_select_token {
    return Intl.message(
      'Select Token',
      name: 'g_key_batch_select_token',
      desc: '',
      args: [],
    );
  }

  /// `No supported tokens`
  String get g_key_batch_no_supported {
    return Intl.message(
      'No supported tokens',
      name: 'g_key_batch_no_supported',
      desc: '',
      args: [],
    );
  }

  /// `Batch transfer supports EVM chains only`
  String get g_key_batch_evm_only {
    return Intl.message(
      'Batch transfer supports EVM chains only',
      name: 'g_key_batch_evm_only',
      desc: '',
      args: [],
    );
  }

  /// `Send tokens to multiple addresses in one transaction`
  String get g_key_batch_send_multiple {
    return Intl.message(
      'Send tokens to multiple addresses in one transaction',
      name: 'g_key_batch_send_multiple',
      desc: '',
      args: [],
    );
  }

  /// `Estimating Gas...`
  String get g_key_batch_estimating_gas {
    return Intl.message(
      'Estimating Gas...',
      name: 'g_key_batch_estimating_gas',
      desc: '',
      args: [],
    );
  }

  /// `Signing...`
  String get g_key_batch_signing {
    return Intl.message(
      'Signing...',
      name: 'g_key_batch_signing',
      desc: '',
      args: [],
    );
  }

  /// `Broadcasting...`
  String get g_key_batch_broadcasting {
    return Intl.message(
      'Broadcasting...',
      name: 'g_key_batch_broadcasting',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get g_key_batch_done {
    return Intl.message('Done', name: 'g_key_batch_done', desc: '', args: []);
  }

  /// `Continue`
  String get g_key_batch_continue {
    return Intl.message(
      'Continue',
      name: 'g_key_batch_continue',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Batch Transfer`
  String get g_key_batch_confirm_title {
    return Intl.message(
      'Confirm Batch Transfer',
      name: 'g_key_batch_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `Batch Transfer Help`
  String get g_key_batch_help_title {
    return Intl.message(
      'Batch Transfer Help',
      name: 'g_key_batch_help_title',
      desc: '',
      args: [],
    );
  }

  /// `Swipe left to remove a recipient`
  String get g_key_batch_swipe_remove {
    return Intl.message(
      'Swipe left to remove a recipient',
      name: 'g_key_batch_swipe_remove',
      desc: '',
      args: [],
    );
  }

  /// `Memo is optional`
  String get g_key_batch_memo_optional {
    return Intl.message(
      'Memo is optional',
      name: 'g_key_batch_memo_optional',
      desc: '',
      args: [],
    );
  }

  /// `Use Multicall3 for lower gas fees`
  String get g_key_batch_multicall_tip {
    return Intl.message(
      'Use Multicall3 for lower gas fees',
      name: 'g_key_batch_multicall_tip',
      desc: '',
      args: [],
    );
  }

  /// `Confirm ENS Resolution`
  String get g_key_ens_confirm_title {
    return Intl.message(
      'Confirm ENS Resolution',
      name: 'g_key_ens_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `ENS Name Detected`
  String get g_key_ens_detected {
    return Intl.message(
      'ENS Name Detected',
      name: 'g_key_ens_detected',
      desc: '',
      args: [],
    );
  }

  /// `ENS Name`
  String get g_key_ens_name {
    return Intl.message('ENS Name', name: 'g_key_ens_name', desc: '', args: []);
  }

  /// `Resolved Address`
  String get g_key_ens_resolved_address {
    return Intl.message(
      'Resolved Address',
      name: 'g_key_ens_resolved_address',
      desc: '',
      args: [],
    );
  }

  /// `Please verify the resolved address before proceeding. ENS names can be transferred or changed by their owner.`
  String get g_key_ens_warning {
    return Intl.message(
      'Please verify the resolved address before proceeding. ENS names can be transferred or changed by their owner.',
      name: 'g_key_ens_warning',
      desc: '',
      args: [],
    );
  }

  /// `Confirm & Send`
  String get g_key_ens_confirm_send {
    return Intl.message(
      'Confirm & Send',
      name: 'g_key_ens_confirm_send',
      desc: '',
      args: [],
    );
  }

  /// `Resolving ENS...`
  String get g_key_ens_resolving {
    return Intl.message(
      'Resolving ENS...',
      name: 'g_key_ens_resolving',
      desc: '',
      args: [],
    );
  }

  /// `Invalid ENS name`
  String get g_key_ens_invalid_name {
    return Intl.message(
      'Invalid ENS name',
      name: 'g_key_ens_invalid_name',
      desc: '',
      args: [],
    );
  }

  /// `ENS Manager`
  String get g_key_ens_title {
    return Intl.message(
      'ENS Manager',
      name: 'g_key_ens_title',
      desc: '',
      args: [],
    );
  }

  /// `Ethereum Name Service`
  String get g_key_ens_service {
    return Intl.message(
      'Ethereum Name Service',
      name: 'g_key_ens_service',
      desc: '',
      args: [],
    );
  }

  /// `Register and manage your .eth domain names`
  String get g_key_ens_description {
    return Intl.message(
      'Register and manage your .eth domain names',
      name: 'g_key_ens_description',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get g_key_ens_search {
    return Intl.message('Search', name: 'g_key_ens_search', desc: '', args: []);
  }

  /// `Search ENS`
  String get g_key_ens_search_title {
    return Intl.message(
      'Search ENS',
      name: 'g_key_ens_search_title',
      desc: '',
      args: [],
    );
  }

  /// `Search for a .eth name`
  String get g_key_ens_search_hint {
    return Intl.message(
      'Search for a .eth name',
      name: 'g_key_ens_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `Find available .eth names`
  String get g_key_ens_search_desc {
    return Intl.message(
      'Find available .eth names',
      name: 'g_key_ens_search_desc',
      desc: '',
      args: [],
    );
  }

  /// `Search & Register`
  String get g_key_ens_search_register {
    return Intl.message(
      'Search & Register',
      name: 'g_key_ens_search_register',
      desc: '',
      args: [],
    );
  }

  /// `Extend your domain registration`
  String get g_key_ens_renew_desc {
    return Intl.message(
      'Extend your domain registration',
      name: 'g_key_ens_renew_desc',
      desc: '',
      args: [],
    );
  }

  /// `No domains yet`
  String get g_key_ens_no_domains {
    return Intl.message(
      'No domains yet',
      name: 'g_key_ens_no_domains',
      desc: '',
      args: [],
    );
  }

  /// `My Domains`
  String get g_key_ens_my_domains {
    return Intl.message(
      'My Domains',
      name: 'g_key_ens_my_domains',
      desc: '',
      args: [],
    );
  }

  /// `Get started with ENS`
  String get g_key_ens_get_started {
    return Intl.message(
      'Get started with ENS',
      name: 'g_key_ens_get_started',
      desc: '',
      args: [],
    );
  }

  /// `Primary`
  String get g_key_ens_primary {
    return Intl.message(
      'Primary',
      name: 'g_key_ens_primary',
      desc: '',
      args: [],
    );
  }

  /// `Primary name set successfully`
  String get g_key_ens_primary_set {
    return Intl.message(
      'Primary name set successfully',
      name: 'g_key_ens_primary_set',
      desc: '',
      args: [],
    );
  }

  /// `Transfer is irreversible. Make sure the new owner address is correct.`
  String get g_key_ens_transfer_warning {
    return Intl.message(
      'Transfer is irreversible. Make sure the new owner address is correct.',
      name: 'g_key_ens_transfer_warning',
      desc: '',
      args: [],
    );
  }

  /// `New Owner Address`
  String get g_key_ens_new_owner {
    return Intl.message(
      'New Owner Address',
      name: 'g_key_ens_new_owner',
      desc: '',
      args: [],
    );
  }

  /// `Transfer successful`
  String get g_key_ens_transfer_success {
    return Intl.message(
      'Transfer successful',
      name: 'g_key_ens_transfer_success',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get g_key_ens_available {
    return Intl.message(
      'Available',
      name: 'g_key_ens_available',
      desc: '',
      args: [],
    );
  }

  /// `Unavailable`
  String get g_key_ens_unavailable {
    return Intl.message(
      'Unavailable',
      name: 'g_key_ens_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Checking availability...`
  String get g_key_ens_checking {
    return Intl.message(
      'Checking availability...',
      name: 'g_key_ens_checking',
      desc: '',
      args: [],
    );
  }

  /// `Register Now`
  String get g_key_ens_register_now {
    return Intl.message(
      'Register Now',
      name: 'g_key_ens_register_now',
      desc: '',
      args: [],
    );
  }

  /// `Expires`
  String get g_key_ens_expires {
    return Intl.message(
      'Expires',
      name: 'g_key_ens_expires',
      desc: '',
      args: [],
    );
  }

  /// `Expired`
  String get g_key_ens_expired {
    return Intl.message(
      'Expired',
      name: 'g_key_ens_expired',
      desc: '',
      args: [],
    );
  }

  /// `Register ENS`
  String get g_key_ens_purchase_title {
    return Intl.message(
      'Register ENS',
      name: 'g_key_ens_purchase_title',
      desc: '',
      args: [],
    );
  }

  /// `year`
  String get g_key_ens_year {
    return Intl.message('year', name: 'g_key_ens_year', desc: '', args: []);
  }

  /// `years`
  String get g_key_ens_years {
    return Intl.message('years', name: 'g_key_ens_years', desc: '', args: []);
  }

  /// `Set as Primary`
  String get g_key_ens_set_primary {
    return Intl.message(
      'Set as Primary',
      name: 'g_key_ens_set_primary',
      desc: '',
      args: [],
    );
  }

  /// `Transfer`
  String get g_key_ens_transfer {
    return Intl.message(
      'Transfer',
      name: 'g_key_ens_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Renew`
  String get g_key_ens_renew {
    return Intl.message('Renew', name: 'g_key_ens_renew', desc: '', args: []);
  }

  /// `Current Expiry`
  String get g_key_ens_current_expiry {
    return Intl.message(
      'Current Expiry',
      name: 'g_key_ens_current_expiry',
      desc: '',
      args: [],
    );
  }

  /// `New Expiry`
  String get g_key_ens_new_expiry {
    return Intl.message(
      'New Expiry',
      name: 'g_key_ens_new_expiry',
      desc: '',
      args: [],
    );
  }

  /// `days left`
  String get g_key_ens_days_left {
    return Intl.message(
      'days left',
      name: 'g_key_ens_days_left',
      desc: '',
      args: [],
    );
  }

  /// `Text Records`
  String get g_key_ens_text_records {
    return Intl.message(
      'Text Records',
      name: 'g_key_ens_text_records',
      desc: '',
      args: [],
    );
  }

  /// `Advanced`
  String get g_key_ens_advanced {
    return Intl.message(
      'Advanced',
      name: 'g_key_ens_advanced',
      desc: '',
      args: [],
    );
  }

  /// `Transfer ownership to another address`
  String get g_key_ens_transfer_desc {
    return Intl.message(
      'Transfer ownership to another address',
      name: 'g_key_ens_transfer_desc',
      desc: '',
      args: [],
    );
  }

  /// `Commit failed`
  String get g_key_ens_commit_failed {
    return Intl.message(
      'Commit failed',
      name: 'g_key_ens_commit_failed',
      desc: '',
      args: [],
    );
  }

  /// `Registration commitment expired. Please start the registration process again.`
  String get g_key_ens_commitment_expired_msg {
    return Intl.message(
      'Registration commitment expired. Please start the registration process again.',
      name: 'g_key_ens_commitment_expired_msg',
      desc: '',
      args: [],
    );
  }

  /// `Notify 30, 7 and 1 day before expiry`
  String get g_key_ens_reminder_hint {
    return Intl.message(
      'Notify 30, 7 and 1 day before expiry',
      name: 'g_key_ens_reminder_hint',
      desc: '',
      args: [],
    );
  }

  /// `Enable expiry reminder`
  String get g_key_ens_reminder_enable {
    return Intl.message(
      'Enable expiry reminder',
      name: 'g_key_ens_reminder_enable',
      desc: '',
      args: [],
    );
  }

  /// `Subdomains`
  String get g_key_ens_subdomains {
    return Intl.message(
      'Subdomains',
      name: 'g_key_ens_subdomains',
      desc: '',
      args: [],
    );
  }

  /// `Create Subdomain`
  String get g_key_ens_subdomain_create {
    return Intl.message(
      'Create Subdomain',
      name: 'g_key_ens_subdomain_create',
      desc: '',
      args: [],
    );
  }

  /// `Subdomain label`
  String get g_key_ens_subdomain_label {
    return Intl.message(
      'Subdomain label',
      name: 'g_key_ens_subdomain_label',
      desc: '',
      args: [],
    );
  }

  /// `e.g. blog, mail, app`
  String get g_key_ens_subdomain_label_hint {
    return Intl.message(
      'e.g. blog, mail, app',
      name: 'g_key_ens_subdomain_label_hint',
      desc: '',
      args: [],
    );
  }

  /// `Owner address`
  String get g_key_ens_subdomain_owner {
    return Intl.message(
      'Owner address',
      name: 'g_key_ens_subdomain_owner',
      desc: '',
      args: [],
    );
  }

  /// `Leave empty to use current wallet`
  String get g_key_ens_subdomain_owner_hint {
    return Intl.message(
      'Leave empty to use current wallet',
      name: 'g_key_ens_subdomain_owner_hint',
      desc: '',
      args: [],
    );
  }

  /// `Subdomain created`
  String get g_key_ens_subdomain_created {
    return Intl.message(
      'Subdomain created',
      name: 'g_key_ens_subdomain_created',
      desc: '',
      args: [],
    );
  }

  /// `Subdomain deleted`
  String get g_key_ens_subdomain_deleted {
    return Intl.message(
      'Subdomain deleted',
      name: 'g_key_ens_subdomain_deleted',
      desc: '',
      args: [],
    );
  }

  /// `No subdomains yet`
  String get g_key_ens_subdomain_empty {
    return Intl.message(
      'No subdomains yet',
      name: 'g_key_ens_subdomain_empty',
      desc: '',
      args: [],
    );
  }

  /// `Delete Subdomain`
  String get g_key_ens_subdomain_delete {
    return Intl.message(
      'Delete Subdomain',
      name: 'g_key_ens_subdomain_delete',
      desc: '',
      args: [],
    );
  }

  /// `This subdomain will be permanently deleted.`
  String get g_key_ens_subdomain_delete_confirm {
    return Intl.message(
      'This subdomain will be permanently deleted.',
      name: 'g_key_ens_subdomain_delete_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Use letters, numbers and hyphens only`
  String get g_key_ens_subdomain_invalid_label {
    return Intl.message(
      'Use letters, numbers and hyphens only',
      name: 'g_key_ens_subdomain_invalid_label',
      desc: '',
      args: [],
    );
  }

  /// `Resolved address updated`
  String get g_key_ens_address_updated {
    return Intl.message(
      'Resolved address updated',
      name: 'g_key_ens_address_updated',
      desc: '',
      args: [],
    );
  }

  /// `Invalid address (must be 0x + 40 hex chars)`
  String get g_key_ens_invalid_address {
    return Intl.message(
      'Invalid address (must be 0x + 40 hex chars)',
      name: 'g_key_ens_invalid_address',
      desc: '',
      args: [],
    );
  }

  /// `Registration failed`
  String get g_key_ens_register_failed {
    return Intl.message(
      'Registration failed',
      name: 'g_key_ens_register_failed',
      desc: '',
      args: [],
    );
  }

  /// `Registration Info`
  String get g_key_ens_registration_info {
    return Intl.message(
      'Registration Info',
      name: 'g_key_ens_registration_info',
      desc: '',
      args: [],
    );
  }

  /// `ENS registration is a two-step process`
  String get g_key_ens_two_step_process {
    return Intl.message(
      'ENS registration is a two-step process',
      name: 'g_key_ens_two_step_process',
      desc: '',
      args: [],
    );
  }

  /// `A waiting period prevents front-running`
  String get g_key_ens_wait_time_info {
    return Intl.message(
      'A waiting period prevents front-running',
      name: 'g_key_ens_wait_time_info',
      desc: '',
      args: [],
    );
  }

  /// `Please keep the app open during registration`
  String get g_key_ens_keep_app_open {
    return Intl.message(
      'Please keep the app open during registration',
      name: 'g_key_ens_keep_app_open',
      desc: '',
      args: [],
    );
  }

  /// `Committing...`
  String get g_key_ens_committing {
    return Intl.message(
      'Committing...',
      name: 'g_key_ens_committing',
      desc: '',
      args: [],
    );
  }

  /// `Please wait`
  String get g_key_ens_please_wait {
    return Intl.message(
      'Please wait',
      name: 'g_key_ens_please_wait',
      desc: '',
      args: [],
    );
  }

  /// `Waiting...`
  String get g_key_ens_waiting {
    return Intl.message(
      'Waiting...',
      name: 'g_key_ens_waiting',
      desc: '',
      args: [],
    );
  }

  /// `Waiting period prevents front-running attacks`
  String get g_key_ens_wait_explanation {
    return Intl.message(
      'Waiting period prevents front-running attacks',
      name: 'g_key_ens_wait_explanation',
      desc: '',
      args: [],
    );
  }

  /// `Registering...`
  String get g_key_ens_registering {
    return Intl.message(
      'Registering...',
      name: 'g_key_ens_registering',
      desc: '',
      args: [],
    );
  }

  /// `Finalizing registration`
  String get g_key_ens_finalizing {
    return Intl.message(
      'Finalizing registration',
      name: 'g_key_ens_finalizing',
      desc: '',
      args: [],
    );
  }

  /// `Success!`
  String get g_key_ens_success {
    return Intl.message(
      'Success!',
      name: 'g_key_ens_success',
      desc: '',
      args: [],
    );
  }

  /// `is now yours!`
  String get g_key_ens_is_yours {
    return Intl.message(
      'is now yours!',
      name: 'g_key_ens_is_yours',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get g_key_ens_failed {
    return Intl.message('Failed', name: 'g_key_ens_failed', desc: '', args: []);
  }

  /// `Start Registration`
  String get g_key_ens_start_registration {
    return Intl.message(
      'Start Registration',
      name: 'g_key_ens_start_registration',
      desc: '',
      args: [],
    );
  }

  /// `Processing...`
  String get g_key_ens_processing {
    return Intl.message(
      'Processing...',
      name: 'g_key_ens_processing',
      desc: '',
      args: [],
    );
  }

  /// `Extend Registration Period`
  String get g_key_ens_extend_period {
    return Intl.message(
      'Extend Registration Period',
      name: 'g_key_ens_extend_period',
      desc: '',
      args: [],
    );
  }

  /// `Renewal successful`
  String get g_key_ens_renew_success {
    return Intl.message(
      'Renewal successful',
      name: 'g_key_ens_renew_success',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Renewal`
  String get g_key_ens_confirm_renew {
    return Intl.message(
      'Confirm Renewal',
      name: 'g_key_ens_confirm_renew',
      desc: '',
      args: [],
    );
  }

  /// `Enter an ENS name to search`
  String get g_key_ens_search_prompt {
    return Intl.message(
      'Enter an ENS name to search',
      name: 'g_key_ens_search_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 3 characters`
  String get g_key_ens_min_length {
    return Intl.message(
      'Minimum 3 characters',
      name: 'g_key_ens_min_length',
      desc: '',
      args: [],
    );
  }

  /// `Suggestions`
  String get g_key_ens_suggestions {
    return Intl.message(
      'Suggestions',
      name: 'g_key_ens_suggestions',
      desc: '',
      args: [],
    );
  }

  /// `Try another name`
  String get g_key_ens_try_another {
    return Intl.message(
      'Try another name',
      name: 'g_key_ens_try_another',
      desc: '',
      args: [],
    );
  }

  /// `Owner`
  String get g_key_ens_owner {
    return Intl.message('Owner', name: 'g_key_ens_owner', desc: '', args: []);
  }

  /// `Registration Period`
  String get g_key_ens_registration_period {
    return Intl.message(
      'Registration Period',
      name: 'g_key_ens_registration_period',
      desc: '',
      args: [],
    );
  }

  /// `Price Breakdown`
  String get g_key_ens_price_breakdown {
    return Intl.message(
      'Price Breakdown',
      name: 'g_key_ens_price_breakdown',
      desc: '',
      args: [],
    );
  }

  /// `Base Price`
  String get g_key_ens_base_price {
    return Intl.message(
      'Base Price',
      name: 'g_key_ens_base_price',
      desc: '',
      args: [],
    );
  }

  /// `Annual Fee`
  String get g_key_ens_annual_fee {
    return Intl.message(
      'Annual Fee',
      name: 'g_key_ens_annual_fee',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get g_key_ens_total {
    return Intl.message('Total', name: 'g_key_ens_total', desc: '', args: []);
  }

  /// `Premium Name`
  String get g_key_ens_premium_name {
    return Intl.message(
      'Premium Name',
      name: 'g_key_ens_premium_name',
      desc: '',
      args: [],
    );
  }

  /// `Standard Name`
  String get g_key_ens_standard_name {
    return Intl.message(
      'Standard Name',
      name: 'g_key_ens_standard_name',
      desc: '',
      args: [],
    );
  }

  /// `Step 1`
  String get g_key_ens_step_1 {
    return Intl.message('Step 1', name: 'g_key_ens_step_1', desc: '', args: []);
  }

  /// `Step 2`
  String get g_key_ens_step_2 {
    return Intl.message('Step 2', name: 'g_key_ens_step_2', desc: '', args: []);
  }

  /// `Step 3`
  String get g_key_ens_step_3 {
    return Intl.message('Step 3', name: 'g_key_ens_step_3', desc: '', args: []);
  }

  /// `Commit`
  String get g_key_ens_commit {
    return Intl.message('Commit', name: 'g_key_ens_commit', desc: '', args: []);
  }

  /// `Wait`
  String get g_key_ens_wait {
    return Intl.message('Wait', name: 'g_key_ens_wait', desc: '', args: []);
  }

  /// `Register`
  String get g_key_ens_register {
    return Intl.message(
      'Register',
      name: 'g_key_ens_register',
      desc: '',
      args: [],
    );
  }

  /// `Smart Account`
  String get g_key_aa_title {
    return Intl.message(
      'Smart Account',
      name: 'g_key_aa_title',
      desc: '',
      args: [],
    );
  }

  /// `My Smart Accounts`
  String get g_key_aa_my_accounts {
    return Intl.message(
      'My Smart Accounts',
      name: 'g_key_aa_my_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Create Smart Account`
  String get g_key_aa_create_account {
    return Intl.message(
      'Create Smart Account',
      name: 'g_key_aa_create_account',
      desc: '',
      args: [],
    );
  }

  /// `Account Created Successfully`
  String get g_key_aa_account_created {
    return Intl.message(
      'Account Created Successfully',
      name: 'g_key_aa_account_created',
      desc: '',
      args: [],
    );
  }

  /// `Account Name`
  String get g_key_aa_account_name {
    return Intl.message(
      'Account Name',
      name: 'g_key_aa_account_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter account name`
  String get g_key_aa_account_name_hint {
    return Intl.message(
      'Enter account name',
      name: 'g_key_aa_account_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Account Type`
  String get g_key_aa_account_type {
    return Intl.message(
      'Account Type',
      name: 'g_key_aa_account_type',
      desc: '',
      args: [],
    );
  }

  /// `Coming Soon`
  String get g_key_aa_coming_soon {
    return Intl.message(
      'Coming Soon',
      name: 'g_key_aa_coming_soon',
      desc: '',
      args: [],
    );
  }

  /// `Preview Address`
  String get g_key_aa_preview_address {
    return Intl.message(
      'Preview Address',
      name: 'g_key_aa_preview_address',
      desc: '',
      args: [],
    );
  }

  /// `This is a counterfactual address. It will be deployed on your first transaction.`
  String get g_key_aa_counterfactual_note {
    return Intl.message(
      'This is a counterfactual address. It will be deployed on your first transaction.',
      name: 'g_key_aa_counterfactual_note',
      desc: '',
      args: [],
    );
  }

  /// `Deployment will occur automatically with your first transaction.`
  String get g_key_aa_deployment_note {
    return Intl.message(
      'Deployment will occur automatically with your first transaction.',
      name: 'g_key_aa_deployment_note',
      desc: '',
      args: [],
    );
  }

  /// `Basic smart account with single owner - recommended for most users`
  String get g_key_aa_simple_desc {
    return Intl.message(
      'Basic smart account with single owner - recommended for most users',
      name: 'g_key_aa_simple_desc',
      desc: '',
      args: [],
    );
  }

  /// `Hybrid EOA/Smart Account - No deployment needed`
  String get g_key_aa_eip7702_desc {
    return Intl.message(
      'Hybrid EOA/Smart Account - No deployment needed',
      name: 'g_key_aa_eip7702_desc',
      desc: '',
      args: [],
    );
  }

  /// `Multi-signature account with advanced security features`
  String get g_key_aa_safe_desc {
    return Intl.message(
      'Multi-signature account with advanced security features',
      name: 'g_key_aa_safe_desc',
      desc: '',
      args: [],
    );
  }

  /// `Modular account with plugin support from ZeroDev`
  String get g_key_aa_kernel_desc {
    return Intl.message(
      'Modular account with plugin support from ZeroDev',
      name: 'g_key_aa_kernel_desc',
      desc: '',
      args: [],
    );
  }

  /// `Select Chain`
  String get g_key_aa_select_chain {
    return Intl.message(
      'Select Chain',
      name: 'g_key_aa_select_chain',
      desc: '',
      args: [],
    );
  }

  /// `Deployed`
  String get g_key_aa_deployed {
    return Intl.message(
      'Deployed',
      name: 'g_key_aa_deployed',
      desc: '',
      args: [],
    );
  }

  /// `Not Deployed`
  String get g_key_aa_not_deployed {
    return Intl.message(
      'Not Deployed',
      name: 'g_key_aa_not_deployed',
      desc: '',
      args: [],
    );
  }

  /// `Deploying...`
  String get g_key_aa_deploying {
    return Intl.message(
      'Deploying...',
      name: 'g_key_aa_deploying',
      desc: '',
      args: [],
    );
  }

  /// `Account Details`
  String get g_key_aa_account_details {
    return Intl.message(
      'Account Details',
      name: 'g_key_aa_account_details',
      desc: '',
      args: [],
    );
  }

  /// `Chain ID`
  String get g_key_aa_chain_id {
    return Intl.message(
      'Chain ID',
      name: 'g_key_aa_chain_id',
      desc: '',
      args: [],
    );
  }

  /// `Factory`
  String get g_key_aa_factory {
    return Intl.message(
      'Factory',
      name: 'g_key_aa_factory',
      desc: '',
      args: [],
    );
  }

  /// `Owner`
  String get g_key_aa_owner {
    return Intl.message('Owner', name: 'g_key_aa_owner', desc: '', args: []);
  }

  /// `Created`
  String get g_key_aa_created {
    return Intl.message(
      'Created',
      name: 'g_key_aa_created',
      desc: '',
      args: [],
    );
  }

  /// `Last Activity`
  String get g_key_aa_last_activity {
    return Intl.message(
      'Last Activity',
      name: 'g_key_aa_last_activity',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get g_key_aa_view_all {
    return Intl.message(
      'View All',
      name: 'g_key_aa_view_all',
      desc: '',
      args: [],
    );
  }

  /// `No smart accounts yet`
  String get g_key_aa_no_accounts {
    return Intl.message(
      'No smart accounts yet',
      name: 'g_key_aa_no_accounts',
      desc: '',
      args: [],
    );
  }

  /// `No accounts match your filter`
  String get g_key_aa_no_accounts_filter {
    return Intl.message(
      'No accounts match your filter',
      name: 'g_key_aa_no_accounts_filter',
      desc: '',
      args: [],
    );
  }

  /// `Smart Accounts`
  String get g_key_aa_smart_accounts {
    return Intl.message(
      'Smart Accounts',
      name: 'g_key_aa_smart_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Experience the next generation of Ethereum accounts with enhanced features`
  String get g_key_aa_description {
    return Intl.message(
      'Experience the next generation of Ethereum accounts with enhanced features',
      name: 'g_key_aa_description',
      desc: '',
      args: [],
    );
  }

  /// `Send tokens using your smart account`
  String get g_key_aa_send_desc {
    return Intl.message(
      'Send tokens using your smart account',
      name: 'g_key_aa_send_desc',
      desc: '',
      args: [],
    );
  }

  /// `Batch`
  String get g_key_aa_batch {
    return Intl.message('Batch', name: 'g_key_aa_batch', desc: '', args: []);
  }

  /// `Execute multiple operations at once`
  String get g_key_aa_batch_desc {
    return Intl.message(
      'Execute multiple operations at once',
      name: 'g_key_aa_batch_desc',
      desc: '',
      args: [],
    );
  }

  /// `Create your first smart account`
  String get g_key_aa_create_first {
    return Intl.message(
      'Create your first smart account',
      name: 'g_key_aa_create_first',
      desc: '',
      args: [],
    );
  }

  /// `Change`
  String get g_key_aa_change {
    return Intl.message('Change', name: 'g_key_aa_change', desc: '', args: []);
  }

  /// `Estimated Gas`
  String get g_key_aa_estimated_gas {
    return Intl.message(
      'Estimated Gas',
      name: 'g_key_aa_estimated_gas',
      desc: '',
      args: [],
    );
  }

  /// `Gas Payment`
  String get g_key_aa_gas_payment {
    return Intl.message(
      'Gas Payment',
      name: 'g_key_aa_gas_payment',
      desc: '',
      args: [],
    );
  }

  /// `Select Paymaster`
  String get g_key_aa_select_paymaster {
    return Intl.message(
      'Select Paymaster',
      name: 'g_key_aa_select_paymaster',
      desc: '',
      args: [],
    );
  }

  /// `Gas Payment Options`
  String get g_key_aa_gas_payment_options {
    return Intl.message(
      'Gas Payment Options',
      name: 'g_key_aa_gas_payment_options',
      desc: '',
      args: [],
    );
  }

  /// `Choose how you want to pay for transaction gas fees`
  String get g_key_aa_paymaster_description {
    return Intl.message(
      'Choose how you want to pay for transaction gas fees',
      name: 'g_key_aa_paymaster_description',
      desc: '',
      args: [],
    );
  }

  /// `Pay with ETH`
  String get g_key_aa_pay_with_eth {
    return Intl.message(
      'Pay with ETH',
      name: 'g_key_aa_pay_with_eth',
      desc: '',
      args: [],
    );
  }

  /// `Sponsored (Free)`
  String get g_key_aa_sponsored {
    return Intl.message(
      'Sponsored (Free)',
      name: 'g_key_aa_sponsored',
      desc: '',
      args: [],
    );
  }

  /// `Pay with`
  String get g_key_aa_pay_with {
    return Intl.message(
      'Pay with',
      name: 'g_key_aa_pay_with',
      desc: '',
      args: [],
    );
  }

  /// `FREE`
  String get g_key_aa_free {
    return Intl.message('FREE', name: 'g_key_aa_free', desc: '', args: []);
  }

  /// `Selected`
  String get g_key_aa_selected {
    return Intl.message(
      'Selected',
      name: 'g_key_aa_selected',
      desc: '',
      args: [],
    );
  }

  /// `Gas Sponsored`
  String get g_key_aa_gas_sponsored {
    return Intl.message(
      'Gas Sponsored',
      name: 'g_key_aa_gas_sponsored',
      desc: '',
      args: [],
    );
  }

  /// `Batch Transaction`
  String get g_key_aa_batch_transaction {
    return Intl.message(
      'Batch Transaction',
      name: 'g_key_aa_batch_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Send multiple transactions in a single operation`
  String get g_key_aa_batch_description {
    return Intl.message(
      'Send multiple transactions in a single operation',
      name: 'g_key_aa_batch_description',
      desc: '',
      args: [],
    );
  }

  /// `Save Gas`
  String get g_key_aa_batch_save_gas {
    return Intl.message(
      'Save Gas',
      name: 'g_key_aa_batch_save_gas',
      desc: '',
      args: [],
    );
  }

  /// `Atomic Execution`
  String get g_key_aa_batch_atomic {
    return Intl.message(
      'Atomic Execution',
      name: 'g_key_aa_batch_atomic',
      desc: '',
      args: [],
    );
  }

  /// `Add Operation`
  String get g_key_aa_add_operation {
    return Intl.message(
      'Add Operation',
      name: 'g_key_aa_add_operation',
      desc: '',
      args: [],
    );
  }

  /// `Total Gas`
  String get g_key_aa_total_gas {
    return Intl.message(
      'Total Gas',
      name: 'g_key_aa_total_gas',
      desc: '',
      args: [],
    );
  }

  /// `Operations`
  String get g_key_aa_operations {
    return Intl.message(
      'Operations',
      name: 'g_key_aa_operations',
      desc: '',
      args: [],
    );
  }

  /// `No operations added`
  String get g_key_aa_no_operations {
    return Intl.message(
      'No operations added',
      name: 'g_key_aa_no_operations',
      desc: '',
      args: [],
    );
  }

  /// `Add your first operation`
  String get g_key_aa_add_first_operation {
    return Intl.message(
      'Add your first operation',
      name: 'g_key_aa_add_first_operation',
      desc: '',
      args: [],
    );
  }

  /// `Execute Batch`
  String get g_key_aa_execute_batch {
    return Intl.message(
      'Execute Batch',
      name: 'g_key_aa_execute_batch',
      desc: '',
      args: [],
    );
  }

  /// `Batch submitted successfully`
  String get g_key_aa_batch_success {
    return Intl.message(
      'Batch submitted successfully',
      name: 'g_key_aa_batch_success',
      desc: '',
      args: [],
    );
  }

  /// `Batch execution failed`
  String get g_key_aa_batch_failed {
    return Intl.message(
      'Batch execution failed',
      name: 'g_key_aa_batch_failed',
      desc: '',
      args: [],
    );
  }

  /// `Transaction failed`
  String get g_key_aa_send_failed {
    return Intl.message(
      'Transaction failed',
      name: 'g_key_aa_send_failed',
      desc: '',
      args: [],
    );
  }

  /// `Gas sponsorship is not available yet. Please pay gas with your account balance.`
  String get g_key_aa_paymaster_unavailable {
    return Intl.message(
      'Gas sponsorship is not available yet. Please pay gas with your account balance.',
      name: 'g_key_aa_paymaster_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Template saved`
  String get g_key_aa_batch_template_saved {
    return Intl.message(
      'Template saved',
      name: 'g_key_aa_batch_template_saved',
      desc: '',
      args: [],
    );
  }

  /// `Load Template`
  String get g_key_aa_batch_template_load {
    return Intl.message(
      'Load Template',
      name: 'g_key_aa_batch_template_load',
      desc: '',
      args: [],
    );
  }

  /// `Template Name`
  String get g_key_aa_batch_template_name {
    return Intl.message(
      'Template Name',
      name: 'g_key_aa_batch_template_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter template name`
  String get g_key_aa_batch_template_name_hint {
    return Intl.message(
      'Enter template name',
      name: 'g_key_aa_batch_template_name_hint',
      desc: '',
      args: [],
    );
  }

  /// `Save as Template`
  String get g_key_aa_batch_save_template {
    return Intl.message(
      'Save as Template',
      name: 'g_key_aa_batch_save_template',
      desc: '',
      args: [],
    );
  }

  /// `Templates`
  String get g_key_aa_batch_templates {
    return Intl.message(
      'Templates',
      name: 'g_key_aa_batch_templates',
      desc: '',
      args: [],
    );
  }

  /// `No saved templates`
  String get g_key_aa_batch_no_templates {
    return Intl.message(
      'No saved templates',
      name: 'g_key_aa_batch_no_templates',
      desc: '',
      args: [],
    );
  }

  /// `Submitting...`
  String get g_key_aa_batch_submitting {
    return Intl.message(
      'Submitting...',
      name: 'g_key_aa_batch_submitting',
      desc: '',
      args: [],
    );
  }

  /// `Batch Operations`
  String get g_key_aa_batch_operations {
    return Intl.message(
      'Batch Operations',
      name: 'g_key_aa_batch_operations',
      desc: '',
      args: [],
    );
  }

  /// `Approve`
  String get g_key_aa_approve {
    return Intl.message(
      'Approve',
      name: 'g_key_aa_approve',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get g_key_aa_custom {
    return Intl.message('Custom', name: 'g_key_aa_custom', desc: '', args: []);
  }

  /// `Error`
  String get g_key_aa_error {
    return Intl.message('Error', name: 'g_key_aa_error', desc: '', args: []);
  }

  /// `by`
  String get g_key_aa_by {
    return Intl.message('by', name: 'g_key_aa_by', desc: '', args: []);
  }

  /// `saved`
  String get g_key_aa_saved {
    return Intl.message('saved', name: 'g_key_aa_saved', desc: '', args: []);
  }

  /// `Pay gas with your ETH`
  String get g_key_aa_pay_gas_yourself {
    return Intl.message(
      'Pay gas with your ETH',
      name: 'g_key_aa_pay_gas_yourself',
      desc: '',
      args: [],
    );
  }

  /// `Pay gas with token`
  String get g_key_aa_pay_gas_with_token {
    return Intl.message(
      'Pay gas with token',
      name: 'g_key_aa_pay_gas_with_token',
      desc: '',
      args: [],
    );
  }

  /// `Checking availability...`
  String get g_key_aa_paymaster_checking {
    return Intl.message(
      'Checking availability...',
      name: 'g_key_aa_paymaster_checking',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load gas options`
  String get g_key_aa_paymaster_load_failed {
    return Intl.message(
      'Failed to load gas options',
      name: 'g_key_aa_paymaster_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get g_key_aa_paymaster_retry {
    return Intl.message(
      'Retry',
      name: 'g_key_aa_paymaster_retry',
      desc: '',
      args: [],
    );
  }

  /// `Est. cost`
  String get g_key_aa_paymaster_est_cost {
    return Intl.message(
      'Est. cost',
      name: 'g_key_aa_paymaster_est_cost',
      desc: '',
      args: [],
    );
  }

  /// `Chain Coverage`
  String get g_key_aa_paymaster_coverage {
    return Intl.message(
      'Chain Coverage',
      name: 'g_key_aa_paymaster_coverage',
      desc: '',
      args: [],
    );
  }

  /// `chains supported`
  String get g_key_aa_paymaster_chains_supported {
    return Intl.message(
      'chains supported',
      name: 'g_key_aa_paymaster_chains_supported',
      desc: '',
      args: [],
    );
  }

  /// `Advanced Features`
  String get g_key_advanced_features {
    return Intl.message(
      'Advanced Features',
      name: 'g_key_advanced_features',
      desc: '',
      args: [],
    );
  }

  /// `Get your .eth name`
  String get g_key_ens_get_your_name {
    return Intl.message(
      'Get your .eth name',
      name: 'g_key_ens_get_your_name',
      desc: '',
      args: [],
    );
  }

  /// `Your decentralized identity on Ethereum`
  String get g_key_ens_register_description {
    return Intl.message(
      'Your decentralized identity on Ethereum',
      name: 'g_key_ens_register_description',
      desc: '',
      args: [],
    );
  }

  /// `Manage your Web3 identity`
  String get g_key_ens_manage_your_identity {
    return Intl.message(
      'Manage your Web3 identity',
      name: 'g_key_ens_manage_your_identity',
      desc: '',
      args: [],
    );
  }

  /// `Your Identity`
  String get g_key_ens_your_identity {
    return Intl.message(
      'Your Identity',
      name: 'g_key_ens_your_identity',
      desc: '',
      args: [],
    );
  }

  /// `Gasless transactions & batch operations`
  String get g_key_aa_gasless_transactions {
    return Intl.message(
      'Gasless transactions & batch operations',
      name: 'g_key_aa_gasless_transactions',
      desc: '',
      args: [],
    );
  }

  /// `Smart Wallet`
  String get g_key_aa_smart_wallet {
    return Intl.message(
      'Smart Wallet',
      name: 'g_key_aa_smart_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Gasless`
  String get g_key_aa_gasless {
    return Intl.message(
      'Gasless',
      name: 'g_key_aa_gasless',
      desc: '',
      args: [],
    );
  }

  /// `Ready`
  String get g_key_aa_ready {
    return Intl.message('Ready', name: 'g_key_aa_ready', desc: '', args: []);
  }

  /// `Pending`
  String get g_key_aa_pending {
    return Intl.message(
      'Pending',
      name: 'g_key_aa_pending',
      desc: '',
      args: [],
    );
  }

  /// `Session Keys`
  String get g_key_aa_session_keys {
    return Intl.message(
      'Session Keys',
      name: 'g_key_aa_session_keys',
      desc: '',
      args: [],
    );
  }

  /// `Local records only. On-chain permissions are not changed.`
  String get g_key_aa_session_keys_desc {
    return Intl.message(
      'Local records only. On-chain permissions are not changed.',
      name: 'g_key_aa_session_keys_desc',
      desc: '',
      args: [],
    );
  }

  /// `Choose Permission Level`
  String get g_key_aa_session_select_preset {
    return Intl.message(
      'Choose Permission Level',
      name: 'g_key_aa_session_select_preset',
      desc: '',
      args: [],
    );
  }

  /// `Send Only`
  String get g_key_aa_session_preset_transfer {
    return Intl.message(
      'Send Only',
      name: 'g_key_aa_session_preset_transfer',
      desc: '',
      args: [],
    );
  }

  /// `DApp Access`
  String get g_key_aa_session_preset_contract {
    return Intl.message(
      'DApp Access',
      name: 'g_key_aa_session_preset_contract',
      desc: '',
      args: [],
    );
  }

  /// `Full Control`
  String get g_key_aa_session_preset_full {
    return Intl.message(
      'Full Control',
      name: 'g_key_aa_session_preset_full',
      desc: '',
      args: [],
    );
  }

  /// `Low Risk`
  String get g_key_aa_session_risk_low {
    return Intl.message(
      'Low Risk',
      name: 'g_key_aa_session_risk_low',
      desc: '',
      args: [],
    );
  }

  /// `Medium Risk`
  String get g_key_aa_session_risk_medium {
    return Intl.message(
      'Medium Risk',
      name: 'g_key_aa_session_risk_medium',
      desc: '',
      args: [],
    );
  }

  /// `High Risk`
  String get g_key_aa_session_risk_high {
    return Intl.message(
      'High Risk',
      name: 'g_key_aa_session_risk_high',
      desc: '',
      args: [],
    );
  }

  /// `Valid For`
  String get g_key_aa_session_expiry {
    return Intl.message(
      'Valid For',
      name: 'g_key_aa_session_expiry',
      desc: '',
      args: [],
    );
  }

  /// `1 Hour`
  String get g_key_aa_session_1h {
    return Intl.message(
      '1 Hour',
      name: 'g_key_aa_session_1h',
      desc: '',
      args: [],
    );
  }

  /// `1 Day`
  String get g_key_aa_session_1d {
    return Intl.message(
      '1 Day',
      name: 'g_key_aa_session_1d',
      desc: '',
      args: [],
    );
  }

  /// `7 Days`
  String get g_key_aa_session_7d {
    return Intl.message(
      '7 Days',
      name: 'g_key_aa_session_7d',
      desc: '',
      args: [],
    );
  }

  /// `30 Days`
  String get g_key_aa_session_30d {
    return Intl.message(
      '30 Days',
      name: 'g_key_aa_session_30d',
      desc: '',
      args: [],
    );
  }

  /// `Label / DApp Name`
  String get g_key_aa_session_dapp_label {
    return Intl.message(
      'Label / DApp Name',
      name: 'g_key_aa_session_dapp_label',
      desc: '',
      args: [],
    );
  }

  /// `e.g. Uniswap, Aave...`
  String get g_key_aa_session_dapp_hint {
    return Intl.message(
      'e.g. Uniswap, Aave...',
      name: 'g_key_aa_session_dapp_hint',
      desc: '',
      args: [],
    );
  }

  /// `Max Amount`
  String get g_key_aa_session_amount_limit {
    return Intl.message(
      'Max Amount',
      name: 'g_key_aa_session_amount_limit',
      desc: '',
      args: [],
    );
  }

  /// `e.g. 100.00`
  String get g_key_aa_session_amount_hint {
    return Intl.message(
      'e.g. 100.00',
      name: 'g_key_aa_session_amount_hint',
      desc: '',
      args: [],
    );
  }

  /// `Local session record saved`
  String get g_key_aa_session_create_success {
    return Intl.message(
      'Local session record saved',
      name: 'g_key_aa_session_create_success',
      desc: '',
      args: [],
    );
  }

  /// `Failed to create session key`
  String get g_key_aa_session_create_failed {
    return Intl.message(
      'Failed to create session key',
      name: 'g_key_aa_session_create_failed',
      desc: '',
      args: [],
    );
  }

  /// `I understand this key's permissions`
  String get g_key_aa_session_confirm_risk {
    return Intl.message(
      'I understand this key\'s permissions',
      name: 'g_key_aa_session_confirm_risk',
      desc: '',
      args: [],
    );
  }

  /// `Review permissions before confirming`
  String get g_key_aa_session_risk_warning {
    return Intl.message(
      'Review permissions before confirming',
      name: 'g_key_aa_session_risk_warning',
      desc: '',
      args: [],
    );
  }

  /// `Transfer tokens within set limit`
  String get g_key_aa_session_transfer_can {
    return Intl.message(
      'Transfer tokens within set limit',
      name: 'g_key_aa_session_transfer_can',
      desc: '',
      args: [],
    );
  }

  /// `Interact with approved DApp contracts`
  String get g_key_aa_session_contract_can {
    return Intl.message(
      'Interact with approved DApp contracts',
      name: 'g_key_aa_session_contract_can',
      desc: '',
      args: [],
    );
  }

  /// `High risk — only trust verified DApps`
  String get g_key_aa_session_full_warning {
    return Intl.message(
      'High risk — only trust verified DApps',
      name: 'g_key_aa_session_full_warning',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get g_key_aa_active {
    return Intl.message('Active', name: 'g_key_aa_active', desc: '', args: []);
  }

  /// `Expired`
  String get g_key_aa_expired {
    return Intl.message(
      'Expired',
      name: 'g_key_aa_expired',
      desc: '',
      args: [],
    );
  }

  /// `Revoked`
  String get g_key_aa_revoked_status {
    return Intl.message(
      'Revoked',
      name: 'g_key_aa_revoked_status',
      desc: '',
      args: [],
    );
  }

  /// `No session keys`
  String get g_key_aa_no_session_keys {
    return Intl.message(
      'No session keys',
      name: 'g_key_aa_no_session_keys',
      desc: '',
      args: [],
    );
  }

  /// `Revoke Session Key`
  String get g_key_aa_revoke_session {
    return Intl.message(
      'Revoke Session Key',
      name: 'g_key_aa_revoke_session',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to revoke this session key? The authorized DApp will no longer be able to execute transactions.`
  String get g_key_aa_revoke_confirm {
    return Intl.message(
      'Are you sure you want to revoke this session key? The authorized DApp will no longer be able to execute transactions.',
      name: 'g_key_aa_revoke_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Revoke`
  String get g_key_aa_revoke {
    return Intl.message('Revoke', name: 'g_key_aa_revoke', desc: '', args: []);
  }

  /// `Revoking session key...`
  String get g_key_aa_revoking {
    return Intl.message(
      'Revoking session key...',
      name: 'g_key_aa_revoking',
      desc: '',
      args: [],
    );
  }

  /// `Local session record revoked`
  String get g_key_aa_revoked {
    return Intl.message(
      'Local session record revoked',
      name: 'g_key_aa_revoked',
      desc: '',
      args: [],
    );
  }

  /// `Create Session Key`
  String get g_key_aa_create_session {
    return Intl.message(
      'Create Session Key',
      name: 'g_key_aa_create_session',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get g_key_aa_details {
    return Intl.message(
      'Details',
      name: 'g_key_aa_details',
      desc: '',
      args: [],
    );
  }

  /// `Spending Limit`
  String get g_key_aa_spending_limit {
    return Intl.message(
      'Spending Limit',
      name: 'g_key_aa_spending_limit',
      desc: '',
      args: [],
    );
  }

  /// `Session Key Details`
  String get g_key_aa_session_details {
    return Intl.message(
      'Session Key Details',
      name: 'g_key_aa_session_details',
      desc: '',
      args: [],
    );
  }

  /// `Label`
  String get g_key_aa_label {
    return Intl.message('Label', name: 'g_key_aa_label', desc: '', args: []);
  }

  /// `Permission`
  String get g_key_aa_permission {
    return Intl.message(
      'Permission',
      name: 'g_key_aa_permission',
      desc: '',
      args: [],
    );
  }

  /// `Expires`
  String get g_key_aa_expires {
    return Intl.message(
      'Expires',
      name: 'g_key_aa_expires',
      desc: '',
      args: [],
    );
  }

  /// `Transactions`
  String get g_key_aa_transactions {
    return Intl.message(
      'Transactions',
      name: 'g_key_aa_transactions',
      desc: '',
      args: [],
    );
  }

  /// `Chain`
  String get g_key_aa_chain {
    return Intl.message('Chain', name: 'g_key_aa_chain', desc: '', args: []);
  }

  /// `Retry`
  String get g_key_aa_retry {
    return Intl.message('Retry', name: 'g_key_aa_retry', desc: '', args: []);
  }

  /// `Modular ERC-7579 smart account with gasless transaction support`
  String get g_key_aa_biconomy_desc {
    return Intl.message(
      'Modular ERC-7579 smart account with gasless transaction support',
      name: 'g_key_aa_biconomy_desc',
      desc: '',
      args: [],
    );
  }

  /// `Calculating address...`
  String get g_key_aa_address_calculating {
    return Intl.message(
      'Calculating address...',
      name: 'g_key_aa_address_calculating',
      desc: '',
      args: [],
    );
  }

  /// `Failed to calculate address. Please try again.`
  String get g_key_aa_address_error {
    return Intl.message(
      'Failed to calculate address. Please try again.',
      name: 'g_key_aa_address_error',
      desc: '',
      args: [],
    );
  }

  /// `New Device Login`
  String get device_login_title {
    return Intl.message(
      'New Device Login',
      name: 'device_login_title',
      desc: '',
      args: [],
    );
  }

  /// `Your account was just logged in on {deviceName} ({os}). If this wasn't you, we recommend changing your password.`
  String device_login_message(Object deviceName, Object os) {
    return Intl.message(
      'Your account was just logged in on $deviceName ($os). If this wasn\'t you, we recommend changing your password.',
      name: 'device_login_message',
      desc: '',
      args: [deviceName, os],
    );
  }

  /// `Got it`
  String get device_login_dismiss {
    return Intl.message(
      'Got it',
      name: 'device_login_dismiss',
      desc: '',
      args: [],
    );
  }

  /// `Change Password`
  String get device_login_change_password {
    return Intl.message(
      'Change Password',
      name: 'device_login_change_password',
      desc: '',
      args: [],
    );
  }

  /// `Filter`
  String get g_key_filter {
    return Intl.message('Filter', name: 'g_key_filter', desc: '', args: []);
  }

  /// `Reset`
  String get g_key_reset {
    return Intl.message('Reset', name: 'g_key_reset', desc: '', args: []);
  }

  /// `Insufficient balance: total amount would exceed available {value}`
  String g_key_batch_insufficient_balance(Object value) {
    return Intl.message(
      'Insufficient balance: total amount would exceed available $value',
      name: 'g_key_batch_insufficient_balance',
      desc: '',
      args: [value],
    );
  }

  /// `Account already imported`
  String get g_key_hw_account_already_imported {
    return Intl.message(
      'Account already imported',
      name: 'g_key_hw_account_already_imported',
      desc: '',
      args: [],
    );
  }

  /// `Failed to import account: {value}`
  String g_key_hw_import_failed(Object value) {
    return Intl.message(
      'Failed to import account: $value',
      name: 'g_key_hw_import_failed',
      desc: '',
      args: [value],
    );
  }

  /// `Wallet Accounts`
  String get g_key_hw_wallet_accounts {
    return Intl.message(
      'Wallet Accounts',
      name: 'g_key_hw_wallet_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Device not connected`
  String get g_key_hw_not_connected {
    return Intl.message(
      'Device not connected',
      name: 'g_key_hw_not_connected',
      desc: '',
      args: [],
    );
  }

  /// `Go Back`
  String get g_key_hw_go_back {
    return Intl.message(
      'Go Back',
      name: 'g_key_hw_go_back',
      desc: '',
      args: [],
    );
  }

  /// `Loading accounts...`
  String get g_key_hw_loading_accounts {
    return Intl.message(
      'Loading accounts...',
      name: 'g_key_hw_loading_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm on your device if prompted`
  String get g_key_hw_loading_hint {
    return Intl.message(
      'Please confirm on your device if prompted',
      name: 'g_key_hw_loading_hint',
      desc: '',
      args: [],
    );
  }

  /// `No accounts found`
  String get g_key_hw_no_accounts_found {
    return Intl.message(
      'No accounts found',
      name: 'g_key_hw_no_accounts_found',
      desc: '',
      args: [],
    );
  }

  /// `Make sure the {app} app is open on your Ledger`
  String g_key_hw_open_ledger_app_hint(String app) {
    return Intl.message(
      'Make sure the $app app is open on your Ledger',
      name: 'g_key_hw_open_ledger_app_hint',
      desc: '',
      args: [app],
    );
  }

  /// `Address copied`
  String get g_key_hw_address_copied {
    return Intl.message(
      'Address copied',
      name: 'g_key_hw_address_copied',
      desc: '',
      args: [],
    );
  }

  /// `Do you want to track this hardware wallet account?\n\nAddress: {address}\nNetwork: {network}`
  String g_key_hw_add_account_content(String address, String network) {
    return Intl.message(
      'Do you want to track this hardware wallet account?\n\nAddress: $address\nNetwork: $network',
      name: 'g_key_hw_add_account_content',
      desc: '',
      args: [address, network],
    );
  }

  /// `Account {address} added`
  String g_key_hw_account_added(String address) {
    return Intl.message(
      'Account $address added',
      name: 'g_key_hw_account_added',
      desc: '',
      args: [address],
    );
  }

  /// `Add`
  String get g_key_hw_add {
    return Intl.message('Add', name: 'g_key_hw_add', desc: '', args: []);
  }

  /// `Load More`
  String get g_key_hw_load_more {
    return Intl.message(
      'Load More',
      name: 'g_key_hw_load_more',
      desc: '',
      args: [],
    );
  }

  /// `Connected`
  String get g_key_hw_connected {
    return Intl.message(
      'Connected',
      name: 'g_key_hw_connected',
      desc: '',
      args: [],
    );
  }

  /// `Not Connected`
  String get g_key_hw_not_connected_label {
    return Intl.message(
      'Not Connected',
      name: 'g_key_hw_not_connected_label',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect`
  String get g_key_hw_disconnect {
    return Intl.message(
      'Disconnect',
      name: 'g_key_hw_disconnect',
      desc: '',
      args: [],
    );
  }

  /// `View Accounts`
  String get g_key_hw_view_accounts {
    return Intl.message(
      'View Accounts',
      name: 'g_key_hw_view_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Check App`
  String get g_key_hw_check_app {
    return Intl.message(
      'Check App',
      name: 'g_key_hw_check_app',
      desc: '',
      args: [],
    );
  }

  /// `Saved Devices`
  String get g_key_hw_saved_devices {
    return Intl.message(
      'Saved Devices',
      name: 'g_key_hw_saved_devices',
      desc: '',
      args: [],
    );
  }

  /// `Connect New Device`
  String get g_key_hw_connect_new_device {
    return Intl.message(
      'Connect New Device',
      name: 'g_key_hw_connect_new_device',
      desc: '',
      args: [],
    );
  }

  /// `Connect Ledger (Bluetooth)`
  String get g_key_hw_connect_new_ledger {
    return Intl.message(
      'Connect Ledger (Bluetooth)',
      name: 'g_key_hw_connect_new_ledger',
      desc: '',
      args: [],
    );
  }

  /// `Connect Trezor (USB)`
  String get g_key_hw_connect_new_trezor {
    return Intl.message(
      'Connect Trezor (USB)',
      name: 'g_key_hw_connect_new_trezor',
      desc: '',
      args: [],
    );
  }

  /// `Air-gap with Keystone (QR)`
  String get g_key_hw_connect_new_keystone {
    return Intl.message(
      'Air-gap with Keystone (QR)',
      name: 'g_key_hw_connect_new_keystone',
      desc: '',
      args: [],
    );
  }

  /// `Supported Devices`
  String get g_key_hw_supported_devices {
    return Intl.message(
      'Supported Devices',
      name: 'g_key_hw_supported_devices',
      desc: '',
      args: [],
    );
  }

  /// `Make sure your device is unlocked and Bluetooth is enabled before connecting.`
  String get g_key_hw_ble_hint {
    return Intl.message(
      'Make sure your device is unlocked and Bluetooth is enabled before connecting.',
      name: 'g_key_hw_ble_hint',
      desc: '',
      args: [],
    );
  }

  /// `Remove Device`
  String get g_key_hw_remove_device {
    return Intl.message(
      'Remove Device',
      name: 'g_key_hw_remove_device',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to remove "{name}" from saved devices?`
  String g_key_hw_remove_device_confirm(String name) {
    return Intl.message(
      'Are you sure you want to remove "$name" from saved devices?',
      name: 'g_key_hw_remove_device_confirm',
      desc: '',
      args: [name],
    );
  }

  /// `Remove`
  String get g_key_hw_remove {
    return Intl.message('Remove', name: 'g_key_hw_remove', desc: '', args: []);
  }

  /// `Current app: {app}`
  String g_key_hw_current_app_label(String app) {
    return Intl.message(
      'Current app: $app',
      name: 'g_key_hw_current_app_label',
      desc: '',
      args: [app],
    );
  }

  /// `No app is currently open`
  String get g_key_hw_no_app_open {
    return Intl.message(
      'No app is currently open',
      name: 'g_key_hw_no_app_open',
      desc: '',
      args: [],
    );
  }

  /// `Last connected: {date}`
  String g_key_hw_last_connected(String date) {
    return Intl.message(
      'Last connected: $date',
      name: 'g_key_hw_last_connected',
      desc: '',
      args: [date],
    );
  }

  /// `Today`
  String get g_key_hw_today {
    return Intl.message('Today', name: 'g_key_hw_today', desc: '', args: []);
  }

  /// `Yesterday`
  String get g_key_hw_yesterday {
    return Intl.message(
      'Yesterday',
      name: 'g_key_hw_yesterday',
      desc: '',
      args: [],
    );
  }

  /// `{days} days ago`
  String g_key_hw_days_ago(int days) {
    return Intl.message(
      '$days days ago',
      name: 'g_key_hw_days_ago',
      desc: '',
      args: [days],
    );
  }

  /// `Connecting...`
  String get g_key_hw_connecting {
    return Intl.message(
      'Connecting...',
      name: 'g_key_hw_connecting',
      desc: '',
      args: [],
    );
  }

  /// `Connect Trezor`
  String get g_key_hw_trezor_connect_title {
    return Intl.message(
      'Connect Trezor',
      name: 'g_key_hw_trezor_connect_title',
      desc: '',
      args: [],
    );
  }

  /// `Connect your Trezor device via USB cable and unlock it`
  String get g_key_hw_trezor_usb_hint {
    return Intl.message(
      'Connect your Trezor device via USB cable and unlock it',
      name: 'g_key_hw_trezor_usb_hint',
      desc: '',
      args: [],
    );
  }

  /// `Connecting to Trezor...`
  String get g_key_hw_trezor_connecting {
    return Intl.message(
      'Connecting to Trezor...',
      name: 'g_key_hw_trezor_connecting',
      desc: '',
      args: [],
    );
  }

  /// `Trezor connected successfully`
  String get g_key_hw_trezor_connected {
    return Intl.message(
      'Trezor connected successfully',
      name: 'g_key_hw_trezor_connected',
      desc: '',
      args: [],
    );
  }

  /// `Failed to connect to Trezor. Make sure USB is connected.`
  String get g_key_hw_trezor_connect_failed {
    return Intl.message(
      'Failed to connect to Trezor. Make sure USB is connected.',
      name: 'g_key_hw_trezor_connect_failed',
      desc: '',
      args: [],
    );
  }

  /// `Connect Keystone`
  String get g_key_hw_keystone_connect_title {
    return Intl.message(
      'Connect Keystone',
      name: 'g_key_hw_keystone_connect_title',
      desc: '',
      args: [],
    );
  }

  /// `Scan the QR code from your Keystone device to import accounts`
  String get g_key_hw_keystone_scan_xpub_hint {
    return Intl.message(
      'Scan the QR code from your Keystone device to import accounts',
      name: 'g_key_hw_keystone_scan_xpub_hint',
      desc: '',
      args: [],
    );
  }

  /// `Scan this QR code with your Keystone device to sign the transaction`
  String get g_key_hw_keystone_scan_request_hint {
    return Intl.message(
      'Scan this QR code with your Keystone device to sign the transaction',
      name: 'g_key_hw_keystone_scan_request_hint',
      desc: '',
      args: [],
    );
  }

  /// `Scan Keystone Signature`
  String get g_key_hw_keystone_scan_response_title {
    return Intl.message(
      'Scan Keystone Signature',
      name: 'g_key_hw_keystone_scan_response_title',
      desc: '',
      args: [],
    );
  }

  /// `Point your camera at the QR code displayed on your Keystone device`
  String get g_key_hw_keystone_scan_response_hint {
    return Intl.message(
      'Point your camera at the QR code displayed on your Keystone device',
      name: 'g_key_hw_keystone_scan_response_hint',
      desc: '',
      args: [],
    );
  }

  /// `Tap to scan Keystone response`
  String get g_key_hw_keystone_tap_to_scan {
    return Intl.message(
      'Tap to scan Keystone response',
      name: 'g_key_hw_keystone_tap_to_scan',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get g_key_bridge_status_pending {
    return Intl.message(
      'Pending',
      name: 'g_key_bridge_status_pending',
      desc: '',
      args: [],
    );
  }

  /// `In Progress`
  String get g_key_bridge_status_in_progress {
    return Intl.message(
      'In Progress',
      name: 'g_key_bridge_status_in_progress',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get g_key_bridge_status_completed {
    return Intl.message(
      'Completed',
      name: 'g_key_bridge_status_completed',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get g_key_bridge_status_failed {
    return Intl.message(
      'Failed',
      name: 'g_key_bridge_status_failed',
      desc: '',
      args: [],
    );
  }

  /// `Chain not supported`
  String get g_key_bridge_chain_not_supported {
    return Intl.message(
      'Chain not supported',
      name: 'g_key_bridge_chain_not_supported',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get g_key_bridge_select {
    return Intl.message(
      'Select',
      name: 'g_key_bridge_select',
      desc: '',
      args: [],
    );
  }

  /// `Other assets`
  String get g_key_coin_list_separator {
    return Intl.message(
      'Other assets',
      name: 'g_key_coin_list_separator',
      desc: '',
      args: [],
    );
  }

  /// `All assets are below $1`
  String get g_key_coin_list_all_hidden {
    return Intl.message(
      'All assets are below \$1',
      name: 'g_key_coin_list_all_hidden',
      desc: '',
      args: [],
    );
  }

  /// `Tap to show all`
  String get g_key_coin_list_show_all {
    return Intl.message(
      'Tap to show all',
      name: 'g_key_coin_list_show_all',
      desc: '',
      args: [],
    );
  }

  /// `Recent`
  String get g_key_coin_search_recent {
    return Intl.message(
      'Recent',
      name: 'g_key_coin_search_recent',
      desc: '',
      args: [],
    );
  }

  /// `Direction`
  String get g_key_tx_filter_direction {
    return Intl.message(
      'Direction',
      name: 'g_key_tx_filter_direction',
      desc: '',
      args: [],
    );
  }

  /// `Date Range`
  String get g_key_tx_filter_date_range {
    return Intl.message(
      'Date Range',
      name: 'g_key_tx_filter_date_range',
      desc: '',
      args: [],
    );
  }

  /// `Start Date`
  String get g_key_tx_filter_date_from {
    return Intl.message(
      'Start Date',
      name: 'g_key_tx_filter_date_from',
      desc: '',
      args: [],
    );
  }

  /// `End Date`
  String get g_key_tx_filter_date_to {
    return Intl.message(
      'End Date',
      name: 'g_key_tx_filter_date_to',
      desc: '',
      args: [],
    );
  }

  /// `No transactions match your filter`
  String get g_key_tx_no_results {
    return Intl.message(
      'No transactions match your filter',
      name: 'g_key_tx_no_results',
      desc: '',
      args: [],
    );
  }

  /// `Pay Gas with Any Token`
  String get g_key_aa_benefit_gas_title {
    return Intl.message(
      'Pay Gas with Any Token',
      name: 'g_key_aa_benefit_gas_title',
      desc: '',
      args: [],
    );
  }

  /// `Sponsor transactions or pay fees with ERC-20 tokens instead of ETH`
  String get g_key_aa_benefit_gas_desc {
    return Intl.message(
      'Sponsor transactions or pay fees with ERC-20 tokens instead of ETH',
      name: 'g_key_aa_benefit_gas_desc',
      desc: '',
      args: [],
    );
  }

  /// `One-Click Batch Actions`
  String get g_key_aa_benefit_batch_title {
    return Intl.message(
      'One-Click Batch Actions',
      name: 'g_key_aa_benefit_batch_title',
      desc: '',
      args: [],
    );
  }

  /// `Approve and swap in one transaction — no more two-step confirmations`
  String get g_key_aa_benefit_batch_desc {
    return Intl.message(
      'Approve and swap in one transaction — no more two-step confirmations',
      name: 'g_key_aa_benefit_batch_desc',
      desc: '',
      args: [],
    );
  }

  /// `Social Recovery`
  String get g_key_aa_benefit_recovery_title {
    return Intl.message(
      'Social Recovery',
      name: 'g_key_aa_benefit_recovery_title',
      desc: '',
      args: [],
    );
  }

  /// `Recover access via trusted contacts if you lose your private key`
  String get g_key_aa_benefit_recovery_desc {
    return Intl.message(
      'Recover access via trusted contacts if you lose your private key',
      name: 'g_key_aa_benefit_recovery_desc',
      desc: '',
      args: [],
    );
  }

  /// `Create smart account (free, no ETH needed)`
  String get g_key_aa_onboard_step1 {
    return Intl.message(
      'Create smart account (free, no ETH needed)',
      name: 'g_key_aa_onboard_step1',
      desc: '',
      args: [],
    );
  }

  /// `Fund it — receive any EVM token`
  String get g_key_aa_onboard_step2 {
    return Intl.message(
      'Fund it — receive any EVM token',
      name: 'g_key_aa_onboard_step2',
      desc: '',
      args: [],
    );
  }

  /// `Transact gaslessly with Paymaster`
  String get g_key_aa_onboard_step3 {
    return Intl.message(
      'Transact gaslessly with Paymaster',
      name: 'g_key_aa_onboard_step3',
      desc: '',
      args: [],
    );
  }

  /// `Check Status`
  String get g_key_aa_check_status {
    return Intl.message(
      'Check Status',
      name: 'g_key_aa_check_status',
      desc: '',
      args: [],
    );
  }

  /// `Account will be deployed automatically on your first transaction`
  String get g_key_aa_deploy_auto_note {
    return Intl.message(
      'Account will be deployed automatically on your first transaction',
      name: 'g_key_aa_deploy_auto_note',
      desc: '',
      args: [],
    );
  }

  /// `Gas estimate failed, using default`
  String get g_key_aa_gas_estimate_failed {
    return Intl.message(
      'Gas estimate failed, using default',
      name: 'g_key_aa_gas_estimate_failed',
      desc: '',
      args: [],
    );
  }

  /// `Receive Address`
  String get g_key_aa_receive_address {
    return Intl.message(
      'Receive Address',
      name: 'g_key_aa_receive_address',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Swap`
  String get g_key_dex_confirm_title {
    return Intl.message(
      'Confirm Swap',
      name: 'g_key_dex_confirm_title',
      desc: '',
      args: [],
    );
  }

  /// `DEX History`
  String get g_key_dex_history_title {
    return Intl.message(
      'DEX History',
      name: 'g_key_dex_history_title',
      desc: '',
      args: [],
    );
  }

  /// `Best Route`
  String get g_key_dex_best_route {
    return Intl.message(
      'Best Route',
      name: 'g_key_dex_best_route',
      desc: '',
      args: [],
    );
  }

  /// `Price Impact`
  String get g_key_dex_price_impact {
    return Intl.message(
      'Price Impact',
      name: 'g_key_dex_price_impact',
      desc: '',
      args: [],
    );
  }

  /// `Gas Estimate`
  String get g_key_dex_gas_estimate {
    return Intl.message(
      'Gas Estimate',
      name: 'g_key_dex_gas_estimate',
      desc: '',
      args: [],
    );
  }

  /// `You Pay`
  String get g_key_dex_you_pay {
    return Intl.message(
      'You Pay',
      name: 'g_key_dex_you_pay',
      desc: '',
      args: [],
    );
  }

  /// `You Receive`
  String get g_key_dex_you_receive {
    return Intl.message(
      'You Receive',
      name: 'g_key_dex_you_receive',
      desc: '',
      args: [],
    );
  }

  /// `Best Source`
  String get g_key_dex_best_source {
    return Intl.message(
      'Best Source',
      name: 'g_key_dex_best_source',
      desc: '',
      args: [],
    );
  }

  /// `Chain`
  String get g_key_dex_chain {
    return Intl.message('Chain', name: 'g_key_dex_chain', desc: '', args: []);
  }

  /// `Select`
  String get g_key_dex_select_token {
    return Intl.message(
      'Select',
      name: 'g_key_dex_select_token',
      desc: '',
      args: [],
    );
  }

  /// `Search symbol / name / address`
  String get g_key_dex_search_hint {
    return Intl.message(
      'Search symbol / name / address',
      name: 'g_key_dex_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `No tokens`
  String get g_key_dex_no_tokens {
    return Intl.message(
      'No tokens',
      name: 'g_key_dex_no_tokens',
      desc: '',
      args: [],
    );
  }

  /// `No tokens found`
  String get g_key_dex_no_tokens_found {
    return Intl.message(
      'No tokens found',
      name: 'g_key_dex_no_tokens_found',
      desc: '',
      args: [],
    );
  }

  /// `Swap submitted successfully`
  String get g_key_dex_swap_success {
    return Intl.message(
      'Swap submitted successfully',
      name: 'g_key_dex_swap_success',
      desc: '',
      args: [],
    );
  }

  /// `Swap blocked: the router address is not recognized. For your safety, this transaction was cancelled.`
  String get g_key_dex_untrusted_router {
    return Intl.message(
      'Swap blocked: the router address is not recognized. For your safety, this transaction was cancelled.',
      name: 'g_key_dex_untrusted_router',
      desc: '',
      args: [],
    );
  }

  /// `Connect Wallet`
  String get g_key_dapp_connect_title {
    return Intl.message(
      'Connect Wallet',
      name: 'g_key_dapp_connect_title',
      desc: '',
      args: [],
    );
  }

  /// `This site is requesting to view your wallet address and suggest transactions. It cannot move funds without your approval.`
  String get g_key_dapp_connect_desc {
    return Intl.message(
      'This site is requesting to view your wallet address and suggest transactions. It cannot move funds without your approval.',
      name: 'g_key_dapp_connect_desc',
      desc: '',
      args: [],
    );
  }

  /// `Account`
  String get g_key_dapp_connect_account {
    return Intl.message(
      'Account',
      name: 'g_key_dapp_connect_account',
      desc: '',
      args: [],
    );
  }

  /// `Quote failed`
  String get g_key_dex_quote_failed {
    return Intl.message(
      'Quote failed',
      name: 'g_key_dex_quote_failed',
      desc: '',
      args: [],
    );
  }

  /// `Swap`
  String get g_key_dex_swap_btn {
    return Intl.message('Swap', name: 'g_key_dex_swap_btn', desc: '', args: []);
  }

  /// `Pending`
  String get g_key_dex_status_pending {
    return Intl.message(
      'Pending',
      name: 'g_key_dex_status_pending',
      desc: '',
      args: [],
    );
  }

  /// `Confirmed`
  String get g_key_dex_status_confirmed {
    return Intl.message(
      'Confirmed',
      name: 'g_key_dex_status_confirmed',
      desc: '',
      args: [],
    );
  }

  /// `Failed`
  String get g_key_dex_status_failed {
    return Intl.message(
      'Failed',
      name: 'g_key_dex_status_failed',
      desc: '',
      args: [],
    );
  }

  /// `Quoted`
  String get g_key_dex_status_quoted {
    return Intl.message(
      'Quoted',
      name: 'g_key_dex_status_quoted',
      desc: '',
      args: [],
    );
  }

  /// `Cannot send to your own address`
  String get g_key_ens_self_transfer {
    return Intl.message(
      'Cannot send to your own address',
      name: 'g_key_ens_self_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Address copied`
  String get g_key_ens_copy_address {
    return Intl.message(
      'Address copied',
      name: 'g_key_ens_copy_address',
      desc: '',
      args: [],
    );
  }

  /// `Security Warning`
  String get g_phishing_warning_title {
    return Intl.message(
      'Security Warning',
      name: 'g_phishing_warning_title',
      desc: '',
      args: [],
    );
  }

  /// `This website has been identified as potentially malicious. It may be attempting to steal your crypto assets or private keys.`
  String get g_phishing_warning_body {
    return Intl.message(
      'This website has been identified as potentially malicious. It may be attempting to steal your crypto assets or private keys.',
      name: 'g_phishing_warning_body',
      desc: '',
      args: [],
    );
  }

  /// `Suspicious URL:`
  String get g_phishing_warning_url_label {
    return Intl.message(
      'Suspicious URL:',
      name: 'g_phishing_warning_url_label',
      desc: '',
      args: [],
    );
  }

  /// `Go Back (Safe)`
  String get g_phishing_go_back {
    return Intl.message(
      'Go Back (Safe)',
      name: 'g_phishing_go_back',
      desc: '',
      args: [],
    );
  }

  /// `Proceed Anyway`
  String get g_phishing_proceed_anyway {
    return Intl.message(
      'Proceed Anyway',
      name: 'g_phishing_proceed_anyway',
      desc: '',
      args: [],
    );
  }

  /// `Safe`
  String get g_tx_risk_safe {
    return Intl.message('Safe', name: 'g_tx_risk_safe', desc: '', args: []);
  }

  /// `Caution`
  String get g_tx_risk_caution {
    return Intl.message(
      'Caution',
      name: 'g_tx_risk_caution',
      desc: '',
      args: [],
    );
  }

  /// `High Risk`
  String get g_tx_risk_danger {
    return Intl.message(
      'High Risk',
      name: 'g_tx_risk_danger',
      desc: '',
      args: [],
    );
  }

  /// `Connection lost. Please reconnect.`
  String get g_wc_connection_lost {
    return Intl.message(
      'Connection lost. Please reconnect.',
      name: 'g_wc_connection_lost',
      desc: '',
      args: [],
    );
  }

  /// `DApp has disconnected`
  String get g_wc_dapp_disconnected {
    return Intl.message(
      'DApp has disconnected',
      name: 'g_wc_dapp_disconnected',
      desc: '',
      args: [],
    );
  }

  /// `Session has expired`
  String get g_wc_session_expired {
    return Intl.message(
      'Session has expired',
      name: 'g_wc_session_expired',
      desc: '',
      args: [],
    );
  }

  /// `Connection request timed out`
  String get g_wc_proposal_timeout {
    return Intl.message(
      'Connection request timed out',
      name: 'g_wc_proposal_timeout',
      desc: '',
      args: [],
    );
  }

  /// `Connected DApps`
  String get g_wc_sessions {
    return Intl.message(
      'Connected DApps',
      name: 'g_wc_sessions',
      desc: '',
      args: [],
    );
  }

  /// `No active connections`
  String get g_wc_no_sessions {
    return Intl.message(
      'No active connections',
      name: 'g_wc_no_sessions',
      desc: '',
      args: [],
    );
  }

  /// `Scan a QR code to connect to a DApp`
  String get g_wc_no_sessions_desc {
    return Intl.message(
      'Scan a QR code to connect to a DApp',
      name: 'g_wc_no_sessions_desc',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect from this DApp?`
  String get g_wc_disconnect_confirm {
    return Intl.message(
      'Disconnect from this DApp?',
      name: 'g_wc_disconnect_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect All`
  String get g_wc_disconnect_all {
    return Intl.message(
      'Disconnect All',
      name: 'g_wc_disconnect_all',
      desc: '',
      args: [],
    );
  }

  /// `Disconnect from all DApps?`
  String get g_wc_disconnect_all_confirm {
    return Intl.message(
      'Disconnect from all DApps?',
      name: 'g_wc_disconnect_all_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get g_mining_key_1 {
    return Intl.message('Home', name: 'g_mining_key_1', desc: '', args: []);
  }

  /// `Activities`
  String get g_mining_key_2 {
    return Intl.message(
      'Activities',
      name: 'g_mining_key_2',
      desc: '',
      args: [],
    );
  }

  /// `Today's Verification Time`
  String get g_mining_key_8 {
    return Intl.message(
      'Today\'s Verification Time',
      name: 'g_mining_key_8',
      desc: '',
      args: [],
    );
  }

  /// `Summary`
  String get g_mining_key_19 {
    return Intl.message('Summary', name: 'g_mining_key_19', desc: '', args: []);
  }

  /// `Total Value Mined`
  String get g_mining_key_20 {
    return Intl.message(
      'Total Value Mined',
      name: 'g_mining_key_20',
      desc: '',
      args: [],
    );
  }

  /// `Verification Since`
  String get g_mining_key_21 {
    return Intl.message(
      'Verification Since',
      name: 'g_mining_key_21',
      desc: '',
      args: [],
    );
  }

  /// `Verified Value`
  String get g_mining_key_24 {
    return Intl.message(
      'Verified Value',
      name: 'g_mining_key_24',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to skip?`
  String get g_mining_key_45 {
    return Intl.message(
      'Are you sure you want to skip?',
      name: 'g_mining_key_45',
      desc: '',
      args: [],
    );
  }

  /// `You will not receive any verification rewards until you choose 1 of the plans.`
  String get g_mining_key_46 {
    return Intl.message(
      'You will not receive any verification rewards until you choose 1 of the plans.',
      name: 'g_mining_key_46',
      desc: '',
      args: [],
    );
  }

  /// `Reward`
  String get g_mining_key_48 {
    return Intl.message('Reward', name: 'g_mining_key_48', desc: '', args: []);
  }

  /// `To unlock`
  String get g_mining_key_50 {
    return Intl.message(
      'To unlock',
      name: 'g_mining_key_50',
      desc: '',
      args: [],
    );
  }

  /// `Skip`
  String get g_mining_key_52 {
    return Intl.message('Skip', name: 'g_mining_key_52', desc: '', args: []);
  }

  /// `Past 7 Days`
  String get g_mining_key_58 {
    return Intl.message(
      'Past 7 Days',
      name: 'g_mining_key_58',
      desc: '',
      args: [],
    );
  }

  /// `Accumulated Rewards`
  String get g_mining_key_59 {
    return Intl.message(
      'Accumulated Rewards',
      name: 'g_mining_key_59',
      desc: '',
      args: [],
    );
  }

  /// `Rewards Received`
  String get g_mining_key_60 {
    return Intl.message(
      'Rewards Received',
      name: 'g_mining_key_60',
      desc: '',
      args: [],
    );
  }

  /// `Advanced`
  String get g_mining_key_61 {
    return Intl.message(
      'Advanced',
      name: 'g_mining_key_61',
      desc: '',
      args: [],
    );
  }

  /// `Pro`
  String get g_mining_key_63 {
    return Intl.message('Pro', name: 'g_mining_key_63', desc: '', args: []);
  }

  /// `FULL NODE`
  String get g_mining_key_64 {
    return Intl.message(
      'FULL NODE',
      name: 'g_mining_key_64',
      desc: '',
      args: [],
    );
  }

  /// `MINS/DAY`
  String get g_mining_key_65 {
    return Intl.message(
      'MINS/DAY',
      name: 'g_mining_key_65',
      desc: '',
      args: [],
    );
  }

  /// `Verification Settings`
  String get g_mining_key33 {
    return Intl.message(
      'Verification Settings',
      name: 'g_mining_key33',
      desc: '',
      args: [],
    );
  }

  /// `Background Verification Music`
  String get g_mining_key34 {
    return Intl.message(
      'Background Verification Music',
      name: 'g_mining_key34',
      desc: '',
      args: [],
    );
  }

  /// `Default`
  String get g_mining_key35 {
    return Intl.message('Default', name: 'g_mining_key35', desc: '', args: []);
  }

  /// `Mute`
  String get g_mining_key36 {
    return Intl.message('Mute', name: 'g_mining_key36', desc: '', args: []);
  }

  /// `When background verification is enabled, the music will play in the background. If the music stops, verification will also stop.`
  String get g_mining_key37 {
    return Intl.message(
      'When background verification is enabled, the music will play in the background. If the music stops, verification will also stop.',
      name: 'g_mining_key37',
      desc: '',
      args: [],
    );
  }

  /// `Your Tier`
  String get g_mining_key38 {
    return Intl.message(
      'Your Tier',
      name: 'g_mining_key38',
      desc: '',
      args: [],
    );
  }

  /// `Mineral`
  String get g_mining_key82 {
    return Intl.message('Mineral', name: 'g_mining_key82', desc: '', args: []);
  }

  /// `Node`
  String get g_mining_key83 {
    return Intl.message('Node', name: 'g_mining_key83', desc: '', args: []);
  }

  /// `Network`
  String get g_mining_key84 {
    return Intl.message('Network', name: 'g_mining_key84', desc: '', args: []);
  }

  /// `Switch between testnet and mainnet for cloud mining.`
  String get g_mining_key85 {
    return Intl.message(
      'Switch between testnet and mainnet for cloud mining.',
      name: 'g_mining_key85',
      desc: '',
      args: [],
    );
  }

  /// `Mining Interface`
  String get g_setting_mining_version {
    return Intl.message(
      'Mining Interface',
      name: 'g_setting_mining_version',
      desc: '',
      args: [],
    );
  }

  /// `Mining (V2)`
  String get g_setting_mining_v2_label {
    return Intl.message(
      'Mining (V2)',
      name: 'g_setting_mining_v2_label',
      desc: '',
      args: [],
    );
  }

  /// `Classic Mining (V1)`
  String get g_setting_mining_v1_label {
    return Intl.message(
      'Classic Mining (V1)',
      name: 'g_setting_mining_v1_label',
      desc: '',
      args: [],
    );
  }

  /// `Full Node Detail`
  String get g_mining_node_key1 {
    return Intl.message(
      'Full Node Detail',
      name: 'g_mining_node_key1',
      desc: '',
      args: [],
    );
  }

  /// `Node ID`
  String get g_mining_node_key2 {
    return Intl.message(
      'Node ID',
      name: 'g_mining_node_key2',
      desc: '',
      args: [],
    );
  }

  /// `WS Connected`
  String get g_mining_node_key3 {
    return Intl.message(
      'WS Connected',
      name: 'g_mining_node_key3',
      desc: '',
      args: [],
    );
  }

  /// `WS Disconnected`
  String get g_mining_node_key4 {
    return Intl.message(
      'WS Disconnected',
      name: 'g_mining_node_key4',
      desc: '',
      args: [],
    );
  }

  /// `WS Reconnecting`
  String get g_mining_node_key5 {
    return Intl.message(
      'WS Reconnecting',
      name: 'g_mining_node_key5',
      desc: '',
      args: [],
    );
  }

  /// `Expiry`
  String get g_mining_node_key6 {
    return Intl.message(
      'Expiry',
      name: 'g_mining_node_key6',
      desc: '',
      args: [],
    );
  }

  /// `UUID`
  String get g_key_uuid {
    return Intl.message('UUID', name: 'g_key_uuid', desc: '', args: []);
  }

  /// `Trending`
  String get g_market_trending {
    return Intl.message(
      'Trending',
      name: 'g_market_trending',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get g_market_search {
    return Intl.message('Search', name: 'g_market_search', desc: '', args: []);
  }

  /// `Watchlist`
  String get g_market_watchlist {
    return Intl.message(
      'Watchlist',
      name: 'g_market_watchlist',
      desc: '',
      args: [],
    );
  }

  /// `Search coins...`
  String get g_market_search_hint {
    return Intl.message(
      'Search coins...',
      name: 'g_market_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `No results`
  String get g_market_no_results {
    return Intl.message(
      'No results',
      name: 'g_market_no_results',
      desc: '',
      args: [],
    );
  }

  /// `No watchlist yet`
  String get g_market_empty_watchlist {
    return Intl.message(
      'No watchlist yet',
      name: 'g_market_empty_watchlist',
      desc: '',
      args: [],
    );
  }

  /// `Remove`
  String get g_alert_remove {
    return Intl.message('Remove', name: 'g_alert_remove', desc: '', args: []);
  }

  /// `Alert me when price`
  String get g_alert_direction {
    return Intl.message(
      'Alert me when price',
      name: 'g_alert_direction',
      desc: '',
      args: [],
    );
  }

  /// `Goes Above ↑`
  String get g_alert_above {
    return Intl.message(
      'Goes Above ↑',
      name: 'g_alert_above',
      desc: '',
      args: [],
    );
  }

  /// `Drops Below ↓`
  String get g_alert_below {
    return Intl.message(
      'Drops Below ↓',
      name: 'g_alert_below',
      desc: '',
      args: [],
    );
  }

  /// `Target price (USD)`
  String get g_alert_target_price {
    return Intl.message(
      'Target price (USD)',
      name: 'g_alert_target_price',
      desc: '',
      args: [],
    );
  }

  /// `Enable this alert`
  String get g_alert_enable {
    return Intl.message(
      'Enable this alert',
      name: 'g_alert_enable',
      desc: '',
      args: [],
    );
  }

  /// `Set Alert`
  String get g_alert_set {
    return Intl.message('Set Alert', name: 'g_alert_set', desc: '', args: []);
  }

  /// `Update Alert`
  String get g_alert_update {
    return Intl.message(
      'Update Alert',
      name: 'g_alert_update',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid price greater than 0`
  String get g_alert_invalid_price {
    return Intl.message(
      'Please enter a valid price greater than 0',
      name: 'g_alert_invalid_price',
      desc: '',
      args: [],
    );
  }

  /// `Current price: ${price}`
  String g_alert_current_price(String price) {
    return Intl.message(
      'Current price: \$$price',
      name: 'g_alert_current_price',
      desc: '',
      args: [price],
    );
  }

  /// `Price Alert · {symbol}`
  String g_alert_title(String symbol) {
    return Intl.message(
      'Price Alert · $symbol',
      name: 'g_alert_title',
      desc: '',
      args: [symbol],
    );
  }

  /// `Resend in {s}s`
  String g_email_resend_countdown(int s) {
    return Intl.message(
      'Resend in ${s}s',
      name: 'g_email_resend_countdown',
      desc: '',
      args: [s],
    );
  }

  /// `Resend code`
  String get g_email_resend {
    return Intl.message(
      'Resend code',
      name: 'g_email_resend',
      desc: '',
      args: [],
    );
  }

  /// `Portfolio`
  String get g_portfolio_title {
    return Intl.message(
      'Portfolio',
      name: 'g_portfolio_title',
      desc: '',
      args: [],
    );
  }

  /// `No assets found`
  String get g_portfolio_no_assets {
    return Intl.message(
      'No assets found',
      name: 'g_portfolio_no_assets',
      desc: '',
      args: [],
    );
  }

  /// `Total Value`
  String get g_portfolio_total {
    return Intl.message(
      'Total Value',
      name: 'g_portfolio_total',
      desc: '',
      args: [],
    );
  }

  /// `24h Change`
  String get g_portfolio_24h {
    return Intl.message(
      '24h Change',
      name: 'g_portfolio_24h',
      desc: '',
      args: [],
    );
  }

  /// `Asset Allocation`
  String get g_portfolio_allocation {
    return Intl.message(
      'Asset Allocation',
      name: 'g_portfolio_allocation',
      desc: '',
      args: [],
    );
  }

  /// `Others`
  String get g_portfolio_others {
    return Intl.message(
      'Others',
      name: 'g_portfolio_others',
      desc: '',
      args: [],
    );
  }

  /// `24h Movers`
  String get g_portfolio_movers {
    return Intl.message(
      '24h Movers',
      name: 'g_portfolio_movers',
      desc: '',
      args: [],
    );
  }

  /// `Top Gainers`
  String get g_portfolio_gainers {
    return Intl.message(
      'Top Gainers',
      name: 'g_portfolio_gainers',
      desc: '',
      args: [],
    );
  }

  /// `Accent Color`
  String get g_theme_accent_color {
    return Intl.message(
      'Accent Color',
      name: 'g_theme_accent_color',
      desc: '',
      args: [],
    );
  }

  /// `Reset to default`
  String get g_theme_accent_reset {
    return Intl.message(
      'Reset to default',
      name: 'g_theme_accent_reset',
      desc: '',
      args: [],
    );
  }

  /// `Style`
  String get g_theme_style {
    return Intl.message('Style', name: 'g_theme_style', desc: '', args: []);
  }

  /// `Custom`
  String get g_theme_style_custom {
    return Intl.message(
      'Custom',
      name: 'g_theme_style_custom',
      desc: '',
      args: [],
    );
  }

  /// `Appearance`
  String get g_theme_mode {
    return Intl.message('Appearance', name: 'g_theme_mode', desc: '', args: []);
  }

  /// `Invite Code`
  String get g_referral_invite_code {
    return Intl.message(
      'Invite Code',
      name: 'g_referral_invite_code',
      desc: '',
      args: [],
    );
  }

  /// `Invited`
  String get g_referral_invited {
    return Intl.message(
      'Invited',
      name: 'g_referral_invited',
      desc: '',
      args: [],
    );
  }

  /// `Downloaded`
  String get g_referral_downloaded {
    return Intl.message(
      'Downloaded',
      name: 'g_referral_downloaded',
      desc: '',
      args: [],
    );
  }

  /// `Mining Nodes`
  String get g_referral_mining {
    return Intl.message(
      'Mining Nodes',
      name: 'g_referral_mining',
      desc: '',
      args: [],
    );
  }

  /// `Reward (N)`
  String get g_referral_reward {
    return Intl.message(
      'Reward (N)',
      name: 'g_referral_reward',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get g_portfolio_pie_total {
    return Intl.message(
      'Total',
      name: 'g_portfolio_pie_total',
      desc: '',
      args: [],
    );
  }

  /// `Top Losers`
  String get g_portfolio_losers {
    return Intl.message(
      'Top Losers',
      name: 'g_portfolio_losers',
      desc: '',
      args: [],
    );
  }

  /// `All Holdings`
  String get g_portfolio_all_holdings {
    return Intl.message(
      'All Holdings',
      name: 'g_portfolio_all_holdings',
      desc: '',
      args: [],
    );
  }

  /// `Later`
  String get g_version_later {
    return Intl.message('Later', name: 'g_version_later', desc: '', args: []);
  }

  /// `Memo / Note (optional)`
  String get g_key_send_memo_label {
    return Intl.message(
      'Memo / Note (optional)',
      name: 'g_key_send_memo_label',
      desc: '',
      args: [],
    );
  }

  /// `Memo / Note`
  String get g_key_send_memo_hint {
    return Intl.message(
      'Memo / Note',
      name: 'g_key_send_memo_hint',
      desc: '',
      args: [],
    );
  }

  /// `This chain does not support transfers yet, stay tuned`
  String get g_key_chain_transfer_not_supported {
    return Intl.message(
      'This chain does not support transfers yet, stay tuned',
      name: 'g_key_chain_transfer_not_supported',
      desc: '',
      args: [],
    );
  }

  /// `NFT Gallery`
  String get g_key_nft_gallery {
    return Intl.message(
      'NFT Gallery',
      name: 'g_key_nft_gallery',
      desc: '',
      args: [],
    );
  }

  /// `No NFTs found`
  String get g_key_nft_no_items {
    return Intl.message(
      'No NFTs found',
      name: 'g_key_nft_no_items',
      desc: '',
      args: [],
    );
  }

  /// `Send NFT`
  String get g_key_nft_send {
    return Intl.message('Send NFT', name: 'g_key_nft_send', desc: '', args: []);
  }

  /// `Burn NFT`
  String get g_key_nft_burn_title {
    return Intl.message(
      'Burn NFT',
      name: 'g_key_nft_burn_title',
      desc: '',
      args: [],
    );
  }

  /// `This action is irreversible. The NFT will be sent to the burn address.`
  String get g_key_nft_burn_confirm {
    return Intl.message(
      'This action is irreversible. The NFT will be sent to the burn address.',
      name: 'g_key_nft_burn_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Token ID`
  String get g_key_nft_token_id {
    return Intl.message(
      'Token ID',
      name: 'g_key_nft_token_id',
      desc: '',
      args: [],
    );
  }

  /// `Type`
  String get g_key_nft_type {
    return Intl.message('Type', name: 'g_key_nft_type', desc: '', args: []);
  }

  /// `Balance`
  String get g_key_nft_balance {
    return Intl.message(
      'Balance',
      name: 'g_key_nft_balance',
      desc: '',
      args: [],
    );
  }

  /// `Contract`
  String get g_key_nft_contract {
    return Intl.message(
      'Contract',
      name: 'g_key_nft_contract',
      desc: '',
      args: [],
    );
  }

  /// `Solana NFT transfers are coming soon`
  String get g_key_nft_send_sol_unsupported {
    return Intl.message(
      'Solana NFT transfers are coming soon',
      name: 'g_key_nft_send_sol_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `No explorer link available`
  String get g_key_nft_no_url {
    return Intl.message(
      'No explorer link available',
      name: 'g_key_nft_no_url',
      desc: '',
      args: [],
    );
  }

  /// `Quantity`
  String get g_key_nft_quantity {
    return Intl.message(
      'Quantity',
      name: 'g_key_nft_quantity',
      desc: '',
      args: [],
    );
  }

  /// `Invalid wallet address`
  String get g_key_nft_address_invalid {
    return Intl.message(
      'Invalid wallet address',
      name: 'g_key_nft_address_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load NFTs. Tap to retry.`
  String get g_key_nft_error_retry {
    return Intl.message(
      'Failed to load NFTs. Tap to retry.',
      name: 'g_key_nft_error_retry',
      desc: '',
      args: [],
    );
  }

  /// `Search by name or collection`
  String get g_key_nft_search_hint {
    return Intl.message(
      'Search by name or collection',
      name: 'g_key_nft_search_hint',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get g_key_nft_filter_all {
    return Intl.message(
      'All',
      name: 'g_key_nft_filter_all',
      desc: '',
      args: [],
    );
  }

  /// `Video`
  String get g_key_nft_filter_video {
    return Intl.message(
      'Video',
      name: 'g_key_nft_filter_video',
      desc: '',
      args: [],
    );
  }

  /// `Floor`
  String get g_key_nft_floor_price {
    return Intl.message(
      'Floor',
      name: 'g_key_nft_floor_price',
      desc: '',
      args: [],
    );
  }

  /// `Collection`
  String get g_key_nft_collection {
    return Intl.message(
      'Collection',
      name: 'g_key_nft_collection',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get g_key_nft_description {
    return Intl.message(
      'Description',
      name: 'g_key_nft_description',
      desc: '',
      args: [],
    );
  }

  /// `Ordinals`
  String get g_key_nft_ordinals {
    return Intl.message(
      'Ordinals',
      name: 'g_key_nft_ordinals',
      desc: '',
      args: [],
    );
  }

  /// `Inscription #`
  String get g_key_nft_inscription {
    return Intl.message(
      'Inscription #',
      name: 'g_key_nft_inscription',
      desc: '',
      args: [],
    );
  }

  /// `Video playback not supported`
  String get g_key_nft_no_video_support {
    return Intl.message(
      'Video playback not supported',
      name: 'g_key_nft_no_video_support',
      desc: '',
      args: [],
    );
  }

  /// `Ordinals transfers are not yet supported`
  String get g_key_nft_ordinals_unsupported {
    return Intl.message(
      'Ordinals transfers are not yet supported',
      name: 'g_key_nft_ordinals_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Simulating transaction…`
  String get g_key_sim_simulating {
    return Intl.message(
      'Simulating transaction…',
      name: 'g_key_sim_simulating',
      desc: '',
      args: [],
    );
  }

  /// `Transaction simulation passed`
  String get g_key_sim_success {
    return Intl.message(
      'Transaction simulation passed',
      name: 'g_key_sim_success',
      desc: '',
      args: [],
    );
  }

  /// `Transaction will likely fail`
  String get g_key_sim_reverted {
    return Intl.message(
      'Transaction will likely fail',
      name: 'g_key_sim_reverted',
      desc: '',
      args: [],
    );
  }

  /// `Reason: {reason}`
  String g_key_sim_reverted_reason(String reason) {
    return Intl.message(
      'Reason: $reason',
      name: 'g_key_sim_reverted_reason',
      desc: '',
      args: [reason],
    );
  }

  /// `Simulation unavailable for this network`
  String get g_key_sim_unavailable {
    return Intl.message(
      'Simulation unavailable for this network',
      name: 'g_key_sim_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Est. gas: ~{value} units`
  String g_key_sim_gas_estimate(String value) {
    return Intl.message(
      'Est. gas: ~$value units',
      name: 'g_key_sim_gas_estimate',
      desc: '',
      args: [value],
    );
  }

  /// `Min. Received`
  String get g_key_dex_min_received {
    return Intl.message(
      'Min. Received',
      name: 'g_key_dex_min_received',
      desc: '',
      args: [],
    );
  }

  /// `Max Slippage`
  String get g_key_dex_slippage_label {
    return Intl.message(
      'Max Slippage',
      name: 'g_key_dex_slippage_label',
      desc: '',
      args: [],
    );
  }

  /// `Quote expires in {secs}s`
  String g_key_dex_quote_expires(String secs) {
    return Intl.message(
      'Quote expires in ${secs}s',
      name: 'g_key_dex_quote_expires',
      desc: '',
      args: [secs],
    );
  }

  /// `High price impact ({impact})! Proceed with caution.`
  String g_key_dex_price_impact_high(String impact) {
    return Intl.message(
      'High price impact ($impact)! Proceed with caution.',
      name: 'g_key_dex_price_impact_high',
      desc: '',
      args: [impact],
    );
  }

  /// `Approve {token} to continue`
  String g_key_dex_approve_required(String token) {
    return Intl.message(
      'Approve $token to continue',
      name: 'g_key_dex_approve_required',
      desc: '',
      args: [token],
    );
  }

  /// `Approving…`
  String get g_key_dex_approving {
    return Intl.message(
      'Approving…',
      name: 'g_key_dex_approving',
      desc: '',
      args: [],
    );
  }

  /// `Approved! Tap Swap to continue.`
  String get g_key_dex_approval_success {
    return Intl.message(
      'Approved! Tap Swap to continue.',
      name: 'g_key_dex_approval_success',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited`
  String get g_key_dex_approve_unlimited {
    return Intl.message(
      'Unlimited',
      name: 'g_key_dex_approve_unlimited',
      desc: '',
      args: [],
    );
  }

  /// `Exact Amount`
  String get g_key_dex_approve_exact {
    return Intl.message(
      'Exact Amount',
      name: 'g_key_dex_approve_exact',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited approval: the router can spend this token any time. Standard practice, but carries risk if the contract is compromised.`
  String get g_key_dex_approve_unlimited_info {
    return Intl.message(
      'Unlimited approval: the router can spend this token any time. Standard practice, but carries risk if the contract is compromised.',
      name: 'g_key_dex_approve_unlimited_info',
      desc: '',
      args: [],
    );
  }

  /// `Price Chart`
  String get g_key_dex_price_chart {
    return Intl.message(
      'Price Chart',
      name: 'g_key_dex_price_chart',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 new token detected} other{{count} new tokens detected}} — tap to review`
  String g_key_token_discovery_banner(int count) {
    return Intl.message(
      '${Intl.plural(count, one: '1 new token detected', other: '$count new tokens detected')} — tap to review',
      name: 'g_key_token_discovery_banner',
      desc: '',
      args: [count],
    );
  }

  /// `Discovered Tokens`
  String get g_key_token_discovery_title {
    return Intl.message(
      'Discovered Tokens',
      name: 'g_key_token_discovery_title',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get g_key_token_discovery_add {
    return Intl.message(
      'Add',
      name: 'g_key_token_discovery_add',
      desc: '',
      args: [],
    );
  }

  /// `Add ({count})`
  String g_key_token_discovery_add_selected(int count) {
    return Intl.message(
      'Add ($count)',
      name: 'g_key_token_discovery_add_selected',
      desc: '',
      args: [count],
    );
  }

  /// `Select all`
  String get g_key_token_discovery_select_all {
    return Intl.message(
      'Select all',
      name: 'g_key_token_discovery_select_all',
      desc: '',
      args: [],
    );
  }

  /// `Deselect all`
  String get g_key_token_discovery_deselect_all {
    return Intl.message(
      'Deselect all',
      name: 'g_key_token_discovery_deselect_all',
      desc: '',
      args: [],
    );
  }

  /// `Ignore`
  String get g_key_token_discovery_ignore {
    return Intl.message(
      'Ignore',
      name: 'g_key_token_discovery_ignore',
      desc: '',
      args: [],
    );
  }

  /// `Token added`
  String get g_key_token_discovery_added {
    return Intl.message(
      'Token added',
      name: 'g_key_token_discovery_added',
      desc: '',
      args: [],
    );
  }

  /// `No new tokens found`
  String get g_key_token_discovery_empty {
    return Intl.message(
      'No new tokens found',
      name: 'g_key_token_discovery_empty',
      desc: '',
      args: [],
    );
  }

  /// `Manage Chains`
  String get g_key_manage_chains {
    return Intl.message(
      'Manage Chains',
      name: 'g_key_manage_chains',
      desc: '',
      args: [],
    );
  }

  /// `Device Security Warning`
  String get g_key_device_security_warning_title {
    return Intl.message(
      'Device Security Warning',
      name: 'g_key_device_security_warning_title',
      desc: '',
      args: [],
    );
  }

  /// `This device appears to be rooted or jailbroken. Using a wallet on a compromised device increases the risk of key theft and unauthorized access. Proceed with caution.`
  String get g_key_device_security_warning_message {
    return Intl.message(
      'This device appears to be rooted or jailbroken. Using a wallet on a compromised device increases the risk of key theft and unauthorized access. Proceed with caution.',
      name: 'g_key_device_security_warning_message',
      desc: '',
      args: [],
    );
  }

  /// `Watch Wallet`
  String get g_key_watch_wallet {
    return Intl.message(
      'Watch Wallet',
      name: 'g_key_watch_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Track any EVM address without private key`
  String get g_key_watch_wallet_desc {
    return Intl.message(
      'Track any EVM address without private key',
      name: 'g_key_watch_wallet_desc',
      desc: '',
      args: [],
    );
  }

  /// `Enter Ethereum address (0x...)`
  String get g_key_watch_address_hint {
    return Intl.message(
      'Enter Ethereum address (0x...)',
      name: 'g_key_watch_address_hint',
      desc: '',
      args: [],
    );
  }

  /// `Watch-only wallet cannot send or sign transactions`
  String get g_key_watch_only_cant_send {
    return Intl.message(
      'Watch-only wallet cannot send or sign transactions',
      name: 'g_key_watch_only_cant_send',
      desc: '',
      args: [],
    );
  }

  /// `Checking contract security...`
  String get g_key_security_goplus_checking {
    return Intl.message(
      'Checking contract security...',
      name: 'g_key_security_goplus_checking',
      desc: '',
      args: [],
    );
  }

  /// `Contract Verified Safe`
  String get g_key_security_goplus_safe {
    return Intl.message(
      'Contract Verified Safe',
      name: 'g_key_security_goplus_safe',
      desc: '',
      args: [],
    );
  }

  /// `Use Caution`
  String get g_key_security_goplus_caution {
    return Intl.message(
      'Use Caution',
      name: 'g_key_security_goplus_caution',
      desc: '',
      args: [],
    );
  }

  /// `High Risk Detected`
  String get g_key_security_goplus_danger {
    return Intl.message(
      'High Risk Detected',
      name: 'g_key_security_goplus_danger',
      desc: '',
      args: [],
    );
  }

  /// `GoPlus`
  String get g_key_security_goplus_powered_by {
    return Intl.message(
      'GoPlus',
      name: 'g_key_security_goplus_powered_by',
      desc: '',
      args: [],
    );
  }

  /// `News`
  String get g_market_news {
    return Intl.message('News', name: 'g_market_news', desc: '', args: []);
  }

  /// `No news available`
  String get g_news_empty {
    return Intl.message(
      'No news available',
      name: 'g_news_empty',
      desc: '',
      args: [],
    );
  }

  /// `Record holding`
  String get g_pnl_add_trade {
    return Intl.message(
      'Record holding',
      name: 'g_pnl_add_trade',
      desc: '',
      args: [],
    );
  }

  /// `Quantity`
  String get g_pnl_quantity {
    return Intl.message('Quantity', name: 'g_pnl_quantity', desc: '', args: []);
  }

  /// `Buy Price (USD)`
  String get g_pnl_buy_price_usd {
    return Intl.message(
      'Buy Price (USD)',
      name: 'g_pnl_buy_price_usd',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get g_pnl_save {
    return Intl.message('Save', name: 'g_pnl_save', desc: '', args: []);
  }

  /// `Cost Basis`
  String get g_pnl_cost_basis {
    return Intl.message(
      'Cost Basis',
      name: 'g_pnl_cost_basis',
      desc: '',
      args: [],
    );
  }

  /// `Avg Cost`
  String get g_pnl_avg_cost {
    return Intl.message('Avg Cost', name: 'g_pnl_avg_cost', desc: '', args: []);
  }

  /// `Unrealized P&L`
  String get g_pnl_unrealized {
    return Intl.message(
      'Unrealized P&L',
      name: 'g_pnl_unrealized',
      desc: '',
      args: [],
    );
  }

  /// `Verified`
  String get g_dapp_security_verified {
    return Intl.message(
      'Verified',
      name: 'g_dapp_security_verified',
      desc: '',
      args: [],
    );
  }

  /// `Safe`
  String get g_dapp_security_safe {
    return Intl.message(
      'Safe',
      name: 'g_dapp_security_safe',
      desc: '',
      args: [],
    );
  }

  /// `Caution`
  String get g_dapp_security_caution {
    return Intl.message(
      'Caution',
      name: 'g_dapp_security_caution',
      desc: '',
      args: [],
    );
  }

  /// `Blocked`
  String get g_dapp_security_blocked {
    return Intl.message(
      'Blocked',
      name: 'g_dapp_security_blocked',
      desc: '',
      args: [],
    );
  }

  /// `Validator inactivity score is high. Check your node status to avoid penalties.`
  String get g_mining_inactivity_warning {
    return Intl.message(
      'Validator inactivity score is high. Check your node status to avoid penalties.',
      name: 'g_mining_inactivity_warning',
      desc: '',
      args: [],
    );
  }

  /// `High 24H`
  String get g_market_high_24h {
    return Intl.message(
      'High 24H',
      name: 'g_market_high_24h',
      desc: '',
      args: [],
    );
  }

  /// `Low 24H`
  String get g_market_low_24h {
    return Intl.message(
      'Low 24H',
      name: 'g_market_low_24h',
      desc: '',
      args: [],
    );
  }

  /// `FDV`
  String get g_market_fdv {
    return Intl.message('FDV', name: 'g_market_fdv', desc: '', args: []);
  }

  /// `Rank`
  String get g_market_rank {
    return Intl.message('Rank', name: 'g_market_rank', desc: '', args: []);
  }

  /// `ATH`
  String get g_market_ath {
    return Intl.message('ATH', name: 'g_market_ath', desc: '', args: []);
  }

  /// `ATL`
  String get g_market_atl {
    return Intl.message('ATL', name: 'g_market_atl', desc: '', args: []);
  }

  /// `Liquidity Score`
  String get g_market_liquidity_score {
    return Intl.message(
      'Liquidity Score',
      name: 'g_market_liquidity_score',
      desc: '',
      args: [],
    );
  }

  /// `7D Change`
  String get g_market_7d_change {
    return Intl.message(
      '7D Change',
      name: 'g_market_7d_change',
      desc: '',
      args: [],
    );
  }

  /// `30D Change`
  String get g_market_30d_change {
    return Intl.message(
      '30D Change',
      name: 'g_market_30d_change',
      desc: '',
      args: [],
    );
  }

  /// `Market Depth`
  String get g_market_depth {
    return Intl.message(
      'Market Depth',
      name: 'g_market_depth',
      desc: '',
      args: [],
    );
  }

  /// `No chart data`
  String get g_market_no_chart {
    return Intl.message(
      'No chart data',
      name: 'g_market_no_chart',
      desc: '',
      args: [],
    );
  }

  /// `Background Delivery May Be Limited`
  String get push_bg_delivery_dialog_title {
    return Intl.message(
      'Background Delivery May Be Limited',
      name: 'push_bg_delivery_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `This device restricts background apps, so you may miss chat messages and transfer alerts when the app is in the background or closed.\n\nTap "Go to Settings" to allow background activity, then enable Autostart for this app.`
  String get push_bg_delivery_dialog_content {
    return Intl.message(
      'This device restricts background apps, so you may miss chat messages and transfer alerts when the app is in the background or closed.\n\nTap "Go to Settings" to allow background activity, then enable Autostart for this app.',
      name: 'push_bg_delivery_dialog_content',
      desc: '',
      args: [],
    );
  }

  /// `Notifications Disabled`
  String get push_permission_dialog_title {
    return Intl.message(
      'Notifications Disabled',
      name: 'push_permission_dialog_title',
      desc: '',
      args: [],
    );
  }

  /// `Push notifications are disabled. You may miss chat messages and transfer alerts.\n\nPlease enable notifications for this app in system settings.`
  String get push_permission_dialog_content {
    return Intl.message(
      'Push notifications are disabled. You may miss chat messages and transfer alerts.\n\nPlease enable notifications for this app in system settings.',
      name: 'push_permission_dialog_content',
      desc: '',
      args: [],
    );
  }

  /// `Don't remind me`
  String get push_permission_btn_dismiss {
    return Intl.message(
      'Don\'t remind me',
      name: 'push_permission_btn_dismiss',
      desc: '',
      args: [],
    );
  }

  /// `Later`
  String get push_permission_btn_later {
    return Intl.message(
      'Later',
      name: 'push_permission_btn_later',
      desc: '',
      args: [],
    );
  }

  /// `Go to Settings`
  String get push_permission_btn_settings {
    return Intl.message(
      'Go to Settings',
      name: 'push_permission_btn_settings',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get g_iap_title {
    return Intl.message('Buy', name: 'g_iap_title', desc: '', args: []);
  }

  /// `Restore Purchases`
  String get g_iap_restore {
    return Intl.message(
      'Restore Purchases',
      name: 'g_iap_restore',
      desc: '',
      args: [],
    );
  }

  /// `Restoring purchases…`
  String get g_iap_restoring {
    return Intl.message(
      'Restoring purchases…',
      name: 'g_iap_restoring',
      desc: '',
      args: [],
    );
  }

  /// `Restored: {productId}`
  String g_iap_restored(Object productId) {
    return Intl.message(
      'Restored: $productId',
      name: 'g_iap_restored',
      desc: '',
      args: [productId],
    );
  }

  /// `Purchase successful: {productId}`
  String g_iap_purchased(Object productId) {
    return Intl.message(
      'Purchase successful: $productId',
      name: 'g_iap_purchased',
      desc: '',
      args: [productId],
    );
  }

  /// `Purchase failed: {message}`
  String g_iap_failed(Object message) {
    return Intl.message(
      'Purchase failed: $message',
      name: 'g_iap_failed',
      desc: '',
      args: [message],
    );
  }

  /// `Cancelled`
  String get g_iap_cancelled {
    return Intl.message(
      'Cancelled',
      name: 'g_iap_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Store Unavailable`
  String get g_iap_store_unavailable {
    return Intl.message(
      'Store Unavailable',
      name: 'g_iap_store_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Check your network connection and try again`
  String get g_iap_check_network {
    return Intl.message(
      'Check your network connection and try again',
      name: 'g_iap_check_network',
      desc: '',
      args: [],
    );
  }

  /// `No products available`
  String get g_iap_no_products {
    return Intl.message(
      'No products available',
      name: 'g_iap_no_products',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get g_iap_retry {
    return Intl.message('Retry', name: 'g_iap_retry', desc: '', args: []);
  }

  /// `Start Prediction`
  String get g_pred_create_title {
    return Intl.message(
      'Start Prediction',
      name: 'g_pred_create_title',
      desc: '',
      args: [],
    );
  }

  /// `Prediction question, e.g. Who wins this round?`
  String get g_pred_q_hint {
    return Intl.message(
      'Prediction question, e.g. Who wins this round?',
      name: 'g_pred_q_hint',
      desc: '',
      args: [],
    );
  }

  /// `Outcomes`
  String get g_pred_outcomes {
    return Intl.message(
      'Outcomes',
      name: 'g_pred_outcomes',
      desc: '',
      args: [],
    );
  }

  /// `Outcome {n}`
  String g_pred_outcome_n(Object n) {
    return Intl.message(
      'Outcome $n',
      name: 'g_pred_outcome_n',
      desc: '',
      args: [n],
    );
  }

  /// `Add outcome`
  String get g_pred_add_outcome {
    return Intl.message(
      'Add outcome',
      name: 'g_pred_add_outcome',
      desc: '',
      args: [],
    );
  }

  /// `Deadline`
  String get g_pred_deadline {
    return Intl.message(
      'Deadline',
      name: 'g_pred_deadline',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited (manual close)`
  String get g_pred_unlimited {
    return Intl.message(
      'Unlimited (manual close)',
      name: 'g_pred_unlimited',
      desc: '',
      args: [],
    );
  }

  /// `{n} min`
  String g_pred_minutes(Object n) {
    return Intl.message('$n min', name: 'g_pred_minutes', desc: '', args: [n]);
  }

  /// `Creating…`
  String get g_pred_creating {
    return Intl.message(
      'Creating…',
      name: 'g_pred_creating',
      desc: '',
      args: [],
    );
  }

  /// `Publish`
  String get g_pred_publish {
    return Intl.message('Publish', name: 'g_pred_publish', desc: '', args: []);
  }

  /// `Please enter a question`
  String get g_pred_err_question {
    return Intl.message(
      'Please enter a question',
      name: 'g_pred_err_question',
      desc: '',
      args: [],
    );
  }

  /// `At least two valid outcomes`
  String get g_pred_err_outcomes {
    return Intl.message(
      'At least two valid outcomes',
      name: 'g_pred_err_outcomes',
      desc: '',
      args: [],
    );
  }

  /// `Yes`
  String get g_pred_yes {
    return Intl.message('Yes', name: 'g_pred_yes', desc: '', args: []);
  }

  /// `No`
  String get g_pred_no {
    return Intl.message('No', name: 'g_pred_no', desc: '', args: []);
  }

  /// `Balance: {amount} {symbol}`
  String g_pred_balance(Object amount, Object symbol) {
    return Intl.message(
      'Balance: $amount $symbol',
      name: 'g_pred_balance',
      desc: '',
      args: [amount, symbol],
    );
  }

  /// `Amount ({symbol})`
  String g_pred_amount_input(Object symbol) {
    return Intl.message(
      'Amount ($symbol)',
      name: 'g_pred_amount_input',
      desc: '',
      args: [symbol],
    );
  }

  /// `Est. {shares} shares · avg {avg}% · after {after}%`
  String g_pred_quote_info(Object shares, Object avg, Object after) {
    return Intl.message(
      'Est. $shares shares · avg $avg% · after $after%',
      name: 'g_pred_quote_info',
      desc: '',
      args: [shares, avg, after],
    );
  }

  /// `Processing…`
  String get g_pred_processing {
    return Intl.message(
      'Processing…',
      name: 'g_pred_processing',
      desc: '',
      args: [],
    );
  }

  /// `Buy`
  String get g_pred_buy {
    return Intl.message('Buy', name: 'g_pred_buy', desc: '', args: []);
  }

  /// `Sell {n}`
  String g_pred_sell_n(Object n) {
    return Intl.message('Sell $n', name: 'g_pred_sell_n', desc: '', args: [n]);
  }

  /// `Closed, awaiting resolution`
  String get g_pred_closed_waiting {
    return Intl.message(
      'Closed, awaiting resolution',
      name: 'g_pred_closed_waiting',
      desc: '',
      args: [],
    );
  }

  /// `Resolved`
  String get g_pred_resolved {
    return Intl.message(
      'Resolved',
      name: 'g_pred_resolved',
      desc: '',
      args: [],
    );
  }

  /// `Pick the winning outcome to settle (funds paid by result)`
  String get g_pred_pick_winner {
    return Intl.message(
      'Pick the winning outcome to settle (funds paid by result)',
      name: 'g_pred_pick_winner',
      desc: '',
      args: [],
    );
  }

  /// `{label} wins ({pct}%)`
  String g_pred_outcome_win(Object label, Object pct) {
    return Intl.message(
      '$label wins ($pct%)',
      name: 'g_pred_outcome_win',
      desc: '',
      args: [label, pct],
    );
  }

  /// `Result: {label}`
  String g_pred_result_label(Object label) {
    return Intl.message(
      'Result: $label',
      name: 'g_pred_result_label',
      desc: '',
      args: [label],
    );
  }

  /// `Close only`
  String get g_pred_close_only {
    return Intl.message(
      'Close only',
      name: 'g_pred_close_only',
      desc: '',
      args: [],
    );
  }

  /// `Cancel & refund`
  String get g_pred_cancel_refund {
    return Intl.message(
      'Cancel & refund',
      name: 'g_pred_cancel_refund',
      desc: '',
      args: [],
    );
  }

  /// `Confirm resolution`
  String get g_pred_confirm_resolve {
    return Intl.message(
      'Confirm resolution',
      name: 'g_pred_confirm_resolve',
      desc: '',
      args: [],
    );
  }

  /// `Declare “{label}” the winner and settle? This cannot be undone.`
  String g_pred_confirm_resolve_msg(Object label) {
    return Intl.message(
      'Declare “$label” the winner and settle? This cannot be undone.',
      name: 'g_pred_confirm_resolve_msg',
      desc: '',
      args: [label],
    );
  }

  /// `Follow`
  String get g_live_follow {
    return Intl.message('Follow', name: 'g_live_follow', desc: '', args: []);
  }

  /// `Follow coming soon`
  String get g_live_follow_wip {
    return Intl.message(
      'Follow coming soon',
      name: 'g_live_follow_wip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to enter room\n{message}`
  String g_live_enter_room_failed(Object message) {
    return Intl.message(
      'Failed to enter room\n$message',
      name: 'g_live_enter_room_failed',
      desc: '',
      args: [message],
    );
  }

  /// `Live stream has ended`
  String get g_live_ended {
    return Intl.message(
      'Live stream has ended',
      name: 'g_live_ended',
      desc: '',
      args: [],
    );
  }

  /// `HD Wallet · Mnemonic`
  String get g_wallet_group_hd {
    return Intl.message(
      'HD Wallet · Mnemonic',
      name: 'g_wallet_group_hd',
      desc: '',
      args: [],
    );
  }

  /// `Single-Chain · Imported`
  String get g_wallet_group_single {
    return Intl.message(
      'Single-Chain · Imported',
      name: 'g_wallet_group_single',
      desc: '',
      args: [],
    );
  }

  /// `(Optional)`
  String get g_xrp_optional {
    return Intl.message(
      '(Optional)',
      name: 'g_xrp_optional',
      desc: '',
      args: [],
    );
  }

  /// `Usually required when sending to an exchange`
  String get g_xrp_dest_tag_hint {
    return Intl.message(
      'Usually required when sending to an exchange',
      name: 'g_xrp_dest_tag_hint',
      desc: '',
      args: [],
    );
  }

  /// `Invalid outcome`
  String get g_pred_err_invalid_outcome {
    return Intl.message(
      'Invalid outcome',
      name: 'g_pred_err_invalid_outcome',
      desc: '',
      args: [],
    );
  }

  /// `Market closed, trading unavailable`
  String get g_pred_err_market_closed {
    return Intl.message(
      'Market closed, trading unavailable',
      name: 'g_pred_err_market_closed',
      desc: '',
      args: [],
    );
  }

  /// `Amount must be greater than 0`
  String get g_pred_err_amount_low {
    return Intl.message(
      'Amount must be greater than 0',
      name: 'g_pred_err_amount_low',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient balance`
  String get g_pred_err_insufficient_balance {
    return Intl.message(
      'Insufficient balance',
      name: 'g_pred_err_insufficient_balance',
      desc: '',
      args: [],
    );
  }

  /// `Slippage exceeded, please retry`
  String get g_pred_err_slippage {
    return Intl.message(
      'Slippage exceeded, please retry',
      name: 'g_pred_err_slippage',
      desc: '',
      args: [],
    );
  }

  /// `Insufficient shares`
  String get g_pred_err_insufficient_shares {
    return Intl.message(
      'Insufficient shares',
      name: 'g_pred_err_insufficient_shares',
      desc: '',
      args: [],
    );
  }

  /// `Market not resolved, cannot redeem`
  String get g_pred_err_not_resolved {
    return Intl.message(
      'Market not resolved, cannot redeem',
      name: 'g_pred_err_not_resolved',
      desc: '',
      args: [],
    );
  }

  /// `Market not found`
  String get g_pred_err_market_not_found {
    return Intl.message(
      'Market not found',
      name: 'g_pred_err_market_not_found',
      desc: '',
      args: [],
    );
  }

  /// `Market already settled, action not allowed`
  String get g_pred_err_invalid_state {
    return Intl.message(
      'Market already settled, action not allowed',
      name: 'g_pred_err_invalid_state',
      desc: '',
      args: [],
    );
  }

  /// `Only the host who created this market can do this`
  String get g_pred_err_not_resolver {
    return Intl.message(
      'Only the host who created this market can do this',
      name: 'g_pred_err_not_resolver',
      desc: '',
      args: [],
    );
  }

  /// `Redeem failed: {reason}`
  String g_pred_redeem_failed(Object reason) {
    return Intl.message(
      'Redeem failed: $reason',
      name: 'g_pred_redeem_failed',
      desc: '',
      args: [reason],
    );
  }

  /// `Stablecoin Earn`
  String get g_key_earn_stablecoin_title {
    return Intl.message(
      'Stablecoin Earn',
      name: 'g_key_earn_stablecoin_title',
      desc: '',
      args: [],
    );
  }

  /// `Earn daily yield on USDC / USDT / DAI`
  String get g_key_earn_stablecoin_desc {
    return Intl.message(
      'Earn daily yield on USDC / USDT / DAI',
      name: 'g_key_earn_stablecoin_desc',
      desc: '',
      args: [],
    );
  }

  /// `Deposit`
  String get g_key_earn_stablecoin_deposit {
    return Intl.message(
      'Deposit',
      name: 'g_key_earn_stablecoin_deposit',
      desc: '',
      args: [],
    );
  }

  /// `No stablecoin markets available right now`
  String get g_key_earn_stablecoin_empty {
    return Intl.message(
      'No stablecoin markets available right now',
      name: 'g_key_earn_stablecoin_empty',
      desc: '',
      args: [],
    );
  }

  /// `Best APY`
  String get g_key_earn_best_apy {
    return Intl.message(
      'Best APY',
      name: 'g_key_earn_best_apy',
      desc: '',
      args: [],
    );
  }

  /// `Hide spam`
  String get g_key_nft_hide_spam {
    return Intl.message(
      'Hide spam',
      name: 'g_key_nft_hide_spam',
      desc: '',
      args: [],
    );
  }

  /// `Others`
  String get g_key_nft_uncategorized {
    return Intl.message(
      'Others',
      name: 'g_key_nft_uncategorized',
      desc: '',
      args: [],
    );
  }

  /// `Markets`
  String get g_home_market {
    return Intl.message('Markets', name: 'g_home_market', desc: '', args: []);
  }

  /// `Speed Up`
  String get g_key_wallet_tx_speedup {
    return Intl.message(
      'Speed Up',
      name: 'g_key_wallet_tx_speedup',
      desc: '',
      args: [],
    );
  }

  /// `Replacement transaction submitted`
  String get g_key_wallet_tx_replace_submitted {
    return Intl.message(
      'Replacement transaction submitted',
      name: 'g_key_wallet_tx_replace_submitted',
      desc: '',
      args: [],
    );
  }

  /// `A replacement transaction will be broadcast with the same nonce and ~20% higher gas. It only takes effect while the original is still pending.`
  String get g_key_wallet_tx_replace_hint {
    return Intl.message(
      'A replacement transaction will be broadcast with the same nonce and ~20% higher gas. It only takes effect while the original is still pending.',
      name: 'g_key_wallet_tx_replace_hint',
      desc: '',
      args: [],
    );
  }

  /// `Sign Message`
  String get g_key_msgsign_title {
    return Intl.message(
      'Sign Message',
      name: 'g_key_msgsign_title',
      desc: '',
      args: [],
    );
  }

  /// `Enter the message to sign`
  String get g_key_msgsign_input_hint {
    return Intl.message(
      'Enter the message to sign',
      name: 'g_key_msgsign_input_hint',
      desc: '',
      args: [],
    );
  }

  /// `Only sign messages you fully trust. A malicious message could be used to authorize actions on your behalf.`
  String get g_key_msgsign_warning {
    return Intl.message(
      'Only sign messages you fully trust. A malicious message could be used to authorize actions on your behalf.',
      name: 'g_key_msgsign_warning',
      desc: '',
      args: [],
    );
  }

  /// `Sign`
  String get g_key_msgsign_btn {
    return Intl.message('Sign', name: 'g_key_msgsign_btn', desc: '', args: []);
  }

  /// `Signature`
  String get g_key_msgsign_result {
    return Intl.message(
      'Signature',
      name: 'g_key_msgsign_result',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a message first`
  String get g_key_msgsign_empty {
    return Intl.message(
      'Please enter a message first',
      name: 'g_key_msgsign_empty',
      desc: '',
      args: [],
    );
  }

  /// `Signing failed`
  String get g_key_msgsign_failed {
    return Intl.message(
      'Signing failed',
      name: 'g_key_msgsign_failed',
      desc: '',
      args: [],
    );
  }

  /// `Message signing is not supported for this chain yet`
  String get g_key_msgsign_unsupported {
    return Intl.message(
      'Message signing is not supported for this chain yet',
      name: 'g_key_msgsign_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Public Key`
  String get g_key_pubkey {
    return Intl.message('Public Key', name: 'g_key_pubkey', desc: '', args: []);
  }

  /// `Quote service is temporarily unavailable. Please try again later.`
  String get g_key_dex_quote_unavailable {
    return Intl.message(
      'Quote service is temporarily unavailable. Please try again later.',
      name: 'g_key_dex_quote_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Token service is unavailable. Showing a limited offline list.`
  String get g_key_dex_tokens_offline {
    return Intl.message(
      'Token service is unavailable. Showing a limited offline list.',
      name: 'g_key_dex_tokens_offline',
      desc: '',
      args: [],
    );
  }

  /// `Request {amount} {symbol} on {network}`
  String g_key_receive_request_line(
    Object amount,
    Object symbol,
    Object network,
  ) {
    return Intl.message(
      'Request $amount $symbol on $network',
      name: 'g_key_receive_request_line',
      desc: '',
      args: [amount, symbol, network],
    );
  }

  /// `Payment request`
  String get g_key_receive_payment_request {
    return Intl.message(
      'Payment request',
      name: 'g_key_receive_payment_request',
      desc: '',
      args: [],
    );
  }

  /// `Payment request token or chain is not in this wallet`
  String get g_key_scan_pay_unsupported {
    return Intl.message(
      'Payment request token or chain is not in this wallet',
      name: 'g_key_scan_pay_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Airdrops`
  String get g_key_airdrop_title {
    return Intl.message(
      'Airdrops',
      name: 'g_key_airdrop_title',
      desc: '',
      args: [],
    );
  }

  /// `Upcoming`
  String get g_key_airdrop_upcoming {
    return Intl.message(
      'Upcoming',
      name: 'g_key_airdrop_upcoming',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get g_key_airdrop_active {
    return Intl.message(
      'Active',
      name: 'g_key_airdrop_active',
      desc: '',
      args: [],
    );
  }

  /// `Ended`
  String get g_key_airdrop_expired {
    return Intl.message(
      'Ended',
      name: 'g_key_airdrop_expired',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get g_key_airdrop_pending {
    return Intl.message(
      'Pending',
      name: 'g_key_airdrop_pending',
      desc: '',
      args: [],
    );
  }

  /// `No verified campaigns available`
  String get g_key_airdrop_no_airdrops {
    return Intl.message(
      'No verified campaigns available',
      name: 'g_key_airdrop_no_airdrops',
      desc: '',
      args: [],
    );
  }

  /// `Discover`
  String get g_key_airdrop_discover {
    return Intl.message(
      'Discover',
      name: 'g_key_airdrop_discover',
      desc: '',
      args: [],
    );
  }

  /// `Sources`
  String get g_key_airdrop_sources {
    return Intl.message(
      'Sources',
      name: 'g_key_airdrop_sources',
      desc: '',
      args: [],
    );
  }

  /// `Distribute`
  String get g_key_airdrop_distribute {
    return Intl.message(
      'Distribute',
      name: 'g_key_airdrop_distribute',
      desc: '',
      args: [],
    );
  }

  /// `Off-chain points`
  String get g_key_loyalty_offchain {
    return Intl.message(
      'Off-chain points',
      name: 'g_key_loyalty_offchain',
      desc: '',
      args: [],
    );
  }

  /// `Points`
  String get g_key_loyalty_title {
    return Intl.message(
      'Points',
      name: 'g_key_loyalty_title',
      desc: '',
      args: [],
    );
  }

  /// `Available Points`
  String get g_key_loyalty_available_points {
    return Intl.message(
      'Available Points',
      name: 'g_key_loyalty_available_points',
      desc: '',
      args: [],
    );
  }

  /// `Tasks`
  String get g_key_loyalty_tasks {
    return Intl.message(
      'Tasks',
      name: 'g_key_loyalty_tasks',
      desc: '',
      args: [],
    );
  }

  /// `Referrals`
  String get g_key_loyalty_referral {
    return Intl.message(
      'Referrals',
      name: 'g_key_loyalty_referral',
      desc: '',
      args: [],
    );
  }

  /// `History`
  String get g_key_loyalty_history {
    return Intl.message(
      'History',
      name: 'g_key_loyalty_history',
      desc: '',
      args: [],
    );
  }

  /// `Rewards`
  String get g_key_loyalty_rewards {
    return Intl.message(
      'Rewards',
      name: 'g_key_loyalty_rewards',
      desc: '',
      args: [],
    );
  }

  /// `Daily Check-in`
  String get g_key_loyalty_daily_checkin {
    return Intl.message(
      'Daily Check-in',
      name: 'g_key_loyalty_daily_checkin',
      desc: '',
      args: [],
    );
  }

  /// `Checked in today`
  String get g_key_loyalty_checked_today {
    return Intl.message(
      'Checked in today',
      name: 'g_key_loyalty_checked_today',
      desc: '',
      args: [],
    );
  }

  /// `Earn {value} points`
  String g_key_loyalty_earn_points(Object value) {
    return Intl.message(
      'Earn $value points',
      name: 'g_key_loyalty_earn_points',
      desc: '',
      args: [value],
    );
  }

  /// `Done`
  String get g_key_loyalty_checkin_done {
    return Intl.message(
      'Done',
      name: 'g_key_loyalty_checkin_done',
      desc: '',
      args: [],
    );
  }

  /// `Check In`
  String get g_key_loyalty_checkin_btn {
    return Intl.message(
      'Check In',
      name: 'g_key_loyalty_checkin_btn',
      desc: '',
      args: [],
    );
  }

  /// `Check-in confirmed on N42`
  String get g_key_loyalty_checkin_success {
    return Intl.message(
      'Check-in confirmed on N42',
      name: 'g_key_loyalty_checkin_success',
      desc: '',
      args: [],
    );
  }

  /// `Check-in failed`
  String get g_key_loyalty_checkin_failed {
    return Intl.message(
      'Check-in failed',
      name: 'g_key_loyalty_checkin_failed',
      desc: '',
      args: [],
    );
  }

  /// `Copy`
  String get g_key_loyalty_copy {
    return Intl.message('Copy', name: 'g_key_loyalty_copy', desc: '', args: []);
  }

  /// `Total Earned`
  String get g_key_loyalty_total_earned {
    return Intl.message(
      'Total Earned',
      name: 'g_key_loyalty_total_earned',
      desc: '',
      args: [],
    );
  }

  /// `Used`
  String get g_key_loyalty_used {
    return Intl.message('Used', name: 'g_key_loyalty_used', desc: '', args: []);
  }

  /// `No tasks available`
  String get g_key_loyalty_no_tasks {
    return Intl.message(
      'No tasks available',
      name: 'g_key_loyalty_no_tasks',
      desc: '',
      args: [],
    );
  }

  /// `No rewards available`
  String get g_key_loyalty_no_rewards {
    return Intl.message(
      'No rewards available',
      name: 'g_key_loyalty_no_rewards',
      desc: '',
      args: [],
    );
  }

  /// `Leaderboard`
  String get g_key_loyalty_leaderboard {
    return Intl.message(
      'Leaderboard',
      name: 'g_key_loyalty_leaderboard',
      desc: '',
      args: [],
    );
  }

  /// `Invite friends`
  String get g_key_loyalty_invite_friends {
    return Intl.message(
      'Invite friends',
      name: 'g_key_loyalty_invite_friends',
      desc: '',
      args: [],
    );
  }

  /// `Share your referral code`
  String get g_key_loyalty_invite_description {
    return Intl.message(
      'Share your referral code',
      name: 'g_key_loyalty_invite_description',
      desc: '',
      args: [],
    );
  }

  /// `No referrals yet. Share your code to get started.`
  String get g_key_loyalty_no_referrals {
    return Intl.message(
      'No referrals yet. Share your code to get started.',
      name: 'g_key_loyalty_no_referrals',
      desc: '',
      args: [],
    );
  }

  /// `No points history`
  String get g_key_loyalty_no_history {
    return Intl.message(
      'No points history',
      name: 'g_key_loyalty_no_history',
      desc: '',
      args: [],
    );
  }

  /// `Leaderboard is empty`
  String get g_key_loyalty_empty_leaderboard {
    return Intl.message(
      'Leaderboard is empty',
      name: 'g_key_loyalty_empty_leaderboard',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get g_key_retry {
    return Intl.message('Retry', name: 'g_key_retry', desc: '', args: []);
  }

  /// `Find verified third-party campaigns`
  String get g_key_earn_claim_free {
    return Intl.message(
      'Find verified third-party campaigns',
      name: 'g_key_earn_claim_free',
      desc: '',
      args: [],
    );
  }

  /// `Daily on-chain points`
  String get g_key_earn_daily_bonus {
    return Intl.message(
      'Daily on-chain points',
      name: 'g_key_earn_daily_bonus',
      desc: '',
      args: [],
    );
  }

  /// `Open Sources to browse provider-maintained campaign directories.`
  String get g_key_airdrop_sources_hint {
    return Intl.message(
      'Open Sources to browse provider-maintained campaign directories.',
      name: 'g_key_airdrop_sources_hint',
      desc: '',
      args: [],
    );
  }

  /// `Third-party campaigns can be malicious. Verify the project domain and transaction details before signing.`
  String get g_key_airdrop_thirdparty_warning {
    return Intl.message(
      'Third-party campaigns can be malicious. Verify the project domain and transaction details before signing.',
      name: 'g_key_airdrop_thirdparty_warning',
      desc: '',
      args: [],
    );
  }

  /// `No active wallet`
  String get g_key_loyalty_no_wallet {
    return Intl.message(
      'No active wallet',
      name: 'g_key_loyalty_no_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Service unavailable`
  String get g_key_loyalty_unavailable {
    return Intl.message(
      'Service unavailable',
      name: 'g_key_loyalty_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `HOT`
  String get g_key_badge_hot {
    return Intl.message('HOT', name: 'g_key_badge_hot', desc: '', args: []);
  }

  /// `LIVE`
  String get g_key_badge_live {
    return Intl.message('LIVE', name: 'g_key_badge_live', desc: '', args: []);
  }

  /// `DeFi positions`
  String get g_audit_defi_positions {
    return Intl.message(
      'DeFi positions',
      name: 'g_audit_defi_positions',
      desc: '',
      args: [],
    );
  }

  /// `Loading DeFi positions…`
  String get g_audit_defi_loading {
    return Intl.message(
      'Loading DeFi positions…',
      name: 'g_audit_defi_loading',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load DeFi positions. Tap to retry.`
  String get g_audit_defi_error {
    return Intl.message(
      'Unable to load DeFi positions. Tap to retry.',
      name: 'g_audit_defi_error',
      desc: '',
      args: [],
    );
  }

  /// `Show less`
  String get g_audit_show_less {
    return Intl.message(
      'Show less',
      name: 'g_audit_show_less',
      desc: '',
      args: [],
    );
  }

  /// `Local transaction history across your wallets. Open an asset to sync its latest activity.`
  String get g_audit_activity_local {
    return Intl.message(
      'Local transaction history across your wallets. Open an asset to sync its latest activity.',
      name: 'g_audit_activity_local',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load transaction history.`
  String get g_audit_activity_error {
    return Intl.message(
      'Unable to load transaction history.',
      name: 'g_audit_activity_error',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get g_audit_all {
    return Intl.message('All', name: 'g_audit_all', desc: '', args: []);
  }

  /// `Load more`
  String get g_audit_load_more {
    return Intl.message(
      'Load more',
      name: 'g_audit_load_more',
      desc: '',
      args: [],
    );
  }

  /// `Testnet`
  String get g_audit_testnet {
    return Intl.message('Testnet', name: 'g_audit_testnet', desc: '', args: []);
  }

  /// `Mainnet`
  String get g_audit_mainnet {
    return Intl.message('Mainnet', name: 'g_audit_mainnet', desc: '', args: []);
  }

  /// `Manage your wallet and preferences`
  String get g_audit_manage_settings {
    return Intl.message(
      'Manage your wallet and preferences',
      name: 'g_audit_manage_settings',
      desc: '',
      args: [],
    );
  }

  /// `Wallet management`
  String get g_audit_wallet_management {
    return Intl.message(
      'Wallet management',
      name: 'g_audit_wallet_management',
      desc: '',
      args: [],
    );
  }

  /// `Create, import and manage wallets`
  String get g_audit_manage_wallets {
    return Intl.message(
      'Create, import and manage wallets',
      name: 'g_audit_manage_wallets',
      desc: '',
      args: [],
    );
  }

  /// `Hardware wallet`
  String get g_audit_hardware {
    return Intl.message(
      'Hardware wallet',
      name: 'g_audit_hardware',
      desc: '',
      args: [],
    );
  }

  /// `Saved recipient addresses`
  String get g_audit_saved_addresses {
    return Intl.message(
      'Saved recipient addresses',
      name: 'g_audit_saved_addresses',
      desc: '',
      args: [],
    );
  }

  /// `Authentication and wallet protection`
  String get g_audit_protect_wallet {
    return Intl.message(
      'Authentication and wallet protection',
      name: 'g_audit_protect_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Export an encrypted wallet backup`
  String get g_audit_encrypted_backup {
    return Intl.message(
      'Export an encrypted wallet backup',
      name: 'g_audit_encrypted_backup',
      desc: '',
      args: [],
    );
  }

  /// `Biometric authentication`
  String get g_audit_biometrics {
    return Intl.message(
      'Biometric authentication',
      name: 'g_audit_biometrics',
      desc: '',
      args: [],
    );
  }

  /// `Face ID / fingerprint settings`
  String get g_audit_biometrics_desc {
    return Intl.message(
      'Face ID / fingerprint settings',
      name: 'g_audit_biometrics_desc',
      desc: '',
      args: [],
    );
  }

  /// `App display language`
  String get g_audit_display_language {
    return Intl.message(
      'App display language',
      name: 'g_audit_display_language',
      desc: '',
      args: [],
    );
  }

  /// `Appearance and display mode`
  String get g_audit_theme_desc {
    return Intl.message(
      'Appearance and display mode',
      name: 'g_audit_theme_desc',
      desc: '',
      args: [],
    );
  }

  /// `Manage networks and RPC endpoints`
  String get g_audit_network_desc {
    return Intl.message(
      'Manage networks and RPC endpoints',
      name: 'g_audit_network_desc',
      desc: '',
      args: [],
    );
  }

  /// `Rate N42`
  String get g_audit_rate {
    return Intl.message('Rate N42', name: 'g_audit_rate', desc: '', args: []);
  }

  /// `Open the app store`
  String get g_audit_rate_desc {
    return Intl.message(
      'Open the app store',
      name: 'g_audit_rate_desc',
      desc: '',
      args: [],
    );
  }

  /// `Version, website and support`
  String get g_audit_about_desc {
    return Intl.message(
      'Version, website and support',
      name: 'g_audit_about_desc',
      desc: '',
      args: [],
    );
  }

  /// `Display currency`
  String get g_audit_currency {
    return Intl.message(
      'Display currency',
      name: 'g_audit_currency',
      desc: '',
      args: [],
    );
  }

  /// `Portfolio values are currently shown in US dollars.`
  String get g_audit_currency_usd {
    return Intl.message(
      'Portfolio values are currently shown in US dollars.',
      name: 'g_audit_currency_usd',
      desc: '',
      args: [],
    );
  }

  /// `Gas tracker`
  String get g_audit_gas {
    return Intl.message('Gas tracker', name: 'g_audit_gas', desc: '', args: []);
  }

  /// `Network fees and price alerts`
  String get g_audit_gas_desc {
    return Intl.message(
      'Network fees and price alerts',
      name: 'g_audit_gas_desc',
      desc: '',
      args: [],
    );
  }

  /// `Batch transfer`
  String get g_audit_batch {
    return Intl.message(
      'Batch transfer',
      name: 'g_audit_batch',
      desc: '',
      args: [],
    );
  }

  /// `Send to multiple recipients or import a CSV`
  String get g_audit_batch_desc {
    return Intl.message(
      'Send to multiple recipients or import a CSV',
      name: 'g_audit_batch_desc',
      desc: '',
      args: [],
    );
  }

  /// `Manage sessions; disconnecting does not revoke token approvals.`
  String get g_audit_connections_desc {
    return Intl.message(
      'Manage sessions; disconnecting does not revoke token approvals.',
      name: 'g_audit_connections_desc',
      desc: '',
      args: [],
    );
  }

  /// `Open the block explorer to view this smart account’s on-chain activity.`
  String get g_audit_aa_history_external {
    return Intl.message(
      'Open the block explorer to view this smart account’s on-chain activity.',
      name: 'g_audit_aa_history_external',
      desc: '',
      args: [],
    );
  }

  /// `Mark price`
  String get g_audit_mark_price {
    return Intl.message(
      'Mark price',
      name: 'g_audit_mark_price',
      desc: '',
      args: [],
    );
  }

  /// `Oracle price`
  String get g_audit_oracle_price {
    return Intl.message(
      'Oracle price',
      name: 'g_audit_oracle_price',
      desc: '',
      args: [],
    );
  }

  /// `24h volume (USD)`
  String get g_audit_volume {
    return Intl.message(
      '24h volume (USD)',
      name: 'g_audit_volume',
      desc: '',
      args: [],
    );
  }

  /// `Open interest`
  String get g_audit_open_interest {
    return Intl.message(
      'Open interest',
      name: 'g_audit_open_interest',
      desc: '',
      args: [],
    );
  }

  /// `Current funding rate`
  String get g_audit_funding {
    return Intl.message(
      'Current funding rate',
      name: 'g_audit_funding',
      desc: '',
      args: [],
    );
  }

  /// `Maximum leverage`
  String get g_audit_max_leverage {
    return Intl.message(
      'Maximum leverage',
      name: 'g_audit_max_leverage',
      desc: '',
      args: [],
    );
  }

  /// `The quote changed or expired. Review the latest quote before confirming.`
  String get g_audit_quote_changed {
    return Intl.message(
      'The quote changed or expired. Review the latest quote before confirming.',
      name: 'g_audit_quote_changed',
      desc: '',
      args: [],
    );
  }

  /// `Token contract`
  String get g_audit_approval_token {
    return Intl.message(
      'Token contract',
      name: 'g_audit_approval_token',
      desc: '',
      args: [],
    );
  }

  /// `Spending permission for`
  String get g_audit_approval_spender {
    return Intl.message(
      'Spending permission for',
      name: 'g_audit_approval_spender',
      desc: '',
      args: [],
    );
  }

  /// `Export matching local records (CSV)`
  String get g_history_export_all {
    return Intl.message(
      'Export matching local records (CSV)',
      name: 'g_history_export_all',
      desc: '',
      args: [],
    );
  }

  /// `Filters and CSV export include all matching records saved on this device. Open the asset to sync newer on-chain activity.`
  String get g_history_local_scope {
    return Intl.message(
      'Filters and CSV export include all matching records saved on this device. Open the asset to sync newer on-chain activity.',
      name: 'g_history_local_scope',
      desc: '',
      args: [],
    );
  }

  /// `Clear dates`
  String get g_history_clear_dates {
    return Intl.message(
      'Clear dates',
      name: 'g_history_clear_dates',
      desc: '',
      args: [],
    );
  }

  /// `Could not export transaction history. Please try again.`
  String get g_history_export_error {
    return Intl.message(
      'Could not export transaction history. Please try again.',
      name: 'g_history_export_error',
      desc: '',
      args: [],
    );
  }

  /// `Select a spendable mainnet wallet for this network. Watch-only accounts cannot sign swaps.`
  String get g_dex_account_unavailable {
    return Intl.message(
      'Select a spendable mainnet wallet for this network. Watch-only accounts cannot sign swaps.',
      name: 'g_dex_account_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `The transaction parameters are invalid or execution failed. Refresh the quote and try again.`
  String get g_dex_execution_invalid {
    return Intl.message(
      'The transaction parameters are invalid or execution failed. Refresh the quote and try again.',
      name: 'g_dex_execution_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Spending account`
  String get g_dex_spending_account {
    return Intl.message(
      'Spending account',
      name: 'g_dex_spending_account',
      desc: '',
      args: [],
    );
  }

  /// `Use smart account`
  String get g_dex_use_smart_account {
    return Intl.message(
      'Use smart account',
      name: 'g_dex_use_smart_account',
      desc: '',
      args: [],
    );
  }

  /// `Network fees are paid by this smart account.`
  String get g_dex_smart_account_fees {
    return Intl.message(
      'Network fees are paid by this smart account.',
      name: 'g_dex_smart_account_fees',
      desc: '',
      args: [],
    );
  }

  /// `Swap submitted, but history could not be updated. Do not submit it again.`
  String get g_dex_history_record_failed {
    return Intl.message(
      'Swap submitted, but history could not be updated. Do not submit it again.',
      name: 'g_dex_history_record_failed',
      desc: '',
      args: [],
    );
  }

  /// `Prices unavailable`
  String get g_wallet_prices_unavailable {
    return Intl.message(
      'Prices unavailable',
      name: 'g_wallet_prices_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Saved prices`
  String get g_wallet_prices_cached {
    return Intl.message(
      'Saved prices',
      name: 'g_wallet_prices_cached',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get g_wallet_coin_unit_price {
    return Intl.message(
      'Price',
      name: 'g_wallet_coin_unit_price',
      desc: '',
      args: [],
    );
  }

  /// `Total value`
  String get g_wallet_coin_total_value {
    return Intl.message(
      'Total value',
      name: 'g_wallet_coin_total_value',
      desc: '',
      args: [],
    );
  }

  /// `From address`
  String get g_wallet_sender_address {
    return Intl.message(
      'From address',
      name: 'g_wallet_sender_address',
      desc: '',
      args: [],
    );
  }

  /// `To address`
  String get g_wallet_receiver_address {
    return Intl.message(
      'To address',
      name: 'g_wallet_receiver_address',
      desc: '',
      args: [],
    );
  }

  /// `Updated now`
  String get g_wallet_prices_just_updated {
    return Intl.message(
      'Updated now',
      name: 'g_wallet_prices_just_updated',
      desc: '',
      args: [],
    );
  }

  /// `Updated {value}m ago`
  String g_wallet_prices_minutes(Object value) {
    return Intl.message(
      'Updated ${value}m ago',
      name: 'g_wallet_prices_minutes',
      desc: '',
      args: [value],
    );
  }

  /// `Updated {value}h ago`
  String g_wallet_prices_hours(Object value) {
    return Intl.message(
      'Updated ${value}h ago',
      name: 'g_wallet_prices_hours',
      desc: '',
      args: [value],
    );
  }

  /// `Pin token`
  String get g_wallet_pin_token {
    return Intl.message(
      'Pin token',
      name: 'g_wallet_pin_token',
      desc: '',
      args: [],
    );
  }

  /// `Unpin token`
  String get g_wallet_unpin_token {
    return Intl.message(
      'Unpin token',
      name: 'g_wallet_unpin_token',
      desc: '',
      args: [],
    );
  }

  /// `Balance could not be refreshed`
  String get g_wallet_balance_warning {
    return Intl.message(
      'Balance could not be refreshed',
      name: 'g_wallet_balance_warning',
      desc: '',
      args: [],
    );
  }

  /// `Partial prices`
  String get g_wallet_prices_partial {
    return Intl.message(
      'Partial prices',
      name: 'g_wallet_prices_partial',
      desc: '',
      args: [],
    );
  }

  /// `Balances by network`
  String get g_aggregate_network_balances {
    return Intl.message(
      'Balances by network',
      name: 'g_aggregate_network_balances',
      desc: '',
      args: [],
    );
  }

  /// `Known balance`
  String get g_aggregate_known_balance {
    return Intl.message(
      'Known balance',
      name: 'g_aggregate_known_balance',
      desc: '',
      args: [],
    );
  }

  /// `Mainnet balances only. Missing or failed network queries are not counted as zero.`
  String get g_aggregate_mainnet_note {
    return Intl.message(
      'Mainnet balances only. Missing or failed network queries are not counted as zero.',
      name: 'g_aggregate_mainnet_note',
      desc: '',
      args: [],
    );
  }

  /// `This asset is no longer available in the selected wallet. Return to the wallet to choose an asset.`
  String get g_aggregate_unavailable {
    return Intl.message(
      'This asset is no longer available in the selected wallet. Return to the wallet to choose an asset.',
      name: 'g_aggregate_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `No active mainnet account for this network`
  String get g_aggregate_no_mainnet {
    return Intl.message(
      'No active mainnet account for this network',
      name: 'g_aggregate_no_mainnet',
      desc: '',
      args: [],
    );
  }

  /// `Balance not loaded`
  String get g_aggregate_not_loaded {
    return Intl.message(
      'Balance not loaded',
      name: 'g_aggregate_not_loaded',
      desc: '',
      args: [],
    );
  }

  /// `Saved balance · refresh failed`
  String get g_aggregate_cached_balance {
    return Intl.message(
      'Saved balance · refresh failed',
      name: 'g_aggregate_cached_balance',
      desc: '',
      args: [],
    );
  }

  /// `Open network`
  String get g_aggregate_open_network {
    return Intl.message(
      'Open network',
      name: 'g_aggregate_open_network',
      desc: '',
      args: [],
    );
  }

  /// `Failed to create order`
  String get g_ui_order_create_failed {
    return Intl.message(
      'Failed to create order',
      name: 'g_ui_order_create_failed',
      desc: '',
      args: [],
    );
  }

  /// `Limit order created`
  String get g_ui_order_created {
    return Intl.message(
      'Limit order created',
      name: 'g_ui_order_created',
      desc: '',
      args: [],
    );
  }

  /// `Place Limit Order`
  String get g_ui_order_place {
    return Intl.message(
      'Place Limit Order',
      name: 'g_ui_order_place',
      desc: '',
      args: [],
    );
  }

  /// `Limit Price`
  String get g_ui_limit_price {
    return Intl.message(
      'Limit Price',
      name: 'g_ui_limit_price',
      desc: '',
      args: [],
    );
  }

  /// `Limit Price ({quote} per {base})`
  String g_ui_limit_price_pair(String quote, String base) {
    return Intl.message(
      'Limit Price ($quote per $base)',
      name: 'g_ui_limit_price_pair',
      desc: '',
      args: [quote, base],
    );
  }

  /// `Expires in:`
  String get g_ui_expires_in {
    return Intl.message(
      'Expires in:',
      name: 'g_ui_expires_in',
      desc: '',
      args: [],
    );
  }

  /// `{value}h`
  String g_ui_hours(String value) {
    return Intl.message(
      '${value}h',
      name: 'g_ui_hours',
      desc: '',
      args: [value],
    );
  }

  /// `{value}d`
  String g_ui_days(String value) {
    return Intl.message(
      '${value}d',
      name: 'g_ui_days',
      desc: '',
      args: [value],
    );
  }

  /// `Order cancelled`
  String get g_ui_order_cancelled {
    return Intl.message(
      'Order cancelled',
      name: 'g_ui_order_cancelled',
      desc: '',
      args: [],
    );
  }

  /// `Cancel failed`
  String get g_ui_order_cancel_failed {
    return Intl.message(
      'Cancel failed',
      name: 'g_ui_order_cancel_failed',
      desc: '',
      args: [],
    );
  }

  /// `Unable to load limit orders`
  String get g_ui_orders_load_failed {
    return Intl.message(
      'Unable to load limit orders',
      name: 'g_ui_orders_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `Limit Orders`
  String get g_ui_limit_orders {
    return Intl.message(
      'Limit Orders',
      name: 'g_ui_limit_orders',
      desc: '',
      args: [],
    );
  }

  /// `No limit orders`
  String get g_ui_no_limit_orders {
    return Intl.message(
      'No limit orders',
      name: 'g_ui_no_limit_orders',
      desc: '',
      args: [],
    );
  }

  /// `Cancel Order`
  String get g_ui_cancel_order {
    return Intl.message(
      'Cancel Order',
      name: 'g_ui_cancel_order',
      desc: '',
      args: [],
    );
  }

  /// `Triggered`
  String get g_ui_order_triggered {
    return Intl.message(
      'Triggered',
      name: 'g_ui_order_triggered',
      desc: '',
      args: [],
    );
  }

  /// `Unknown status`
  String get g_ui_unknown_status {
    return Intl.message(
      'Unknown status',
      name: 'g_ui_unknown_status',
      desc: '',
      args: [],
    );
  }

  /// `Select Swap Mode`
  String get g_ui_swap_mode {
    return Intl.message(
      'Select Swap Mode',
      name: 'g_ui_swap_mode',
      desc: '',
      args: [],
    );
  }

  /// `Purchase N via N42 protocol`
  String get g_ui_buy_n_description {
    return Intl.message(
      'Purchase N via N42 protocol',
      name: 'g_ui_buy_n_description',
      desc: '',
      args: [],
    );
  }

  /// `Swap tokens via Uniswap / 1inch / Jupiter`
  String get g_ui_dex_description {
    return Intl.message(
      'Swap tokens via Uniswap / 1inch / Jupiter',
      name: 'g_ui_dex_description',
      desc: '',
      args: [],
    );
  }

  /// `View Market Data`
  String get g_ui_view_market {
    return Intl.message(
      'View Market Data',
      name: 'g_ui_view_market',
      desc: '',
      args: [],
    );
  }

  /// `24h Volume`
  String get g_ui_volume_24h {
    return Intl.message(
      '24h Volume',
      name: 'g_ui_volume_24h',
      desc: '',
      args: [],
    );
  }

  /// `Markets ({value})`
  String g_ui_markets_count(String value) {
    return Intl.message(
      'Markets ($value)',
      name: 'g_ui_markets_count',
      desc: '',
      args: [value],
    );
  }

  /// `Positions ({value})`
  String g_ui_positions_count(String value) {
    return Intl.message(
      'Positions ($value)',
      name: 'g_ui_positions_count',
      desc: '',
      args: [value],
    );
  }

  /// `Orders ({value})`
  String g_ui_orders_count(String value) {
    return Intl.message(
      'Orders ($value)',
      name: 'g_ui_orders_count',
      desc: '',
      args: [value],
    );
  }

  /// `No open positions`
  String get g_ui_no_positions {
    return Intl.message(
      'No open positions',
      name: 'g_ui_no_positions',
      desc: '',
      args: [],
    );
  }

  /// `No open orders`
  String get g_ui_no_orders {
    return Intl.message(
      'No open orders',
      name: 'g_ui_no_orders',
      desc: '',
      args: [],
    );
  }

  /// `Free`
  String get g_ui_free_margin {
    return Intl.message('Free', name: 'g_ui_free_margin', desc: '', args: []);
  }

  /// `Utilization`
  String get g_ui_margin_utilization {
    return Intl.message(
      'Utilization',
      name: 'g_ui_margin_utilization',
      desc: '',
      args: [],
    );
  }

  /// `Size`
  String get g_ui_position_size {
    return Intl.message('Size', name: 'g_ui_position_size', desc: '', args: []);
  }

  /// `Entry Price`
  String get g_ui_entry_price {
    return Intl.message(
      'Entry Price',
      name: 'g_ui_entry_price',
      desc: '',
      args: [],
    );
  }

  /// `Liquidation Price`
  String get g_ui_liquidation_price {
    return Intl.message(
      'Liquidation Price',
      name: 'g_ui_liquidation_price',
      desc: '',
      args: [],
    );
  }

  /// `Limit {value}`
  String g_ui_limit_value(String value) {
    return Intl.message(
      'Limit $value',
      name: 'g_ui_limit_value',
      desc: '',
      args: [value],
    );
  }

  /// `Vol: {volume} · OI: {interest}`
  String g_ui_volume_interest(String volume, String interest) {
    return Intl.message(
      'Vol: $volume · OI: $interest',
      name: 'g_ui_volume_interest',
      desc: '',
      args: [volume, interest],
    );
  }

  /// `Optional`
  String get g_ui_optional {
    return Intl.message('Optional', name: 'g_ui_optional', desc: '', args: []);
  }

  /// `Memo`
  String get g_ui_memo {
    return Intl.message('Memo', name: 'g_ui_memo', desc: '', args: []);
  }

  /// `Account email`
  String get g_ui_account_email {
    return Intl.message(
      'Account email',
      name: 'g_ui_account_email',
      desc: '',
      args: [],
    );
  }

  /// `New email address`
  String get g_ui_new_email {
    return Intl.message(
      'New email address',
      name: 'g_ui_new_email',
      desc: '',
      args: [],
    );
  }

  /// `Verification code`
  String get g_ui_verification_code {
    return Intl.message(
      'Verification code',
      name: 'g_ui_verification_code',
      desc: '',
      args: [],
    );
  }

  /// `Confirm update`
  String get g_ui_confirm_update {
    return Intl.message(
      'Confirm update',
      name: 'g_ui_confirm_update',
      desc: '',
      args: [],
    );
  }

  /// `Executed`
  String get g_ui_order_executed {
    return Intl.message(
      'Executed',
      name: 'g_ui_order_executed',
      desc: '',
      args: [],
    );
  }

  /// `Verification code request sent`
  String get g_ui_email_code_sent {
    return Intl.message(
      'Verification code request sent',
      name: 'g_ui_email_code_sent',
      desc: '',
      args: [],
    );
  }

  /// `Verification code accepted`
  String get g_ui_email_code_accepted {
    return Intl.message(
      'Verification code accepted',
      name: 'g_ui_email_code_accepted',
      desc: '',
      args: [],
    );
  }

  /// `Sending request...`
  String get g_ui_sending_request {
    return Intl.message(
      'Sending request...',
      name: 'g_ui_sending_request',
      desc: '',
      args: [],
    );
  }

  /// `Enter a valid email address`
  String get g_ui_invalid_email {
    return Intl.message(
      'Enter a valid email address',
      name: 'g_ui_invalid_email',
      desc: '',
      args: [],
    );
  }

  /// `Change Email`
  String get g_ui_change_email {
    return Intl.message(
      'Change Email',
      name: 'g_ui_change_email',
      desc: '',
      args: [],
    );
  }

  /// `No email is cached on this device`
  String get g_ui_no_cached_email {
    return Intl.message(
      'No email is cached on this device',
      name: 'g_ui_no_cached_email',
      desc: '',
      args: [],
    );
  }

  /// `Verify code`
  String get g_ui_verify_code {
    return Intl.message(
      'Verify code',
      name: 'g_ui_verify_code',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get g_ui_update {
    return Intl.message('Update', name: 'g_ui_update', desc: '', args: []);
  }

  /// `Send code`
  String get g_ui_send_code {
    return Intl.message(
      'Send code',
      name: 'g_ui_send_code',
      desc: '',
      args: [],
    );
  }

  /// `Back to email`
  String get g_ui_back_email {
    return Intl.message(
      'Back to email',
      name: 'g_ui_back_email',
      desc: '',
      args: [],
    );
  }

  /// `Update email`
  String get g_ui_update_email {
    return Intl.message(
      'Update email',
      name: 'g_ui_update_email',
      desc: '',
      args: [],
    );
  }

  /// `Back to code`
  String get g_ui_back_code {
    return Intl.message(
      'Back to code',
      name: 'g_ui_back_code',
      desc: '',
      args: [],
    );
  }

  /// `Tags`
  String get g_ui_tags {
    return Intl.message('Tags', name: 'g_ui_tags', desc: '', args: []);
  }

  /// `Custom tag...`
  String get g_ui_custom_tag {
    return Intl.message(
      'Custom tag...',
      name: 'g_ui_custom_tag',
      desc: '',
      args: [],
    );
  }

  /// `Popular Tokens`
  String get g_ui_popular_tokens {
    return Intl.message(
      'Popular Tokens',
      name: 'g_ui_popular_tokens',
      desc: '',
      args: [],
    );
  }

  /// `Looking up token info…`
  String get g_ui_token_lookup {
    return Intl.message(
      'Looking up token info…',
      name: 'g_ui_token_lookup',
      desc: '',
      args: [],
    );
  }

  /// `Token not found in list — fill symbol & decimals manually`
  String get g_ui_token_manual {
    return Intl.message(
      'Token not found in list — fill symbol & decimals manually',
      name: 'g_ui_token_manual',
      desc: '',
      args: [],
    );
  }

  /// `Token found: {value}`
  String g_ui_token_found(Object value) {
    return Intl.message(
      'Token found: $value',
      name: 'g_ui_token_found',
      desc: '',
      args: [value],
    );
  }

  /// `Next Block Gas Prediction`
  String get g_ui_gas_prediction {
    return Intl.message(
      'Next Block Gas Prediction',
      name: 'g_ui_gas_prediction',
      desc: '',
      args: [],
    );
  }

  /// `Mempool`
  String get g_ui_mempool {
    return Intl.message('Mempool', name: 'g_ui_mempool', desc: '', args: []);
  }

  /// `Base Fee: {value} Gwei`
  String g_ui_base_fee_value(Object value) {
    return Intl.message(
      'Base Fee: $value Gwei',
      name: 'g_ui_base_fee_value',
      desc: '',
      args: [value],
    );
  }

  /// `Pending (Mempool)`
  String get g_ui_pending_mempool {
    return Intl.message(
      'Pending (Mempool)',
      name: 'g_ui_pending_mempool',
      desc: '',
      args: [],
    );
  }

  /// `Checking approval…`
  String get g_ui_checking_approval {
    return Intl.message(
      'Checking approval…',
      name: 'g_ui_checking_approval',
      desc: '',
      args: [],
    );
  }

  /// `Aave V3 Lending`
  String get g_ui_aave_lending {
    return Intl.message(
      'Aave V3 Lending',
      name: 'g_ui_aave_lending',
      desc: '',
      args: [],
    );
  }

  /// `Fear & Greed`
  String get g_ui_fear_greed {
    return Intl.message(
      'Fear & Greed',
      name: 'g_ui_fear_greed',
      desc: '',
      args: [],
    );
  }

  /// `Save failed. Please try again.`
  String get g_ui_save_failed {
    return Intl.message(
      'Save failed. Please try again.',
      name: 'g_ui_save_failed',
      desc: '',
      args: [],
    );
  }

  /// `Destination Tag`
  String get g_ui_destination_tag {
    return Intl.message(
      'Destination Tag',
      name: 'g_ui_destination_tag',
      desc: '',
      args: [],
    );
  }

  /// `Token Contract (0x...)`
  String get g_ui_token_contract_hint {
    return Intl.message(
      'Token Contract (0x...)',
      name: 'g_ui_token_contract_hint',
      desc: '',
      args: [],
    );
  }

  /// `Calldata (hex)`
  String get g_ui_calldata_hex {
    return Intl.message(
      'Calldata (hex)',
      name: 'g_ui_calldata_hex',
      desc: '',
      args: [],
    );
  }

  /// `Wallet AI`
  String get g_ui_wallet_ai {
    return Intl.message(
      'Wallet AI',
      name: 'g_ui_wallet_ai',
      desc: '',
      args: [],
    );
  }

  /// `Read-only`
  String get g_ui_read_only {
    return Intl.message(
      'Read-only',
      name: 'g_ui_read_only',
      desc: '',
      args: [],
    );
  }

  /// `Ask about balance, portfolio, gas`
  String get g_ui_assistant_hint {
    return Intl.message(
      'Ask about balance, portfolio, gas',
      name: 'g_ui_assistant_hint',
      desc: '',
      args: [],
    );
  }

  /// `No DApps`
  String get g_ui_no_dapps {
    return Intl.message('No DApps', name: 'g_ui_no_dapps', desc: '', args: []);
  }

  /// `Paste connection link`
  String get g_ui_paste_connection {
    return Intl.message(
      'Paste connection link',
      name: 'g_ui_paste_connection',
      desc: '',
      args: [],
    );
  }

  /// `Contract Info`
  String get g_ui_contract_info {
    return Intl.message(
      'Contract Info',
      name: 'g_ui_contract_info',
      desc: '',
      args: [],
    );
  }

  /// `Keystone paired successfully`
  String get g_ui_keystone_paired {
    return Intl.message(
      'Keystone paired successfully',
      name: 'g_ui_keystone_paired',
      desc: '',
      args: [],
    );
  }

  /// `Connected to {value}`
  String g_ui_device_connected(Object value) {
    return Intl.message(
      'Connected to $value',
      name: 'g_ui_device_connected',
      desc: '',
      args: [value],
    );
  }

  /// `Clipboard auto-clears in {value}s`
  String g_ui_clipboard_clear(Object value) {
    return Intl.message(
      'Clipboard auto-clears in ${value}s',
      name: 'g_ui_clipboard_clear',
      desc: '',
      args: [value],
    );
  }

  /// `Message`
  String get g_ui_message {
    return Intl.message('Message', name: 'g_ui_message', desc: '', args: []);
  }

  /// `Room ID`
  String get g_ui_room_id {
    return Intl.message('Room ID', name: 'g_ui_room_id', desc: '', args: []);
  }

  /// `Please select at least one wallet to backup`
  String get g_ui_backup_select_wallet {
    return Intl.message(
      'Please select at least one wallet to backup',
      name: 'g_ui_backup_select_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get g_ui_backup_password_min {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'g_ui_backup_password_min',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get g_ui_password_mismatch {
    return Intl.message(
      'Passwords do not match',
      name: 'g_ui_password_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `No valid wallets selected for backup`
  String get g_ui_backup_no_selection {
    return Intl.message(
      'No valid wallets selected for backup',
      name: 'g_ui_backup_no_selection',
      desc: '',
      args: [],
    );
  }

  /// `Export Cloud Backup`
  String get g_ui_backup_export {
    return Intl.message(
      'Export Cloud Backup',
      name: 'g_ui_backup_export',
      desc: '',
      args: [],
    );
  }

  /// `Select Wallets to Backup`
  String get g_ui_backup_select_wallets {
    return Intl.message(
      'Select Wallets to Backup',
      name: 'g_ui_backup_select_wallets',
      desc: '',
      args: [],
    );
  }

  /// `Backup Password`
  String get g_ui_backup_password {
    return Intl.message(
      'Backup Password',
      name: 'g_ui_backup_password',
      desc: '',
      args: [],
    );
  }

  /// `Set a strong backup password (min 8 chars)`
  String get g_ui_backup_password_hint {
    return Intl.message(
      'Set a strong backup password (min 8 chars)',
      name: 'g_ui_backup_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get g_ui_confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'g_ui_confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `Re-enter the backup password`
  String get g_ui_backup_password_repeat {
    return Intl.message(
      'Re-enter the backup password',
      name: 'g_ui_backup_password_repeat',
      desc: '',
      args: [],
    );
  }

  /// `Mnemonic wallet`
  String get g_ui_mnemonic_wallet {
    return Intl.message(
      'Mnemonic wallet',
      name: 'g_ui_mnemonic_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Private key wallet`
  String get g_ui_private_key_wallet {
    return Intl.message(
      'Private key wallet',
      name: 'g_ui_private_key_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Create & Save Backup`
  String get g_ui_backup_create_save {
    return Intl.message(
      'Create & Save Backup',
      name: 'g_ui_backup_create_save',
      desc: '',
      args: [],
    );
  }

  /// `N42Wallet Backup`
  String get g_ui_backup_share_subject {
    return Intl.message(
      'N42Wallet Backup',
      name: 'g_ui_backup_share_subject',
      desc: '',
      args: [],
    );
  }

  /// `This backup contains your private keys / mnemonics, wallet passwords and wallet settings. Keep the backup file and password safe. Never share them with anyone.`
  String get g_ui_backup_warning {
    return Intl.message(
      'This backup contains your private keys / mnemonics, wallet passwords and wallet settings. Keep the backup file and password safe. Never share them with anyone.',
      name: 'g_ui_backup_warning',
      desc: '',
      args: [],
    );
  }

  /// `Wallet {value}`
  String g_ui_wallet_number(Object value) {
    return Intl.message(
      'Wallet $value',
      name: 'g_ui_wallet_number',
      desc: '',
      args: [value],
    );
  }

  /// `Cannot access the selected file`
  String get g_ui_backup_file_access {
    return Intl.message(
      'Cannot access the selected file',
      name: 'g_ui_backup_file_access',
      desc: '',
      args: [],
    );
  }

  /// `Not a valid N42Wallet backup file`
  String get g_ui_backup_invalid_file {
    return Intl.message(
      'Not a valid N42Wallet backup file',
      name: 'g_ui_backup_invalid_file',
      desc: '',
      args: [],
    );
  }

  /// `Please select a backup file first`
  String get g_ui_backup_select_file_first {
    return Intl.message(
      'Please select a backup file first',
      name: 'g_ui_backup_select_file_first',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the backup password`
  String get g_ui_backup_enter_password {
    return Intl.message(
      'Please enter the backup password',
      name: 'g_ui_backup_enter_password',
      desc: '',
      args: [],
    );
  }

  /// `No wallets found in the backup file`
  String get g_ui_backup_empty {
    return Intl.message(
      'No wallets found in the backup file',
      name: 'g_ui_backup_empty',
      desc: '',
      args: [],
    );
  }

  /// `No wallets could be restored from this backup`
  String get g_ui_backup_restore_none {
    return Intl.message(
      'No wallets could be restored from this backup',
      name: 'g_ui_backup_restore_none',
      desc: '',
      args: [],
    );
  }

  /// `Import Cloud Backup`
  String get g_ui_backup_import {
    return Intl.message(
      'Import Cloud Backup',
      name: 'g_ui_backup_import',
      desc: '',
      args: [],
    );
  }

  /// `Restore your wallets from an encrypted backup stored on iCloud Drive or Google Drive.`
  String get g_ui_backup_restore_hint {
    return Intl.message(
      'Restore your wallets from an encrypted backup stored on iCloud Drive or Google Drive.',
      name: 'g_ui_backup_restore_hint',
      desc: '',
      args: [],
    );
  }

  /// `Backup File`
  String get g_ui_backup_file {
    return Intl.message(
      'Backup File',
      name: 'g_ui_backup_file',
      desc: '',
      args: [],
    );
  }

  /// `No file selected`
  String get g_ui_backup_no_file {
    return Intl.message(
      'No file selected',
      name: 'g_ui_backup_no_file',
      desc: '',
      args: [],
    );
  }

  /// `Enter the password used when creating the backup`
  String get g_ui_backup_restore_password_hint {
    return Intl.message(
      'Enter the password used when creating the backup',
      name: 'g_ui_backup_restore_password_hint',
      desc: '',
      args: [],
    );
  }

  /// `Your backup is encrypted with AES-256 + PBKDF2. Only the correct password can restore it.`
  String get g_ui_backup_encryption_hint {
    return Intl.message(
      'Your backup is encrypted with AES-256 + PBKDF2. Only the correct password can restore it.',
      name: 'g_ui_backup_encryption_hint',
      desc: '',
      args: [],
    );
  }

  /// `Import Wallets`
  String get g_ui_backup_import_wallets {
    return Intl.message(
      'Import Wallets',
      name: 'g_ui_backup_import_wallets',
      desc: '',
      args: [],
    );
  }

  /// `Cannot open the file picker. Please try again.`
  String get g_ui_file_picker_failed {
    return Intl.message(
      'Cannot open the file picker. Please try again.',
      name: 'g_ui_file_picker_failed',
      desc: '',
      args: [],
    );
  }

  /// `Cannot read the selected file. Please try again.`
  String get g_ui_file_read_failed {
    return Intl.message(
      'Cannot read the selected file. Please try again.',
      name: 'g_ui_file_read_failed',
      desc: '',
      args: [],
    );
  }

  /// `Wallets imported: {imported}. Skipped: {skipped}.`
  String g_ui_backup_import_result(Object imported, Object skipped) {
    return Intl.message(
      'Wallets imported: $imported. Skipped: $skipped.',
      name: 'g_ui_backup_import_result',
      desc: '',
      args: [imported, skipped],
    );
  }

  /// `Could not create the backup. Please try again.`
  String get g_ui_backup_export_failed {
    return Intl.message(
      'Could not create the backup. Please try again.',
      name: 'g_ui_backup_export_failed',
      desc: '',
      args: [],
    );
  }

  /// `Could not restore the backup. Check the password and backup file, then try again.`
  String get g_ui_backup_import_failed {
    return Intl.message(
      'Could not restore the backup. Check the password and backup file, then try again.',
      name: 'g_ui_backup_import_failed',
      desc: '',
      args: [],
    );
  }

  /// `No data found after removing comments.`
  String get g_ui_csv_no_data {
    return Intl.message(
      'No data found after removing comments.',
      name: 'g_ui_csv_no_data',
      desc: '',
      args: [],
    );
  }

  /// `No data rows found (only header detected).`
  String get g_ui_csv_header_only {
    return Intl.message(
      'No data rows found (only header detected).',
      name: 'g_ui_csv_header_only',
      desc: '',
      args: [],
    );
  }

  /// `Clipboard is empty`
  String get g_ui_clipboard_empty {
    return Intl.message(
      'Clipboard is empty',
      name: 'g_ui_clipboard_empty',
      desc: '',
      args: [],
    );
  }

  /// `Validation Issues`
  String get g_ui_validation_issues {
    return Intl.message(
      'Validation Issues',
      name: 'g_ui_validation_issues',
      desc: '',
      args: [],
    );
  }

  /// `Issues:`
  String get g_ui_issues_label {
    return Intl.message(
      'Issues:',
      name: 'g_ui_issues_label',
      desc: '',
      args: [],
    );
  }

  /// `Row {value}: missing fields`
  String g_ui_csv_missing_fields(Object value) {
    return Intl.message(
      'Row $value: missing fields',
      name: 'g_ui_csv_missing_fields',
      desc: '',
      args: [value],
    );
  }

  /// `Template copied`
  String get g_ui_template_copied {
    return Intl.message(
      'Template copied',
      name: 'g_ui_template_copied',
      desc: '',
      args: [],
    );
  }

  /// `Valid: {valid}. Issues: {issues}.`
  String g_ui_validation_counts(Object valid, Object issues) {
    return Intl.message(
      'Valid: $valid. Issues: $issues.',
      name: 'g_ui_validation_counts',
      desc: '',
      args: [valid, issues],
    );
  }

  /// `… and {value} more issues`
  String g_ui_validation_more(Object value) {
    return Intl.message(
      '… and $value more issues',
      name: 'g_ui_validation_more',
      desc: '',
      args: [value],
    );
  }

  /// `Import valid recipients ({value})`
  String g_ui_import_valid(Object value) {
    return Intl.message(
      'Import valid recipients ($value)',
      name: 'g_ui_import_valid',
      desc: '',
      args: [value],
    );
  }

  /// `Recipients: {value}`
  String g_ui_recipients_count(Object value) {
    return Intl.message(
      'Recipients: $value',
      name: 'g_ui_recipients_count',
      desc: '',
      args: [value],
    );
  }

  /// `Token: {value}`
  String g_ui_token_value(Object value) {
    return Intl.message(
      'Token: $value',
      name: 'g_ui_token_value',
      desc: '',
      args: [value],
    );
  }

  /// `Gas: {value}`
  String g_ui_gas_value(Object value) {
    return Intl.message(
      'Gas: $value',
      name: 'g_ui_gas_value',
      desc: '',
      args: [value],
    );
  }

  /// `Unable to load ENS renewal prices. Please try again.`
  String get g_ui_ens_price_failed {
    return Intl.message(
      'Unable to load ENS renewal prices. Please try again.',
      name: 'g_ui_ens_price_failed',
      desc: '',
      args: [],
    );
  }

  /// `ENS renewal failed. Please try again.`
  String get g_ui_ens_renew_failed {
    return Intl.message(
      'ENS renewal failed. Please try again.',
      name: 'g_ui_ens_renew_failed',
      desc: '',
      args: [],
    );
  }

  /// `Transaction: {value}`
  String g_ui_transaction_hash_value(Object value) {
    return Intl.message(
      'Transaction: $value',
      name: 'g_ui_transaction_hash_value',
      desc: '',
      args: [value],
    );
  }

  /// `Could not save the trade. Please try again.`
  String get g_ui_trade_save_failed {
    return Intl.message(
      'Could not save the trade. Please try again.',
      name: 'g_ui_trade_save_failed',
      desc: '',
      args: [],
    );
  }

  /// `Could not delete the trade. Please try again.`
  String get g_ui_trade_delete_failed {
    return Intl.message(
      'Could not delete the trade. Please try again.',
      name: 'g_ui_trade_delete_failed',
      desc: '',
      args: [],
    );
  }

  /// `Asset {asset} ({contract}) has not been added to account {address}.`
  String g_ui_algo_asset_missing(
    Object asset,
    Object contract,
    Object address,
  ) {
    return Intl.message(
      'Asset $asset ($contract) has not been added to account $address.',
      name: 'g_ui_algo_asset_missing',
      desc: '',
      args: [asset, contract, address],
    );
  }

  /// `Adding this asset requires a network fee. Tap Add to continue.`
  String get g_ui_algo_asset_add_fee {
    return Intl.message(
      'Adding this asset requires a network fee. Tap Add to continue.',
      name: 'g_ui_algo_asset_add_fee',
      desc: '',
      args: [],
    );
  }

  /// `Balance: {value}`
  String g_ui_balance_value(Object value) {
    return Intl.message(
      'Balance: $value',
      name: 'g_ui_balance_value',
      desc: '',
      args: [value],
    );
  }

  /// `Minimum balance: {value}`
  String g_ui_min_balance_value(Object value) {
    return Intl.message(
      'Minimum balance: $value',
      name: 'g_ui_min_balance_value',
      desc: '',
      args: [value],
    );
  }

  /// `Camera permission is required to scan a code.`
  String get g_ui_camera_permission {
    return Intl.message(
      'Camera permission is required to scan a code.',
      name: 'g_ui_camera_permission',
      desc: '',
      args: [],
    );
  }

  /// `No coins yet`
  String get g_ui_no_coins {
    return Intl.message(
      'No coins yet',
      name: 'g_ui_no_coins',
      desc: '',
      args: [],
    );
  }

  /// `Loading wallet...`
  String get g_ui_wallet_loading {
    return Intl.message(
      'Loading wallet...',
      name: 'g_ui_wallet_loading',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load wallet`
  String get g_ui_wallet_load_failed {
    return Intl.message(
      'Failed to load wallet',
      name: 'g_ui_wallet_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `No Wallet Yet`
  String get g_ui_no_wallet {
    return Intl.message(
      'No Wallet Yet',
      name: 'g_ui_no_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Create or import a wallet to get started`
  String get g_ui_wallet_get_started {
    return Intl.message(
      'Create or import a wallet to get started',
      name: 'g_ui_wallet_get_started',
      desc: '',
      args: [],
    );
  }

  /// `Create Wallet`
  String get g_ui_create_wallet {
    return Intl.message(
      'Create Wallet',
      name: 'g_ui_create_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load coins. Please try again.`
  String get g_ui_coins_load_failed {
    return Intl.message(
      'Failed to load coins. Please try again.',
      name: 'g_ui_coins_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `No Seed Phrase Needed`
  String get g_ui_mpc_no_phrase {
    return Intl.message(
      'No Seed Phrase Needed',
      name: 'g_ui_mpc_no_phrase',
      desc: '',
      args: [],
    );
  }

  /// `Sign in with your social account to create a secure MPC wallet. Your private key is split into encrypted shares — no seed phrase to lose.`
  String get g_ui_mpc_intro {
    return Intl.message(
      'Sign in with your social account to create a secure MPC wallet. Your private key is split into encrypted shares — no seed phrase to lose.',
      name: 'g_ui_mpc_intro',
      desc: '',
      args: [],
    );
  }

  /// `Powered by MPC-TSS. Your key is split into 3 encrypted shares across your device, our servers, and a recovery backup.`
  String get g_ui_mpc_security {
    return Intl.message(
      'Powered by MPC-TSS. Your key is split into 3 encrypted shares across your device, our servers, and a recovery backup.',
      name: 'g_ui_mpc_security',
      desc: '',
      args: [],
    );
  }

  /// `Mining`
  String get miningV3Title {
    return Intl.message('Mining', name: 'miningV3Title', desc: '', args: []);
  }

  /// `Session time`
  String get miningV3Duration {
    return Intl.message(
      'Session time',
      name: 'miningV3Duration',
      desc: '',
      args: [],
    );
  }

  /// `Ready to mine`
  String get miningV3Ready {
    return Intl.message(
      'Ready to mine',
      name: 'miningV3Ready',
      desc: '',
      args: [],
    );
  }

  /// `Verifying blocks`
  String get miningV3Active {
    return Intl.message(
      'Verifying blocks',
      name: 'miningV3Active',
      desc: '',
      args: [],
    );
  }

  /// `Connecting`
  String get miningV3Connecting {
    return Intl.message(
      'Connecting',
      name: 'miningV3Connecting',
      desc: '',
      args: [],
    );
  }

  /// `Activating device`
  String get miningV3Registering {
    return Intl.message(
      'Activating device',
      name: 'miningV3Registering',
      desc: '',
      args: [],
    );
  }

  /// `Reconnecting`
  String get miningV3Retrying {
    return Intl.message(
      'Reconnecting',
      name: 'miningV3Retrying',
      desc: '',
      args: [],
    );
  }

  /// `Mining paused`
  String get miningV3Paused {
    return Intl.message(
      'Mining paused',
      name: 'miningV3Paused',
      desc: '',
      args: [],
    );
  }

  /// `Start mining`
  String get miningV3Start {
    return Intl.message(
      'Start mining',
      name: 'miningV3Start',
      desc: '',
      args: [],
    );
  }

  /// `Pause mining`
  String get miningV3Pause {
    return Intl.message(
      'Pause mining',
      name: 'miningV3Pause',
      desc: '',
      args: [],
    );
  }

  /// `Set up mining`
  String get miningV3Setup {
    return Intl.message(
      'Set up mining',
      name: 'miningV3Setup',
      desc: '',
      args: [],
    );
  }

  /// `Verified blocks`
  String get miningV3Verified {
    return Intl.message(
      'Verified blocks',
      name: 'miningV3Verified',
      desc: '',
      args: [],
    );
  }

  /// `Certified blocks`
  String get miningV3Certified {
    return Intl.message(
      'Certified blocks',
      name: 'miningV3Certified',
      desc: '',
      args: [],
    );
  }

  /// `Certified`
  String get miningV3CertifiedStatus {
    return Intl.message(
      'Certified',
      name: 'miningV3CertifiedStatus',
      desc: '',
      args: [],
    );
  }

  /// `Verification success`
  String get miningV3SuccessRate {
    return Intl.message(
      'Verification success',
      name: 'miningV3SuccessRate',
      desc: '',
      args: [],
    );
  }

  /// `Avg. verification`
  String get miningV3AverageTime {
    return Intl.message(
      'Avg. verification',
      name: 'miningV3AverageTime',
      desc: '',
      args: [],
    );
  }

  /// `Mining rewards`
  String get miningV3Rewards {
    return Intl.message(
      'Mining rewards',
      name: 'miningV3Rewards',
      desc: '',
      args: [],
    );
  }

  /// `Not reported`
  String get miningV3RewardsUnavailable {
    return Intl.message(
      'Not reported',
      name: 'miningV3RewardsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `No confirmed reward data is available.`
  String get miningV3RewardsHint {
    return Intl.message(
      'No confirmed reward data is available.',
      name: 'miningV3RewardsHint',
      desc: '',
      args: [],
    );
  }

  /// `This node reports block verification and certificates, but does not provide reward amounts. Verified block counts are not an earnings balance.`
  String get miningV3RewardsInfo {
    return Intl.message(
      'This node reports block verification and certificates, but does not provide reward amounts. Verified block counts are not an earnings balance.',
      name: 'miningV3RewardsInfo',
      desc: '',
      args: [],
    );
  }

  /// `Recent blocks`
  String get miningV3RecentBlocks {
    return Intl.message(
      'Recent blocks',
      name: 'miningV3RecentBlocks',
      desc: '',
      args: [],
    );
  }

  /// `Recent observed activity in this session`
  String get miningV3RecentHint {
    return Intl.message(
      'Recent observed activity in this session',
      name: 'miningV3RecentHint',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get miningV3All {
    return Intl.message('All', name: 'miningV3All', desc: '', args: []);
  }

  /// `Awaiting certificate`
  String get miningV3Pending {
    return Intl.message(
      'Awaiting certificate',
      name: 'miningV3Pending',
      desc: '',
      args: [],
    );
  }

  /// `Not certified`
  String get miningV3Uncertified {
    return Intl.message(
      'Not certified',
      name: 'miningV3Uncertified',
      desc: '',
      args: [],
    );
  }

  /// `Verification failed`
  String get miningV3Failed {
    return Intl.message(
      'Verification failed',
      name: 'miningV3Failed',
      desc: '',
      args: [],
    );
  }

  /// `Needs attention`
  String get miningV3Attention {
    return Intl.message(
      'Needs attention',
      name: 'miningV3Attention',
      desc: '',
      args: [],
    );
  }

  /// `Your first block starts here`
  String get miningV3EmptyTitle {
    return Intl.message(
      'Your first block starts here',
      name: 'miningV3EmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Start mining to see your verified blocks and certificates.`
  String get miningV3EmptyBody {
    return Intl.message(
      'Start mining to see your verified blocks and certificates.',
      name: 'miningV3EmptyBody',
      desc: '',
      args: [],
    );
  }

  /// `No blocks match this filter.`
  String get miningV3FilterEmpty {
    return Intl.message(
      'No blocks match this filter.',
      name: 'miningV3FilterEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Show more blocks`
  String get miningV3LoadMore {
    return Intl.message(
      'Show more blocks',
      name: 'miningV3LoadMore',
      desc: '',
      args: [],
    );
  }

  /// `Block #{number}`
  String miningV3Block(String number) {
    return Intl.message(
      'Block #$number',
      name: 'miningV3Block',
      desc: '',
      args: [number],
    );
  }

  /// `{count} tx`
  String miningV3Transactions(String count) {
    return Intl.message(
      '$count tx',
      name: 'miningV3Transactions',
      desc: '',
      args: [count],
    );
  }

  /// `{value} ms`
  String miningV3Milliseconds(String value) {
    return Intl.message(
      '$value ms',
      name: 'miningV3Milliseconds',
      desc: '',
      args: [value],
    );
  }

  /// `Device {index}`
  String miningV3Device(String index) {
    return Intl.message(
      'Device $index',
      name: 'miningV3Device',
      desc: '',
      args: [index],
    );
  }

  /// `Verification node`
  String get miningV3Node {
    return Intl.message(
      'Verification node',
      name: 'miningV3Node',
      desc: '',
      args: [],
    );
  }

  /// `Choose a node`
  String get miningV3Configure {
    return Intl.message(
      'Choose a node',
      name: 'miningV3Configure',
      desc: '',
      args: [],
    );
  }

  /// `Mining settings`
  String get miningV3Settings {
    return Intl.message(
      'Mining settings',
      name: 'miningV3Settings',
      desc: '',
      args: [],
    );
  }

  /// `Connect to a node to start verifying blocks.`
  String get miningV3NodeHint {
    return Intl.message(
      'Connect to a node to start verifying blocks.',
      name: 'miningV3NodeHint',
      desc: '',
      args: [],
    );
  }

  /// `Pause mining to change the node.`
  String get miningV3PauseForSettings {
    return Intl.message(
      'Pause mining to change the node.',
      name: 'miningV3PauseForSettings',
      desc: '',
      args: [],
    );
  }

  /// `Save node`
  String get miningV3Save {
    return Intl.message('Save node', name: 'miningV3Save', desc: '', args: []);
  }

  /// `Connection interrupted`
  String get miningV3ConnectionIssue {
    return Intl.message(
      'Connection interrupted',
      name: 'miningV3ConnectionIssue',
      desc: '',
      args: [],
    );
  }

  /// `Mining will reconnect automatically.`
  String get miningV3RetryHint {
    return Intl.message(
      'Mining will reconnect automatically.',
      name: 'miningV3RetryHint',
      desc: '',
      args: [],
    );
  }

  /// `Choose another node and try again.`
  String get miningV3StartIssueHint {
    return Intl.message(
      'Choose another node and try again.',
      name: 'miningV3StartIssueHint',
      desc: '',
      args: [],
    );
  }

  /// `Recorded time`
  String get miningV3Time {
    return Intl.message(
      'Recorded time',
      name: 'miningV3Time',
      desc: '',
      args: [],
    );
  }

  /// `Transactions`
  String get miningV3TransactionsLabel {
    return Intl.message(
      'Transactions',
      name: 'miningV3TransactionsLabel',
      desc: '',
      args: [],
    );
  }

  /// `Verification time`
  String get miningV3Latency {
    return Intl.message(
      'Verification time',
      name: 'miningV3Latency',
      desc: '',
      args: [],
    );
  }

  /// `Certificate signers`
  String get miningV3Signers {
    return Intl.message(
      'Certificate signers',
      name: 'miningV3Signers',
      desc: '',
      args: [],
    );
  }

  /// `Block hash`
  String get miningV3BlockHash {
    return Intl.message(
      'Block hash',
      name: 'miningV3BlockHash',
      desc: '',
      args: [],
    );
  }

  /// `Receipts root`
  String get miningV3ReceiptsRoot {
    return Intl.message(
      'Receipts root',
      name: 'miningV3ReceiptsRoot',
      desc: '',
      args: [],
    );
  }

  /// `Copy block hash`
  String get miningV3CopyHash {
    return Intl.message(
      'Copy block hash',
      name: 'miningV3CopyHash',
      desc: '',
      args: [],
    );
  }

  /// `Block hash copied`
  String get miningV3Copied {
    return Intl.message(
      'Block hash copied',
      name: 'miningV3Copied',
      desc: '',
      args: [],
    );
  }

  /// `Last reported issue`
  String get miningV3ErrorDetails {
    return Intl.message(
      'Last reported issue',
      name: 'miningV3ErrorDetails',
      desc: '',
      args: [],
    );
  }

  /// `Could not save the node. Please try again.`
  String get miningV3SaveFailed {
    return Intl.message(
      'Could not save the node. Please try again.',
      name: 'miningV3SaveFailed',
      desc: '',
      args: [],
    );
  }

  /// `Mobile verification (V3)`
  String get g_setting_mining_v3_label {
    return Intl.message(
      'Mobile verification (V3)',
      name: 'g_setting_mining_v3_label',
      desc: '',
      args: [],
    );
  }

  /// `On iOS, verification pauses in the background and resumes when you return. Only active time is counted.`
  String get miningV3IOSForegroundHint {
    return Intl.message(
      'On iOS, verification pauses in the background and resumes when you return. Only active time is counted.',
      name: 'miningV3IOSForegroundHint',
      desc: '',
      args: [],
    );
  }

  /// `Paused in background`
  String get miningV3BackgroundPaused {
    return Intl.message(
      'Paused in background',
      name: 'miningV3BackgroundPaused',
      desc: '',
      args: [],
    );
  }

  /// `Automatic (recommended)`
  String get miningV3AutoNode {
    return Intl.message(
      'Automatic (recommended)',
      name: 'miningV3AutoNode',
      desc: '',
      args: [],
    );
  }

  /// `Earlier transaction status unknown`
  String get g_memo_pending_unknown_title {
    return Intl.message(
      'Earlier transaction status unknown',
      name: 'g_memo_pending_unknown_title',
      desc: '',
      args: [],
    );
  }

  /// `An earlier transfer from this address has not been confirmed and its result cannot be determined yet, so new transfers are blocked. If you stop waiting for it, it will stay in your history as pending and will still be checked. Warning: it may still be completed on chain, so sending again may pay twice. Check the earlier transaction in a block explorer first.`
  String get g_memo_pending_unknown_body {
    return Intl.message(
      'An earlier transfer from this address has not been confirmed and its result cannot be determined yet, so new transfers are blocked. If you stop waiting for it, it will stay in your history as pending and will still be checked. Warning: it may still be completed on chain, so sending again may pay twice. Check the earlier transaction in a block explorer first.',
      name: 'g_memo_pending_unknown_body',
      desc: '',
      args: [],
    );
  }

  /// `Keep waiting`
  String get g_memo_pending_keep_waiting {
    return Intl.message(
      'Keep waiting',
      name: 'g_memo_pending_keep_waiting',
      desc: '',
      args: [],
    );
  }

  /// `Stop waiting`
  String get g_memo_pending_dismiss {
    return Intl.message(
      'Stop waiting',
      name: 'g_memo_pending_dismiss',
      desc: '',
      args: [],
    );
  }

  /// `You can send again. The earlier transaction is still being checked.`
  String get g_memo_pending_dismissed {
    return Intl.message(
      'You can send again. The earlier transaction is still being checked.',
      name: 'g_memo_pending_dismissed',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get g_a11y_show_password {
    return Intl.message(
      'Show password',
      name: 'g_a11y_show_password',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get g_a11y_hide_password {
    return Intl.message(
      'Hide password',
      name: 'g_a11y_hide_password',
      desc: '',
      args: [],
    );
  }

  /// `Clear search`
  String get g_a11y_clear_search {
    return Intl.message(
      'Clear search',
      name: 'g_a11y_clear_search',
      desc: '',
      args: [],
    );
  }

  /// `Minimum balance`
  String get g_ui3_min_balance {
    return Intl.message(
      'Minimum balance',
      name: 'g_ui3_min_balance',
      desc: '',
      args: [],
    );
  }

  /// `The recipient address {address} has not opted in to asset {asset} and cannot receive it.`
  String g_ui3_algo_recipient_no_asset(Object address, Object asset) {
    return Intl.message(
      'The recipient address $address has not opted in to asset $asset and cannot receive it.',
      name: 'g_ui3_algo_recipient_no_asset',
      desc: '',
      args: [address, asset],
    );
  }

  /// `Check the full recipient address`
  String get g_ui3_similar_address_title {
    return Intl.message(
      'Check the full recipient address',
      name: 'g_ui3_similar_address_title',
      desc: '',
      args: [],
    );
  }

  /// `This address resembles a recent recipient but is different.`
  String get g_ui3_similar_address_body {
    return Intl.message(
      'This address resembles a recent recipient but is different.',
      name: 'g_ui3_similar_address_body',
      desc: '',
      args: [],
    );
  }

  /// `Source: local send history, checked now. This is a similarity warning, not proof of fraud.`
  String get g_ui3_similar_address_note {
    return Intl.message(
      'Source: local send history, checked now. This is a similarity warning, not proof of fraud.',
      name: 'g_ui3_similar_address_note',
      desc: '',
      args: [],
    );
  }

  /// `Invalid coin configuration`
  String get g_ui3_invalid_coin_config {
    return Intl.message(
      'Invalid coin configuration',
      name: 'g_ui3_invalid_coin_config',
      desc: '',
      args: [],
    );
  }

  /// `Missing parent chain for {value}`
  String g_ui3_missing_parent_chain(Object value) {
    return Intl.message(
      'Missing parent chain for $value',
      name: 'g_ui3_missing_parent_chain',
      desc: '',
      args: [value],
    );
  }

  /// `Enter an amount`
  String get g_ui3_enter_amount {
    return Intl.message(
      'Enter an amount',
      name: 'g_ui3_enter_amount',
      desc: '',
      args: [],
    );
  }

  /// `Invalid amount`
  String get g_ui3_invalid_amount {
    return Intl.message(
      'Invalid amount',
      name: 'g_ui3_invalid_amount',
      desc: '',
      args: [],
    );
  }

  /// `Wallet signing configuration changed`
  String get g_ui3_signing_config_changed {
    return Intl.message(
      'Wallet signing configuration changed',
      name: 'g_ui3_signing_config_changed',
      desc: '',
      args: [],
    );
  }

  /// `Signing key does not match sender address`
  String get g_ui3_signing_key_mismatch {
    return Intl.message(
      'Signing key does not match sender address',
      name: 'g_ui3_signing_key_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Columns`
  String get g_ui3_csv_columns {
    return Intl.message(
      'Columns',
      name: 'g_ui3_csv_columns',
      desc: '',
      args: [],
    );
  }

  /// `Rules`
  String get g_ui3_csv_rules {
    return Intl.message('Rules', name: 'g_ui3_csv_rules', desc: '', args: []);
  }

  /// `Example`
  String get g_ui3_csv_example {
    return Intl.message(
      'Example',
      name: 'g_ui3_csv_example',
      desc: '',
      args: [],
    );
  }

  /// `Required — EVM address (0x + 40 hex)`
  String get g_ui3_csv_address_desc {
    return Intl.message(
      'Required — EVM address (0x + 40 hex)',
      name: 'g_ui3_csv_address_desc',
      desc: '',
      args: [],
    );
  }

  /// `Required — Decimal number (e.g. 1.5)`
  String get g_ui3_csv_amount_desc {
    return Intl.message(
      'Required — Decimal number (e.g. 1.5)',
      name: 'g_ui3_csv_amount_desc',
      desc: '',
      args: [],
    );
  }

  /// `Optional — Label or note`
  String get g_ui3_csv_memo_desc {
    return Intl.message(
      'Optional — Label or note',
      name: 'g_ui3_csv_memo_desc',
      desc: '',
      args: [],
    );
  }

  /// `Header row (address,amount,memo) is optional — auto-detected`
  String get g_ui3_csv_rule_header {
    return Intl.message(
      'Header row (address,amount,memo) is optional — auto-detected',
      name: 'g_ui3_csv_rule_header',
      desc: '',
      args: [],
    );
  }

  /// `Lines starting with # are comments and will be ignored`
  String get g_ui3_csv_rule_comments {
    return Intl.message(
      'Lines starting with # are comments and will be ignored',
      name: 'g_ui3_csv_rule_comments',
      desc: '',
      args: [],
    );
  }

  /// `Blank lines are ignored`
  String get g_ui3_csv_rule_blank {
    return Intl.message(
      'Blank lines are ignored',
      name: 'g_ui3_csv_rule_blank',
      desc: '',
      args: [],
    );
  }

  /// `Duplicate addresses will be flagged`
  String get g_ui3_csv_rule_duplicates {
    return Intl.message(
      'Duplicate addresses will be flagged',
      name: 'g_ui3_csv_rule_duplicates',
      desc: '',
      args: [],
    );
  }

  /// `Copy Template`
  String get g_ui3_copy_template {
    return Intl.message(
      'Copy Template',
      name: 'g_ui3_copy_template',
      desc: '',
      args: [],
    );
  }

  /// `Pick File`
  String get g_ui3_pick_file {
    return Intl.message(
      'Pick File',
      name: 'g_ui3_pick_file',
      desc: '',
      args: [],
    );
  }

  /// `Clear text`
  String get g_a11y_clear_text {
    return Intl.message(
      'Clear text',
      name: 'g_a11y_clear_text',
      desc: '',
      args: [],
    );
  }

  /// `Add derivation path`
  String get g_a11y_add_path {
    return Intl.message(
      'Add derivation path',
      name: 'g_a11y_add_path',
      desc: '',
      args: [],
    );
  }

  /// `Phone`
  String get g_ui3_phone {
    return Intl.message('Phone', name: 'g_ui3_phone', desc: '', args: []);
  }

  /// `No recovery phrase is stored for this wallet.`
  String get g_ui3_backup_phrase_unavailable {
    return Intl.message(
      'No recovery phrase is stored for this wallet.',
      name: 'g_ui3_backup_phrase_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Internationalized RPC hostname: {host}\nThis name may resemble another service. Verify the ASCII hostname independently.`
  String g_ui3_rpc_idn_hostname_warning(Object host) {
    return Intl.message(
      'Internationalized RPC hostname: $host\\nThis name may resemble another service. Verify the ASCII hostname independently.',
      name: 'g_ui3_rpc_idn_hostname_warning',
      desc: '',
      args: [host],
    );
  }

  /// `Cannot verify the RPC genesis block. Network was not added.`
  String get g_ui3_rpc_genesis_unverified {
    return Intl.message(
      'Cannot verify the RPC genesis block. Network was not added.',
      name: 'g_ui3_rpc_genesis_unverified',
      desc: '',
      args: [],
    );
  }

  /// `Invalid chain configuration`
  String get g_ui3_chain_config_invalid {
    return Intl.message(
      'Invalid chain configuration',
      name: 'g_ui3_chain_config_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Missing parent chain configuration`
  String get g_ui3_chain_config_missing_parent {
    return Intl.message(
      'Missing parent chain configuration',
      name: 'g_ui3_chain_config_missing_parent',
      desc: '',
      args: [],
    );
  }

  /// `Already exists`
  String get g_ui3_token_already_exists {
    return Intl.message(
      'Already exists',
      name: 'g_ui3_token_already_exists',
      desc: '',
      args: [],
    );
  }

  /// `Successfully added`
  String get g_ui3_token_added {
    return Intl.message(
      'Successfully added',
      name: 'g_ui3_token_added',
      desc: '',
      args: [],
    );
  }

  /// `{name} · {decimals} decimals`
  String g_ui3_token_name_decimals(Object name, Object decimals) {
    return Intl.message(
      '$name · $decimals decimals',
      name: 'g_ui3_token_name_decimals',
      desc: '',
      args: [name, decimals],
    );
  }

  /// `Purchase could not be started`
  String get g_ui3_iap_purchase_not_started {
    return Intl.message(
      'Purchase could not be started',
      name: 'g_ui3_iap_purchase_not_started',
      desc: '',
      args: [],
    );
  }

  /// `Supply`
  String get g_ui3_supply {
    return Intl.message('Supply', name: 'g_ui3_supply', desc: '', args: []);
  }

  /// `Borrow`
  String get g_ui3_borrow {
    return Intl.message('Borrow', name: 'g_ui3_borrow', desc: '', args: []);
  }

  /// `Supply APY`
  String get g_ui3_supply_apy {
    return Intl.message(
      'Supply APY',
      name: 'g_ui3_supply_apy',
      desc: '',
      args: [],
    );
  }

  /// `Borrow APR`
  String get g_ui3_borrow_apr {
    return Intl.message(
      'Borrow APR',
      name: 'g_ui3_borrow_apr',
      desc: '',
      args: [],
    );
  }

  /// `No markets available`
  String get g_ui3_no_markets {
    return Intl.message(
      'No markets available',
      name: 'g_ui3_no_markets',
      desc: '',
      args: [],
    );
  }

  /// `Aave V3 is not available on this chain`
  String get g_ui3_aave_unavailable {
    return Intl.message(
      'Aave V3 is not available on this chain',
      name: 'g_ui3_aave_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `No wallet account found for this chain`
  String get g_ui3_no_wallet_for_chain {
    return Intl.message(
      'No wallet account found for this chain',
      name: 'g_ui3_no_wallet_for_chain',
      desc: '',
      args: [],
    );
  }

  /// `Approval failed`
  String get g_ui3_approve_failed {
    return Intl.message(
      'Approval failed',
      name: 'g_ui3_approve_failed',
      desc: '',
      args: [],
    );
  }

  /// `Supply submitted`
  String get g_ui3_supply_submitted {
    return Intl.message(
      'Supply submitted',
      name: 'g_ui3_supply_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Borrow submitted`
  String get g_ui3_borrow_submitted {
    return Intl.message(
      'Borrow submitted',
      name: 'g_ui3_borrow_submitted',
      desc: '',
      args: [],
    );
  }

  /// `Approve {action}`
  String g_ui3_approve_action(Object action) {
    return Intl.message(
      'Approve $action',
      name: 'g_ui3_approve_action',
      desc: '',
      args: [action],
    );
  }

  /// `Confirm {action}`
  String g_ui3_confirm_action(Object action) {
    return Intl.message(
      'Confirm $action',
      name: 'g_ui3_confirm_action',
      desc: '',
      args: [action],
    );
  }

  /// `Long`
  String get g_ui3_long {
    return Intl.message('Long', name: 'g_ui3_long', desc: '', args: []);
  }

  /// `Short`
  String get g_ui3_short {
    return Intl.message('Short', name: 'g_ui3_short', desc: '', args: []);
  }

  /// `Sell`
  String get g_ui3_sell {
    return Intl.message('Sell', name: 'g_ui3_sell', desc: '', args: []);
  }

  /// `Lending`
  String get g_ui3_lending {
    return Intl.message('Lending', name: 'g_ui3_lending', desc: '', args: []);
  }

  /// `Market`
  String get g_ui3_market {
    return Intl.message('Market', name: 'g_ui3_market', desc: '', args: []);
  }

  /// `Limit`
  String get g_ui3_limit {
    return Intl.message('Limit', name: 'g_ui3_limit', desc: '', args: []);
  }

  /// `Search failed`
  String get g_ui3_search_failed {
    return Intl.message(
      'Search failed',
      name: 'g_ui3_search_failed',
      desc: '',
      args: [],
    );
  }

  /// `Delete this trade record?`
  String get g_ui3_delete_trade_confirm {
    return Intl.message(
      'Delete this trade record?',
      name: 'g_ui3_delete_trade_confirm',
      desc: '',
      args: [],
    );
  }

  /// `NFT transfer is not supported`
  String get g_ui3_nft_transfer_unsupported {
    return Intl.message(
      'NFT transfer is not supported',
      name: 'g_ui3_nft_transfer_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Batch NFT Transfer`
  String get g_ui3_batch_nft_transfer {
    return Intl.message(
      'Batch NFT Transfer',
      name: 'g_ui3_batch_nft_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Transaction not found`
  String get g_ui3_tx_not_found {
    return Intl.message(
      'Transaction not found',
      name: 'g_ui3_tx_not_found',
      desc: '',
      args: [],
    );
  }

  /// `Invalid transaction hash`
  String get g_ui3_invalid_tx_hash {
    return Intl.message(
      'Invalid transaction hash',
      name: 'g_ui3_invalid_tx_hash',
      desc: '',
      args: [],
    );
  }

  /// `Receipt lookup failed`
  String get g_ui3_receipt_lookup_failed {
    return Intl.message(
      'Receipt lookup failed',
      name: 'g_ui3_receipt_lookup_failed',
      desc: '',
      args: [],
    );
  }

  /// `Invalid transaction receipt`
  String get g_ui3_invalid_tx_receipt {
    return Intl.message(
      'Invalid transaction receipt',
      name: 'g_ui3_invalid_tx_receipt',
      desc: '',
      args: [],
    );
  }

  /// `Calldata is required`
  String get g_ui3_calldata_required {
    return Intl.message(
      'Calldata is required',
      name: 'g_ui3_calldata_required',
      desc: '',
      args: [],
    );
  }

  /// `Token contract address is required`
  String get g_ui3_token_contract_required {
    return Intl.message(
      'Token contract address is required',
      name: 'g_ui3_token_contract_required',
      desc: '',
      args: [],
    );
  }

  /// `Invalid token contract address`
  String get g_ui3_token_contract_invalid {
    return Intl.message(
      'Invalid token contract address',
      name: 'g_ui3_token_contract_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Token`
  String get g_ui3_token {
    return Intl.message('Token', name: 'g_ui3_token', desc: '', args: []);
  }

  /// `Operation #{index}: invalid address or amount`
  String g_ui3_batch_operation_invalid(Object index) {
    return Intl.message(
      'Operation #$index: invalid address or amount',
      name: 'g_ui3_batch_operation_invalid',
      desc: '',
      args: [index],
    );
  }

  /// `Failed to build operations`
  String get g_ui3_batch_build_failed {
    return Intl.message(
      'Failed to build operations',
      name: 'g_ui3_batch_build_failed',
      desc: '',
      args: [],
    );
  }

  /// `Address or ENS name`
  String get g_ui3_address_or_ens {
    return Intl.message(
      'Address or ENS name',
      name: 'g_ui3_address_or_ens',
      desc: '',
      args: [],
    );
  }

  /// `No trending data`
  String get g_ui3_no_trending_data {
    return Intl.message(
      'No trending data',
      name: 'g_ui3_no_trending_data',
      desc: '',
      args: [],
    );
  }

  /// `Search for a coin`
  String get g_ui3_search_coin {
    return Intl.message(
      'Search for a coin',
      name: 'g_ui3_search_coin',
      desc: '',
      args: [],
    );
  }

  /// `Reverse tokens`
  String get g_a11y_reverse_tokens {
    return Intl.message(
      'Reverse tokens',
      name: 'g_a11y_reverse_tokens',
      desc: '',
      args: [],
    );
  }

  /// `Group by collection`
  String get g_a11y_group_by_collection {
    return Intl.message(
      'Group by collection',
      name: 'g_a11y_group_by_collection',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get g_a11y_close {
    return Intl.message('Close', name: 'g_a11y_close', desc: '', args: []);
  }

  /// `Clear`
  String get g_a11y_clear {
    return Intl.message('Clear', name: 'g_a11y_clear', desc: '', args: []);
  }

  /// `RPC URL not configured`
  String get g_ui3_rpc_url_not_configured {
    return Intl.message(
      'RPC URL not configured',
      name: 'g_ui3_rpc_url_not_configured',
      desc: '',
      args: [],
    );
  }

  /// `Remove {name}?`
  String g_ui3_remove_asset_title(Object name) {
    return Intl.message(
      'Remove $name?',
      name: 'g_ui3_remove_asset_title',
      desc: '',
      args: [name],
    );
  }

  /// `It will no longer be shown in this wallet. Your assets on chain are not affected.`
  String get g_ui3_remove_asset_message {
    return Intl.message(
      'It will no longer be shown in this wallet. Your assets on chain are not affected.',
      name: 'g_ui3_remove_asset_message',
      desc: '',
      args: [],
    );
  }

  /// `{name} · Asset controls`
  String g_ui3_asset_controls_title(Object name) {
    return Intl.message(
      '$name · Asset controls',
      name: 'g_ui3_asset_controls_title',
      desc: '',
      args: [name],
    );
  }

  /// `These controls only affect this wallet display. Hiding does not revoke approvals or change balances. Quarantine also disables opening this asset from the wallet list. DApp interactions are not blocked.`
  String get g_ui3_asset_controls_body {
    return Intl.message(
      'These controls only affect this wallet display. Hiding does not revoke approvals or change balances. Quarantine also disables opening this asset from the wallet list. DApp interactions are not blocked.',
      name: 'g_ui3_asset_controls_body',
      desc: '',
      args: [],
    );
  }

  /// `Restore normal display`
  String get g_ui3_asset_restore_display {
    return Intl.message(
      'Restore normal display',
      name: 'g_ui3_asset_restore_display',
      desc: '',
      args: [],
    );
  }

  /// `Mark for review`
  String get g_ui3_asset_mark_review {
    return Intl.message(
      'Mark for review',
      name: 'g_ui3_asset_mark_review',
      desc: '',
      args: [],
    );
  }

  /// `Hide from list`
  String get g_ui3_asset_hide {
    return Intl.message(
      'Hide from list',
      name: 'g_ui3_asset_hide',
      desc: '',
      args: [],
    );
  }

  /// `Quarantine from list`
  String get g_ui3_asset_quarantine {
    return Intl.message(
      'Quarantine from list',
      name: 'g_ui3_asset_quarantine',
      desc: '',
      args: [],
    );
  }

  /// `Could not save asset display preference.`
  String get g_ui3_asset_save_failed {
    return Intl.message(
      'Could not save asset display preference.',
      name: 'g_ui3_asset_save_failed',
      desc: '',
      args: [],
    );
  }

  /// `Marked for review by you. Long press to review or restore.`
  String get g_ui3_asset_marked_review_hint {
    return Intl.message(
      'Marked for review by you. Long press to review or restore.',
      name: 'g_ui3_asset_marked_review_hint',
      desc: '',
      args: [],
    );
  }

  /// `Hidden and reviewed assets`
  String get g_ui3_asset_hidden_reviewed {
    return Intl.message(
      'Hidden and reviewed assets',
      name: 'g_ui3_asset_hidden_reviewed',
      desc: '',
      args: [],
    );
  }

  /// `Asset display controls`
  String get g_ui3_asset_display_controls {
    return Intl.message(
      'Asset display controls',
      name: 'g_ui3_asset_display_controls',
      desc: '',
      args: [],
    );
  }

  /// `Local user choices only. On-chain balances and approvals are unchanged.`
  String get g_ui3_asset_display_local_note {
    return Intl.message(
      'Local user choices only. On-chain balances and approvals are unchanged.',
      name: 'g_ui3_asset_display_local_note',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get g_ui3_asset_restore {
    return Intl.message(
      'Restore',
      name: 'g_ui3_asset_restore',
      desc: '',
      args: [],
    );
  }

  /// `Could not restore asset display.`
  String get g_ui3_asset_restore_failed {
    return Intl.message(
      'Could not restore asset display.',
      name: 'g_ui3_asset_restore_failed',
      desc: '',
      args: [],
    );
  }

  /// `Hidden`
  String get g_ui3_asset_state_hidden {
    return Intl.message(
      'Hidden',
      name: 'g_ui3_asset_state_hidden',
      desc: '',
      args: [],
    );
  }

  /// `Quarantined`
  String get g_ui3_asset_state_quarantined {
    return Intl.message(
      'Quarantined',
      name: 'g_ui3_asset_state_quarantined',
      desc: '',
      args: [],
    );
  }

  /// `Authorize Falcon wallet operation`
  String get g_ui3_falcon_auth_reason {
    return Intl.message(
      'Authorize Falcon wallet operation',
      name: 'g_ui3_falcon_auth_reason',
      desc: '',
      args: [],
    );
  }

  /// `This network has not enabled Falcon-512 transactions. Offline signing is available.`
  String get g_ui3_falcon_network_not_enabled {
    return Intl.message(
      'This network has not enabled Falcon-512 transactions. Offline signing is available.',
      name: 'g_ui3_falcon_network_not_enabled',
      desc: '',
      args: [],
    );
  }

  /// `Query the previous submission before another payment.`
  String get g_ui3_falcon_query_previous_first {
    return Intl.message(
      'Query the previous submission before another payment.',
      name: 'g_ui3_falcon_query_previous_first',
      desc: '',
      args: [],
    );
  }

  /// `Operation failed. Check inputs, backup password and device authentication. If sending was attempted, query the previous submission before retrying.`
  String get g_ui3_falcon_operation_failed {
    return Intl.message(
      'Operation failed. Check inputs, backup password and device authentication. If sending was attempted, query the previous submission before retrying.',
      name: 'g_ui3_falcon_operation_failed',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Falcon transaction`
  String get g_ui3_falcon_confirm_transaction {
    return Intl.message(
      'Confirm Falcon transaction',
      name: 'g_ui3_falcon_confirm_transaction',
      desc: '',
      args: [],
    );
  }

  /// `Confirm offline signature`
  String get g_ui3_falcon_confirm_offline_signature {
    return Intl.message(
      'Confirm offline signature',
      name: 'g_ui3_falcon_confirm_offline_signature',
      desc: '',
      args: [],
    );
  }

  /// `Sign and send`
  String get g_ui3_falcon_sign_and_send {
    return Intl.message(
      'Sign and send',
      name: 'g_ui3_falcon_sign_and_send',
      desc: '',
      args: [],
    );
  }

  /// `Wallet owner changed`
  String get g_ui3_falcon_owner_changed {
    return Intl.message(
      'Wallet owner changed',
      name: 'g_ui3_falcon_owner_changed',
      desc: '',
      args: [],
    );
  }

  /// `Use only a network that explicitly supports Falcon-512 transactions. Verify the RPC and backup before funding. Falcon keys require a separate encrypted backup; your EVM recovery phrase cannot restore them. If submission is uncertain, query its status before another payment.`
  String get g_ui3_falcon_notice {
    return Intl.message(
      'Use only a network that explicitly supports Falcon-512 transactions. Verify the RPC and backup before funding. Falcon keys require a separate encrypted backup; your EVM recovery phrase cannot restore them. If submission is uncertain, query its status before another payment.',
      name: 'g_ui3_falcon_notice',
      desc: '',
      args: [],
    );
  }

  /// `Falcon native library unavailable`
  String get g_ui3_falcon_library_unavailable {
    return Intl.message(
      'Falcon native library unavailable',
      name: 'g_ui3_falcon_library_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `Create Falcon account`
  String get g_ui3_falcon_create_account {
    return Intl.message(
      'Create Falcon account',
      name: 'g_ui3_falcon_create_account',
      desc: '',
      args: [],
    );
  }

  /// `Public key: {key}`
  String g_ui3_falcon_public_key(Object key) {
    return Intl.message(
      'Public key: $key',
      name: 'g_ui3_falcon_public_key',
      desc: '',
      args: [key],
    );
  }

  /// `Review and sign offline`
  String get g_ui3_falcon_review_sign_offline {
    return Intl.message(
      'Review and sign offline',
      name: 'g_ui3_falcon_review_sign_offline',
      desc: '',
      args: [],
    );
  }

  /// `Review and send`
  String get g_ui3_falcon_review_send {
    return Intl.message(
      'Review and send',
      name: 'g_ui3_falcon_review_send',
      desc: '',
      args: [],
    );
  }

  /// `Query previous submission`
  String get g_ui3_falcon_query_previous {
    return Intl.message(
      'Query previous submission',
      name: 'g_ui3_falcon_query_previous',
      desc: '',
      args: [],
    );
  }

  /// `Backup password (12+ characters)`
  String get g_ui3_falcon_backup_password {
    return Intl.message(
      'Backup password (12+ characters)',
      name: 'g_ui3_falcon_backup_password',
      desc: '',
      args: [],
    );
  }

  /// `Export encrypted backup`
  String get g_ui3_falcon_export_backup {
    return Intl.message(
      'Export encrypted backup',
      name: 'g_ui3_falcon_export_backup',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted backup to restore`
  String get g_ui3_falcon_backup_to_restore {
    return Intl.message(
      'Encrypted backup to restore',
      name: 'g_ui3_falcon_backup_to_restore',
      desc: '',
      args: [],
    );
  }

  /// `Restore Falcon account`
  String get g_ui3_falcon_restore_account {
    return Intl.message(
      'Restore Falcon account',
      name: 'g_ui3_falcon_restore_account',
      desc: '',
      args: [],
    );
  }

  /// `Verify saved backup`
  String get g_ui3_falcon_verify_backup {
    return Intl.message(
      'Verify saved backup',
      name: 'g_ui3_falcon_verify_backup',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted backup verified`
  String get g_ui3_falcon_backup_verified {
    return Intl.message(
      'Encrypted backup verified',
      name: 'g_ui3_falcon_backup_verified',
      desc: '',
      args: [],
    );
  }

  /// `Only use Falcon-enabled N42. Funds sent here on other chains may be lost. No personal_sign, EIP-712 or permit.`
  String get falcon_limits {
    return Intl.message(
      'Only use Falcon-enabled N42. Funds sent here on other chains may be lost. No personal_sign, EIP-712 or permit.',
      name: 'falcon_limits',
      desc: '',
      args: [],
    );
  }

  /// `Resend identical signed transaction`
  String get falcon_replay {
    return Intl.message(
      'Resend identical signed transaction',
      name: 'falcon_replay',
      desc: '',
      args: [],
    );
  }

  /// `Check again with a different RPC host.`
  String get falcon_alternate {
    return Intl.message(
      'Check again with a different RPC host.',
      name: 'falcon_alternate',
      desc: '',
      args: [],
    );
  }

  /// `Nonce used. Record cleared. Verify payment before paying again.`
  String get falcon_consumed {
    return Intl.message(
      'Nonce used. Record cleared. Verify payment before paying again.',
      name: 'falcon_consumed',
      desc: '',
      args: [],
    );
  }

  /// `Address proof`
  String get falcon_proof {
    return Intl.message(
      'Address proof',
      name: 'falcon_proof',
      desc: '',
      args: [],
    );
  }

  /// `New challenge (5 min)`
  String get falcon_challenge {
    return Intl.message(
      'New challenge (5 min)',
      name: 'falcon_challenge',
      desc: '',
      args: [],
    );
  }

  /// `Sign challenge`
  String get falcon_sign_challenge {
    return Intl.message(
      'Sign challenge',
      name: 'falcon_sign_challenge',
      desc: '',
      args: [],
    );
  }

  /// `Verify address proof`
  String get falcon_verify_proof {
    return Intl.message(
      'Verify address proof',
      name: 'falcon_verify_proof',
      desc: '',
      args: [],
    );
  }

  /// `Verify signed transfer`
  String get falcon_verify_transfer {
    return Intl.message(
      'Verify signed transfer',
      name: 'falcon_verify_transfer',
      desc: '',
      args: [],
    );
  }

  /// `Signature verified`
  String get falcon_verified {
    return Intl.message(
      'Signature verified',
      name: 'falcon_verified',
      desc: '',
      args: [],
    );
  }

  /// `Invalid or expired proof or signature`
  String get falcon_invalid {
    return Intl.message(
      'Invalid or expired proof or signature',
      name: 'falcon_invalid',
      desc: '',
      args: [],
    );
  }

  /// `Check network support`
  String get falcon_check_network {
    return Intl.message(
      'Check network support',
      name: 'falcon_check_network',
      desc: '',
      args: [],
    );
  }

  /// `Broadcast signed transfer`
  String get falcon_broadcast {
    return Intl.message(
      'Broadcast signed transfer',
      name: 'falcon_broadcast',
      desc: '',
      args: [],
    );
  }

  /// `Copy result`
  String get g_ui3_falcon_copy_result {
    return Intl.message(
      'Copy result',
      name: 'g_ui3_falcon_copy_result',
      desc: '',
      args: [],
    );
  }

  /// `Account Security`
  String get g_ui3_account_security {
    return Intl.message(
      'Account Security',
      name: 'g_ui3_account_security',
      desc: '',
      args: [],
    );
  }

  /// `Update account email`
  String get g_ui3_update_account_email {
    return Intl.message(
      'Update account email',
      name: 'g_ui3_update_account_email',
      desc: '',
      args: [],
    );
  }

  /// `Turn off this verification?`
  String get g_ui3_turn_off_verification_title {
    return Intl.message(
      'Turn off this verification?',
      name: 'g_ui3_turn_off_verification_title',
      desc: '',
      args: [],
    );
  }

  /// `Its saved setup will be removed. You will need to set it up again to turn it back on.`
  String get g_ui3_turn_off_verification_message {
    return Intl.message(
      'Its saved setup will be removed. You will need to set it up again to turn it back on.',
      name: 'g_ui3_turn_off_verification_message',
      desc: '',
      args: [],
    );
  }

  /// `Turn Off`
  String get g_ui3_turn_off {
    return Intl.message('Turn Off', name: 'g_ui3_turn_off', desc: '', args: []);
  }

  /// `Flashlight`
  String get g_a11y_flashlight {
    return Intl.message(
      'Flashlight',
      name: 'g_a11y_flashlight',
      desc: '',
      args: [],
    );
  }

  /// `Scroll to top`
  String get g_a11y_scroll_to_top {
    return Intl.message(
      'Scroll to top',
      name: 'g_a11y_scroll_to_top',
      desc: '',
      args: [],
    );
  }

  /// `Scroll to bottom`
  String get g_a11y_scroll_to_bottom {
    return Intl.message(
      'Scroll to bottom',
      name: 'g_a11y_scroll_to_bottom',
      desc: '',
      args: [],
    );
  }

  /// `This request points to an untrusted server and was blocked.`
  String get g_ui3_idhub_untrusted_server {
    return Intl.message(
      'This request points to an untrusted server and was blocked.',
      name: 'g_ui3_idhub_untrusted_server',
      desc: '',
      args: [],
    );
  }

  /// `Unlock your wallet, then reopen this request.`
  String get g_ui3_idhub_unlock_wallet {
    return Intl.message(
      'Unlock your wallet, then reopen this request.',
      name: 'g_ui3_idhub_unlock_wallet',
      desc: '',
      args: [],
    );
  }

  /// `This request type does not match the scanned code.`
  String get g_ui3_idhub_type_mismatch {
    return Intl.message(
      'This request type does not match the scanned code.',
      name: 'g_ui3_idhub_type_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `Could not load this request.`
  String get g_ui3_idhub_load_failed {
    return Intl.message(
      'Could not load this request.',
      name: 'g_ui3_idhub_load_failed',
      desc: '',
      args: [],
    );
  }

  /// `Active wallet changed. Reopen this request.`
  String get g_ui3_idhub_wallet_changed {
    return Intl.message(
      'Active wallet changed. Reopen this request.',
      name: 'g_ui3_idhub_wallet_changed',
      desc: '',
      args: [],
    );
  }

  /// `Signing failed. Please try again.`
  String get g_ui3_idhub_sign_failed {
    return Intl.message(
      'Signing failed. Please try again.',
      name: 'g_ui3_idhub_sign_failed',
      desc: '',
      args: [],
    );
  }

  /// `Login Request`
  String get g_ui3_idhub_login_request {
    return Intl.message(
      'Login Request',
      name: 'g_ui3_idhub_login_request',
      desc: '',
      args: [],
    );
  }

  /// `Bind Wallet`
  String get g_ui3_idhub_bind_wallet_title {
    return Intl.message(
      'Bind Wallet',
      name: 'g_ui3_idhub_bind_wallet_title',
      desc: '',
      args: [],
    );
  }

  /// `Approved. Return to the other device.`
  String get g_ui3_idhub_approved {
    return Intl.message(
      'Approved. Return to the other device.',
      name: 'g_ui3_idhub_approved',
      desc: '',
      args: [],
    );
  }

  /// `Wallet bound. Return to the other device.`
  String get g_ui3_idhub_bound {
    return Intl.message(
      'Wallet bound. Return to the other device.',
      name: 'g_ui3_idhub_bound',
      desc: '',
      args: [],
    );
  }

  /// `Approve sign-in with your N42 identity?`
  String get g_ui3_idhub_approve_login_prompt {
    return Intl.message(
      'Approve sign-in with your N42 identity?',
      name: 'g_ui3_idhub_approve_login_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Bind this wallet to your N42 identity?`
  String get g_ui3_idhub_bind_prompt {
    return Intl.message(
      'Bind this wallet to your N42 identity?',
      name: 'g_ui3_idhub_bind_prompt',
      desc: '',
      args: [],
    );
  }

  /// `Request`
  String get g_ui3_idhub_request {
    return Intl.message(
      'Request',
      name: 'g_ui3_idhub_request',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get g_ui3_idhub_sign_in {
    return Intl.message(
      'Sign in',
      name: 'g_ui3_idhub_sign_in',
      desc: '',
      args: [],
    );
  }

  /// `Bind wallet`
  String get g_ui3_idhub_bind_wallet {
    return Intl.message(
      'Bind wallet',
      name: 'g_ui3_idhub_bind_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get g_ui3_idhub_server {
    return Intl.message(
      'Server',
      name: 'g_ui3_idhub_server',
      desc: '',
      args: [],
    );
  }

  /// `Bind`
  String get g_ui3_idhub_bind {
    return Intl.message('Bind', name: 'g_ui3_idhub_bind', desc: '', args: []);
  }

  /// `Export key`
  String get g_a11y_export_key {
    return Intl.message(
      'Export key',
      name: 'g_a11y_export_key',
      desc: '',
      args: [],
    );
  }

  /// `Forward`
  String get g_a11y_forward {
    return Intl.message('Forward', name: 'g_a11y_forward', desc: '', args: []);
  }

  /// `New tab`
  String get g_a11y_new_tab {
    return Intl.message('New tab', name: 'g_a11y_new_tab', desc: '', args: []);
  }

  /// `Previous`
  String get g_a11y_previous {
    return Intl.message(
      'Previous',
      name: 'g_a11y_previous',
      desc: '',
      args: [],
    );
  }

  /// `Stop`
  String get g_a11y_stop {
    return Intl.message('Stop', name: 'g_a11y_stop', desc: '', args: []);
  }

  /// `Swap direction`
  String get g_a11y_swap_direction {
    return Intl.message(
      'Swap direction',
      name: 'g_a11y_swap_direction',
      desc: '',
      args: [],
    );
  }

  /// `Tabs`
  String get g_a11y_tabs {
    return Intl.message('Tabs', name: 'g_a11y_tabs', desc: '', args: []);
  }

  /// `Activation Time`
  String get g_ui3_activation_time {
    return Intl.message(
      'Activation Time',
      name: 'g_ui3_activation_time',
      desc: '',
      args: [],
    );
  }

  /// `Clear cached site data for the browser? Sites may ask you to sign in again.`
  String get g_ui3_clear_browser_cache_confirm {
    return Intl.message(
      'Clear cached site data for the browser? Sites may ask you to sign in again.',
      name: 'g_ui3_clear_browser_cache_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Close all tabs?`
  String get g_ui3_close_all_tabs_confirm {
    return Intl.message(
      'Close all tabs?',
      name: 'g_ui3_close_all_tabs_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Clear recent searches?`
  String get g_ui3_clear_search_history_title {
    return Intl.message(
      'Clear recent searches?',
      name: 'g_ui3_clear_search_history_title',
      desc: '',
      args: [],
    );
  }

  /// `Remove this recent search?`
  String get g_ui3_remove_search_history_title {
    return Intl.message(
      'Remove this recent search?',
      name: 'g_ui3_remove_search_history_title',
      desc: '',
      args: [],
    );
  }

  /// `Data`
  String get g_ui3_data {
    return Intl.message('Data', name: 'g_ui3_data', desc: '', args: []);
  }

  /// `Delete this bookmark?`
  String get g_ui3_delete_bookmark_confirm {
    return Intl.message(
      'Delete this bookmark?',
      name: 'g_ui3_delete_bookmark_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Delete this validator key from this device? Make sure you have a backup.`
  String get g_ui3_delete_validator_key_confirm {
    return Intl.message(
      'Delete this validator key from this device? Make sure you have a backup.',
      name: 'g_ui3_delete_validator_key_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Please enable Bluetooth in your device settings to connect to your hardware wallet.`
  String get g_ui3_hw_bt_disabled_message {
    return Intl.message(
      'Please enable Bluetooth in your device settings to connect to your hardware wallet.',
      name: 'g_ui3_hw_bt_disabled_message',
      desc: '',
      args: [],
    );
  }

  /// `Bluetooth Disabled`
  String get g_ui3_hw_bt_disabled_title {
    return Intl.message(
      'Bluetooth Disabled',
      name: 'g_ui3_hw_bt_disabled_title',
      desc: '',
      args: [],
    );
  }

  /// `Please grant Bluetooth permission to scan for hardware wallets.`
  String get g_ui3_hw_bt_permission_message {
    return Intl.message(
      'Please grant Bluetooth permission to scan for hardware wallets.',
      name: 'g_ui3_hw_bt_permission_message',
      desc: '',
      args: [],
    );
  }

  /// `Bluetooth Permission Required`
  String get g_ui3_hw_bt_permission_title {
    return Intl.message(
      'Bluetooth Permission Required',
      name: 'g_ui3_hw_bt_permission_title',
      desc: '',
      args: [],
    );
  }

  /// `{count} device(s) found`
  String g_ui3_hw_devices_found(Object count) {
    return Intl.message(
      '$count device(s) found',
      name: 'g_ui3_hw_devices_found',
      desc: '',
      args: [count],
    );
  }

  /// `Ledger Device`
  String get g_ui3_hw_ledger_device {
    return Intl.message(
      'Ledger Device',
      name: 'g_ui3_hw_ledger_device',
      desc: '',
      args: [],
    );
  }

  /// `No devices found`
  String get g_ui3_hw_no_devices {
    return Intl.message(
      'No devices found',
      name: 'g_ui3_hw_no_devices',
      desc: '',
      args: [],
    );
  }

  /// `Scan Again`
  String get g_ui3_hw_scan_again {
    return Intl.message(
      'Scan Again',
      name: 'g_ui3_hw_scan_again',
      desc: '',
      args: [],
    );
  }

  /// `Search complete`
  String get g_ui3_hw_search_complete {
    return Intl.message(
      'Search complete',
      name: 'g_ui3_hw_search_complete',
      desc: '',
      args: [],
    );
  }

  /// `Searching for devices...`
  String get g_ui3_hw_searching {
    return Intl.message(
      'Searching for devices...',
      name: 'g_ui3_hw_searching',
      desc: '',
      args: [],
    );
  }

  /// `Stop Scanning`
  String get g_ui3_hw_stop_scan {
    return Intl.message(
      'Stop Scanning',
      name: 'g_ui3_hw_stop_scan',
      desc: '',
      args: [],
    );
  }

  /// `Beauty & filters`
  String get g_ui3_live_beauty {
    return Intl.message(
      'Beauty & filters',
      name: 'g_ui3_live_beauty',
      desc: '',
      args: [],
    );
  }

  /// `Reset to original`
  String get g_ui3_live_beauty_reset {
    return Intl.message(
      'Reset to original',
      name: 'g_ui3_live_beauty_reset',
      desc: '',
      args: [],
    );
  }

  /// `Brighten`
  String get g_ui3_live_brighten {
    return Intl.message(
      'Brighten',
      name: 'g_ui3_live_brighten',
      desc: '',
      args: [],
    );
  }

  /// `Tap Refresh to load live rooms`
  String get g_ui3_live_browse_hint {
    return Intl.message(
      'Tap Refresh to load live rooms',
      name: 'g_ui3_live_browse_hint',
      desc: '',
      args: [],
    );
  }

  /// `Browse live rooms`
  String get g_ui3_live_browse_title {
    return Intl.message(
      'Browse live rooms',
      name: 'g_ui3_live_browse_title',
      desc: '',
      args: [],
    );
  }

  /// `Not enough coins. Top up first.`
  String get g_ui3_live_coins_insufficient {
    return Intl.message(
      'Not enough coins. Top up first.',
      name: 'g_ui3_live_coins_insufficient',
      desc: '',
      args: [],
    );
  }

  /// `Connecting…`
  String get g_ui3_live_connecting {
    return Intl.message(
      'Connecting…',
      name: 'g_ui3_live_connecting',
      desc: '',
      args: [],
    );
  }

  /// `No live rooms`
  String get g_ui3_live_empty {
    return Intl.message(
      'No live rooms',
      name: 'g_ui3_live_empty',
      desc: '',
      args: [],
    );
  }

  /// `End live`
  String get g_ui3_live_end {
    return Intl.message('End live', name: 'g_ui3_live_end', desc: '', args: []);
  }

  /// `End this live stream? Viewers will be disconnected.`
  String get g_ui3_live_end_confirm {
    return Intl.message(
      'End this live stream? Viewers will be disconnected.',
      name: 'g_ui3_live_end_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Enter`
  String get g_ui3_live_enter {
    return Intl.message('Enter', name: 'g_ui3_live_enter', desc: '', args: []);
  }

  /// `Filter`
  String get g_ui3_live_filter {
    return Intl.message(
      'Filter',
      name: 'g_ui3_live_filter',
      desc: '',
      args: [],
    );
  }

  /// `Cool`
  String get g_ui3_live_filter_cool {
    return Intl.message(
      'Cool',
      name: 'g_ui3_live_filter_cool',
      desc: '',
      args: [],
    );
  }

  /// `Mono`
  String get g_ui3_live_filter_mono {
    return Intl.message(
      'Mono',
      name: 'g_ui3_live_filter_mono',
      desc: '',
      args: [],
    );
  }

  /// `{name} filter`
  String g_ui3_live_filter_named(Object name) {
    return Intl.message(
      '$name filter',
      name: 'g_ui3_live_filter_named',
      desc: '',
      args: [name],
    );
  }

  /// `Natural`
  String get g_ui3_live_filter_natural {
    return Intl.message(
      'Natural',
      name: 'g_ui3_live_filter_natural',
      desc: '',
      args: [],
    );
  }

  /// `Original`
  String get g_ui3_live_filter_original {
    return Intl.message(
      'Original',
      name: 'g_ui3_live_filter_original',
      desc: '',
      args: [],
    );
  }

  /// `Vivid`
  String get g_ui3_live_filter_vivid {
    return Intl.message(
      'Vivid',
      name: 'g_ui3_live_filter_vivid',
      desc: '',
      args: [],
    );
  }

  /// `Warm`
  String get g_ui3_live_filter_warm {
    return Intl.message(
      'Warm',
      name: 'g_ui3_live_filter_warm',
      desc: '',
      args: [],
    );
  }

  /// `Gift`
  String get g_ui3_live_gift {
    return Intl.message('Gift', name: 'g_ui3_live_gift', desc: '', args: []);
  }

  /// `Cheers`
  String get g_ui3_live_gift_cheers {
    return Intl.message(
      'Cheers',
      name: 'g_ui3_live_gift_cheers',
      desc: '',
      args: [],
    );
  }

  /// `Crown`
  String get g_ui3_live_gift_crown {
    return Intl.message(
      'Crown',
      name: 'g_ui3_live_gift_crown',
      desc: '',
      args: [],
    );
  }

  /// `Diamond`
  String get g_ui3_live_gift_diamond {
    return Intl.message(
      'Diamond',
      name: 'g_ui3_live_gift_diamond',
      desc: '',
      args: [],
    );
  }

  /// `Rocket`
  String get g_ui3_live_gift_rocket {
    return Intl.message(
      'Rocket',
      name: 'g_ui3_live_gift_rocket',
      desc: '',
      args: [],
    );
  }

  /// `Rose`
  String get g_ui3_live_gift_rose {
    return Intl.message(
      'Rose',
      name: 'g_ui3_live_gift_rose',
      desc: '',
      args: [],
    );
  }

  /// `{name} sent {gift}`
  String g_ui3_live_gift_sent(Object name, Object gift) {
    return Intl.message(
      '$name sent $gift',
      name: 'g_ui3_live_gift_sent',
      desc: '',
      args: [name, gift],
    );
  }

  /// `Hold to view original`
  String get g_ui3_live_hold_compare {
    return Intl.message(
      'Hold to view original',
      name: 'g_ui3_live_hold_compare',
      desc: '',
      args: [],
    );
  }

  /// `Like`
  String get g_ui3_live_like {
    return Intl.message('Like', name: 'g_ui3_live_like', desc: '', args: []);
  }

  /// `Live streams`
  String get g_ui3_live_list {
    return Intl.message(
      'Live streams',
      name: 'g_ui3_live_list',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load: {reason}`
  String g_ui3_live_load_failed(Object reason) {
    return Intl.message(
      'Failed to load: $reason',
      name: 'g_ui3_live_load_failed',
      desc: '',
      args: [reason],
    );
  }

  /// `Mute`
  String get g_ui3_live_mute {
    return Intl.message('Mute', name: 'g_ui3_live_mute', desc: '', args: []);
  }

  /// `Pause video`
  String get g_ui3_live_pause_video {
    return Intl.message(
      'Pause video',
      name: 'g_ui3_live_pause_video',
      desc: '',
      args: [],
    );
  }

  /// `Camera and microphone access is required to go live`
  String get g_ui3_live_permission_required {
    return Intl.message(
      'Camera and microphone access is required to go live',
      name: 'g_ui3_live_permission_required',
      desc: '',
      args: [],
    );
  }

  /// `Resume video`
  String get g_ui3_live_resume_video {
    return Intl.message(
      'Resume video',
      name: 'g_ui3_live_resume_video',
      desc: '',
      args: [],
    );
  }

  /// `Room ID copied`
  String get g_ui3_live_room_id_copied {
    return Intl.message(
      'Room ID copied',
      name: 'g_ui3_live_room_id_copied',
      desc: '',
      args: [],
    );
  }

  /// `Rosy`
  String get g_ui3_live_rosy {
    return Intl.message('Rosy', name: 'g_ui3_live_rosy', desc: '', args: []);
  }

  /// `Say something…`
  String get g_ui3_live_say_something {
    return Intl.message(
      'Say something…',
      name: 'g_ui3_live_say_something',
      desc: '',
      args: [],
    );
  }

  /// `Send a gift`
  String get g_ui3_live_send_gift {
    return Intl.message(
      'Send a gift',
      name: 'g_ui3_live_send_gift',
      desc: '',
      args: [],
    );
  }

  /// `Smooth`
  String get g_ui3_live_smooth {
    return Intl.message(
      'Smooth',
      name: 'g_ui3_live_smooth',
      desc: '',
      args: [],
    );
  }

  /// `Go live`
  String get g_ui3_live_start {
    return Intl.message(
      'Go live',
      name: 'g_ui3_live_start',
      desc: '',
      args: [],
    );
  }

  /// `Starting…`
  String get g_ui3_live_starting {
    return Intl.message(
      'Starting…',
      name: 'g_ui3_live_starting',
      desc: '',
      args: [],
    );
  }

  /// `Switch camera`
  String get g_ui3_live_switch_camera {
    return Intl.message(
      'Switch camera',
      name: 'g_ui3_live_switch_camera',
      desc: '',
      args: [],
    );
  }

  /// `Top up`
  String get g_ui3_live_top_up {
    return Intl.message(
      'Top up',
      name: 'g_ui3_live_top_up',
      desc: '',
      args: [],
    );
  }

  /// `Turn off flashlight`
  String get g_ui3_live_torch_off {
    return Intl.message(
      'Turn off flashlight',
      name: 'g_ui3_live_torch_off',
      desc: '',
      args: [],
    );
  }

  /// `Turn on flashlight`
  String get g_ui3_live_torch_on {
    return Intl.message(
      'Turn on flashlight',
      name: 'g_ui3_live_torch_on',
      desc: '',
      args: [],
    );
  }

  /// `Switch to a rear camera that supports the flashlight`
  String get g_ui3_live_torch_unsupported {
    return Intl.message(
      'Switch to a rear camera that supports the flashlight',
      name: 'g_ui3_live_torch_unsupported',
      desc: '',
      args: [],
    );
  }

  /// `Unmute`
  String get g_ui3_live_unmute {
    return Intl.message(
      'Unmute',
      name: 'g_ui3_live_unmute',
      desc: '',
      args: [],
    );
  }

  /// `{name} joined`
  String g_ui3_live_user_joined(Object name) {
    return Intl.message(
      '$name joined',
      name: 'g_ui3_live_user_joined',
      desc: '',
      args: [name],
    );
  }

  /// `Video is unavailable. Other live features still work.`
  String get g_ui3_live_video_unavailable {
    return Intl.message(
      'Video is unavailable. Other live features still work.',
      name: 'g_ui3_live_video_unavailable',
      desc: '',
      args: [],
    );
  }

  /// `{count} viewers`
  String g_ui3_live_viewers(Object count) {
    return Intl.message(
      '$count viewers',
      name: 'g_ui3_live_viewers',
      desc: '',
      args: [count],
    );
  }

  /// `Waiting for video…`
  String get g_ui3_live_waiting_video {
    return Intl.message(
      'Waiting for video…',
      name: 'g_ui3_live_waiting_video',
      desc: '',
      args: [],
    );
  }

  /// `Method`
  String get g_ui3_method {
    return Intl.message('Method', name: 'g_ui3_method', desc: '', args: []);
  }

  /// `Awaiting result`
  String get g_ui3_pred_awaiting {
    return Intl.message(
      'Awaiting result',
      name: 'g_ui3_pred_awaiting',
      desc: '',
      args: [],
    );
  }

  /// `Claim refund`
  String get g_ui3_pred_claim_refund {
    return Intl.message(
      'Claim refund',
      name: 'g_ui3_pred_claim_refund',
      desc: '',
      args: [],
    );
  }

  /// `Closed`
  String get g_ui3_pred_closed {
    return Intl.message(
      'Closed',
      name: 'g_ui3_pred_closed',
      desc: '',
      args: [],
    );
  }

  /// `Closes in {time}`
  String g_ui3_pred_closes_in(Object time) {
    return Intl.message(
      'Closes in $time',
      name: 'g_ui3_pred_closes_in',
      desc: '',
      args: [time],
    );
  }

  /// `Held {shares}`
  String g_ui3_pred_held(Object shares) {
    return Intl.message(
      'Held $shares',
      name: 'g_ui3_pred_held',
      desc: '',
      args: [shares],
    );
  }

  /// `Redeem winnings`
  String get g_ui3_pred_redeem_winnings {
    return Intl.message(
      'Redeem winnings',
      name: 'g_ui3_pred_redeem_winnings',
      desc: '',
      args: [],
    );
  }

  /// `Resolve`
  String get g_ui3_pred_resolve {
    return Intl.message(
      'Resolve',
      name: 'g_ui3_pred_resolve',
      desc: '',
      args: [],
    );
  }

  /// `Volume {amount} {symbol}`
  String g_ui3_pred_volume(Object amount, Object symbol) {
    return Intl.message(
      'Volume $amount $symbol',
      name: 'g_ui3_pred_volume',
      desc: '',
      args: [amount, symbol],
    );
  }

  /// `Failed to send. Please try again.`
  String get g_ui3_send_failed_retry {
    return Intl.message(
      'Failed to send. Please try again.',
      name: 'g_ui3_send_failed_retry',
      desc: '',
      args: [],
    );
  }

  /// `Stake {amount} {symbol} with {protocol}? This sends an on-chain transaction from your wallet.`
  String g_ui3_stake_confirm_message(
    Object amount,
    Object symbol,
    Object protocol,
  ) {
    return Intl.message(
      'Stake $amount $symbol with $protocol? This sends an on-chain transaction from your wallet.',
      name: 'g_ui3_stake_confirm_message',
      desc: '',
      args: [amount, symbol, protocol],
    );
  }

  /// `Unknown`
  String get g_ui3_unknown {
    return Intl.message('Unknown', name: 'g_ui3_unknown', desc: '', args: []);
  }

  /// `Uptime`
  String get g_ui3_uptime {
    return Intl.message('Uptime', name: 'g_ui3_uptime', desc: '', args: []);
  }

  /// `WS Status`
  String get g_ui3_ws_status {
    return Intl.message(
      'WS Status',
      name: 'g_ui3_ws_status',
      desc: '',
      args: [],
    );
  }

  /// `The site's token details differ from the contract. The values shown were read from the contract.`
  String get g_ui3_watch_asset_mismatch {
    return Intl.message(
      'The site\'s token details differ from the contract. The values shown were read from the contract.',
      name: 'g_ui3_watch_asset_mismatch',
      desc: '',
      args: [],
    );
  }

  /// `A malicious network can show false balances and record your activity. Only add networks you trust.`
  String get g_ui3_add_network_warning {
    return Intl.message(
      'A malicious network can show false balances and record your activity. Only add networks you trust.',
      name: 'g_ui3_add_network_warning',
      desc: '',
      args: [],
    );
  }

  /// `Token approvals`
  String get g_ui3_approvals_title {
    return Intl.message(
      'Token approvals',
      name: 'g_ui3_approvals_title',
      desc: '',
      args: [],
    );
  }

  /// `Checks your tokens against common DEX, aggregator and NFT marketplace contracts.`
  String get g_ui3_approvals_scope {
    return Intl.message(
      'Checks your tokens against common DEX, aggregator and NFT marketplace contracts.',
      name: 'g_ui3_approvals_scope',
      desc: '',
      args: [],
    );
  }

  /// `No approvals to these contracts.`
  String get g_ui3_approvals_empty {
    return Intl.message(
      'No approvals to these contracts.',
      name: 'g_ui3_approvals_empty',
      desc: '',
      args: [],
    );
  }

  /// `Unlimited`
  String get g_ui3_approvals_unlimited {
    return Intl.message(
      'Unlimited',
      name: 'g_ui3_approvals_unlimited',
      desc: '',
      args: [],
    );
  }

  /// `Revoke`
  String get g_ui3_approvals_revoke {
    return Intl.message(
      'Revoke',
      name: 'g_ui3_approvals_revoke',
      desc: '',
      args: [],
    );
  }

  /// `Revoke {spender}'s permission to spend your {token}? This sends a transaction and costs gas.`
  String g_ui3_approvals_revoke_confirm(Object spender, Object token) {
    return Intl.message(
      'Revoke $spender\'s permission to spend your $token? This sends a transaction and costs gas.',
      name: 'g_ui3_approvals_revoke_confirm',
      desc: '',
      args: [spender, token],
    );
  }

  /// `Could not check approvals on this network.`
  String get g_ui3_approvals_failed {
    return Intl.message(
      'Could not check approvals on this network.',
      name: 'g_ui3_approvals_failed',
      desc: '',
      args: [],
    );
  }

  /// `Estimated balance changes`
  String get g_key_sim_balance_changes {
    return Intl.message(
      'Estimated balance changes',
      name: 'g_key_sim_balance_changes',
      desc: '',
      args: [],
    );
  }

  /// `{amount} BTC is on {count} other addresses of this wallet (for example change addresses created by another app). This app only manages its first address.`
  String g_ui3_btc_other_addresses(Object amount, Object count) {
    return Intl.message(
      '$amount BTC is on $count other addresses of this wallet (for example change addresses created by another app). This app only manages its first address.',
      name: 'g_ui3_btc_other_addresses',
      desc: '',
      args: [amount, count],
    );
  }

  /// `Memo is too long: at most {max} bytes (a Chinese character counts as 3).`
  String g_key_send_memo_too_long(int max) {
    return Intl.message(
      'Memo is too long: at most $max bytes (a Chinese character counts as 3).',
      name: 'g_key_send_memo_too_long',
      desc: '',
      args: [max],
    );
  }

  /// `Sending {symbol} needs at least {amount} TON in this wallet for network fees. Unused TON is refunded.`
  String g_key_ton_jetton_fee_needed(String symbol, String amount) {
    return Intl.message(
      'Sending $symbol needs at least $amount TON in this wallet for network fees. Unused TON is refunded.',
      name: 'g_key_ton_jetton_fee_needed',
      desc: '',
      args: [symbol, amount],
    );
  }

  /// `This address is a token (jetton) wallet contract, not a TON wallet. Tokens sent to it cannot be recovered. Enter the recipient's TON wallet address.`
  String get g_key_ton_recipient_is_jetton_wallet {
    return Intl.message(
      'This address is a token (jetton) wallet contract, not a TON wallet. Tokens sent to it cannot be recovered. Enter the recipient\'s TON wallet address.',
      name: 'g_key_ton_recipient_is_jetton_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Auto-connect only to verified DApps; signing always asks for confirmation`
  String get g_browser_auto_connect_desc {
    return Intl.message(
      'Auto-connect only to verified DApps; signing always asks for confirmation',
      name: 'g_browser_auto_connect_desc',
      desc: '',
      args: [],
    );
  }

  /// `Connections & security`
  String get g_browser_connections_section {
    return Intl.message(
      'Connections & security',
      name: 'g_browser_connections_section',
      desc: '',
      args: [],
    );
  }

  /// `Review and revoke site access`
  String get g_browser_connected_dapps_desc {
    return Intl.message(
      'Review and revoke site access',
      name: 'g_browser_connected_dapps_desc',
      desc: '',
      args: [],
    );
  }

  /// `In-browser sites`
  String get g_browser_in_browser_sites {
    return Intl.message(
      'In-browser sites',
      name: 'g_browser_in_browser_sites',
      desc: '',
      args: [],
    );
  }

  /// `No connected DApps`
  String get g_browser_no_connections {
    return Intl.message(
      'No connected DApps',
      name: 'g_browser_no_connections',
      desc: '',
      args: [],
    );
  }

  /// `Revoke this site's access? It will need to ask again before seeing your wallet address.`
  String get g_browser_revoke_origin_confirm {
    return Intl.message(
      'Revoke this site\'s access? It will need to ask again before seeing your wallet address.',
      name: 'g_browser_revoke_origin_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Revoke access for all connected in-browser sites?`
  String get g_browser_revoke_all_confirm {
    return Intl.message(
      'Revoke access for all connected in-browser sites?',
      name: 'g_browser_revoke_all_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Privacy & data`
  String get g_browser_privacy_section {
    return Intl.message(
      'Privacy & data',
      name: 'g_browser_privacy_section',
      desc: '',
      args: [],
    );
  }

  /// `Clear browsing data`
  String get g_browser_clear_data_title {
    return Intl.message(
      'Clear browsing data',
      name: 'g_browser_clear_data_title',
      desc: '',
      args: [],
    );
  }

  /// `Choose what to remove from this browser`
  String get g_browser_clear_data_desc {
    return Intl.message(
      'Choose what to remove from this browser',
      name: 'g_browser_clear_data_desc',
      desc: '',
      args: [],
    );
  }

  /// `Cached files`
  String get g_browser_data_cache {
    return Intl.message(
      'Cached files',
      name: 'g_browser_data_cache',
      desc: '',
      args: [],
    );
  }

  /// `Cookies and site storage`
  String get g_browser_data_cookies {
    return Intl.message(
      'Cookies and site storage',
      name: 'g_browser_data_cookies',
      desc: '',
      args: [],
    );
  }

  /// `Search history`
  String get g_browser_data_search_history {
    return Intl.message(
      'Search history',
      name: 'g_browser_data_search_history',
      desc: '',
      args: [],
    );
  }

  /// `Select at least one item to clear`
  String get g_browser_select_data_hint {
    return Intl.message(
      'Select at least one item to clear',
      name: 'g_browser_select_data_hint',
      desc: '',
      args: [],
    );
  }

  /// `Ascending`
  String get g_wallet_sort_ascending {
    return Intl.message(
      'Ascending',
      name: 'g_wallet_sort_ascending',
      desc: '',
      args: [],
    );
  }

  /// `Descending`
  String get g_wallet_sort_descending {
    return Intl.message(
      'Descending',
      name: 'g_wallet_sort_descending',
      desc: '',
      args: [],
    );
  }

  /// `Not sorted`
  String get g_wallet_sort_none {
    return Intl.message(
      'Not sorted',
      name: 'g_wallet_sort_none',
      desc: '',
      args: [],
    );
  }

  /// `Protection status`
  String get g_security_overview_title {
    return Intl.message(
      'Protection status',
      name: 'g_security_overview_title',
      desc: '',
      args: [],
    );
  }

  /// `On`
  String get g_security_status_on {
    return Intl.message('On', name: 'g_security_status_on', desc: '', args: []);
  }

  /// `Off`
  String get g_security_status_off {
    return Intl.message(
      'Off',
      name: 'g_security_status_off',
      desc: '',
      args: [],
    );
  }

  /// `Enable Touch ID and Face ID first to unlock these options`
  String get g_security_enable_face_first {
    return Intl.message(
      'Enable Touch ID and Face ID first to unlock these options',
      name: 'g_security_enable_face_first',
      desc: '',
      args: [],
    );
  }

  /// `Browser & DApp security`
  String get g_security_browser_section {
    return Intl.message(
      'Browser & DApp security',
      name: 'g_security_browser_section',
      desc: '',
      args: [],
    );
  }

  /// `Phishing protection`
  String get g_security_phishing_title {
    return Intl.message(
      'Phishing protection',
      name: 'g_security_phishing_title',
      desc: '',
      args: [],
    );
  }

  /// `Block known phishing sites in the browser and DApps`
  String get g_security_phishing_desc {
    return Intl.message(
      'Block known phishing sites in the browser and DApps',
      name: 'g_security_phishing_desc',
      desc: '',
      args: [],
    );
  }

  /// `Auto-lock on background`
  String get g_security_auto_lock_setting_title {
    return Intl.message(
      'Auto-lock on background',
      name: 'g_security_auto_lock_setting_title',
      desc: '',
      args: [],
    );
  }

  /// `Require biometric unlock when returning to the app`
  String get g_security_auto_lock_setting_desc {
    return Intl.message(
      'Require biometric unlock when returning to the app',
      name: 'g_security_auto_lock_setting_desc',
      desc: '',
      args: [],
    );
  }

  /// `Connected DApps`
  String get g_security_connected_dapps_title {
    return Intl.message(
      'Connected DApps',
      name: 'g_security_connected_dapps_title',
      desc: '',
      args: [],
    );
  }

  /// `Review and revoke site access`
  String get g_security_connected_dapps_desc {
    return Intl.message(
      'Review and revoke site access',
      name: 'g_security_connected_dapps_desc',
      desc: '',
      args: [],
    );
  }

  /// `Wallet locked`
  String get g_security_auto_lock_title {
    return Intl.message(
      'Wallet locked',
      name: 'g_security_auto_lock_title',
      desc: '',
      args: [],
    );
  }

  /// `Unlock with Touch ID / Face ID to continue.`
  String get g_security_auto_lock_message {
    return Intl.message(
      'Unlock with Touch ID / Face ID to continue.',
      name: 'g_security_auto_lock_message',
      desc: '',
      args: [],
    );
  }

  /// `Unlock`
  String get g_security_auto_lock_unlock {
    return Intl.message(
      'Unlock',
      name: 'g_security_auto_lock_unlock',
      desc: '',
      args: [],
    );
  }

  /// `Chat ID`
  String get g_drawer_chat_id {
    return Intl.message(
      'Chat ID',
      name: 'g_drawer_chat_id',
      desc: '',
      args: [],
    );
  }

  /// `Share your Chat ID so friends can find you`
  String get g_drawer_chat_invite_hint {
    return Intl.message(
      'Share your Chat ID so friends can find you',
      name: 'g_drawer_chat_invite_hint',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'bn'),
      Locale.fromSubtags(languageCode: 'cs'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'es', countryCode: 'ES'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'id'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'mr'),
      Locale.fromSubtags(languageCode: 'pl'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'pt', countryCode: 'BR'),
      Locale.fromSubtags(languageCode: 'qps'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'sw'),
      Locale.fromSubtags(languageCode: 'ta'),
      Locale.fromSubtags(languageCode: 'te'),
      Locale.fromSubtags(languageCode: 'tr'),
      Locale.fromSubtags(languageCode: 'uk'),
      Locale.fromSubtags(languageCode: 'ur'),
      Locale.fromSubtags(languageCode: 'vi'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
