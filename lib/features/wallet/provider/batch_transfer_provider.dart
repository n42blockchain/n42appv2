// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/foundation.dart';

import '../services/batch_submission_journal.dart';

import 'package:n42_wallet/features/wallet/api/batch_transfer_api.dart';
import 'package:n42_wallet/features/wallet/data/transaction_history_csv.dart';
import 'package:n42_wallet/features/wallet/models/batch_transfer_model.dart';

/// 批量转账状态
enum BatchTransferState {
  initial,
  parsing,
  ready,
  estimatingGas,
  gasEstimated,
  confirming,
  signing,
  broadcasting,
  awaitingConfirmation,
  success,
  error,
}

/// 批量转账 Provider
class BatchTransferProvider extends ChangeNotifier {
  BatchTransferProvider({BatchTransferApi? api})
    : _api = api ?? BatchTransferApi();
  final BatchTransferApi _api;
  final _journal = BatchSubmissionJournal();
  bool _disposed = false;

  int get transactionRevision => _quoteRevision;
  bool isTransactionCurrent(int revision) =>
      !_disposed && revision == _quoteRevision;

  int _quoteRevision = 0;

  /// Rows are keyed by id: never reuse one after a removal or an import.
  int _nextItemId = 0;

  @override
  void notifyListeners() {
    if (_disposed) return;
    super.notifyListeners();
  }

  BatchTransferState _state = BatchTransferState.initial;
  BatchTransferState get state => _state;

  List<BatchTransferItem> _items = [];
  List<BatchTransferItem> get items => List.unmodifiable(_items);

  List<String> _parseErrors = [];
  List<String> get parseErrors => _parseErrors;

  BatchGasEstimate? _gasEstimate;
  BatchGasEstimate? get gasEstimate => _gasEstimate;

  String _chainSymbol = '';
  String get chainSymbol => _chainSymbol;

  String _rpcUrl = '';
  int _chainId = 1;

  String? _tokenAddress;
  String _tokenSymbol = '';
  int _decimals = 18;
  String get tokenSymbol => _tokenSymbol;

  String _fromAddress = '';
  String get fromAddress => _fromAddress;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  String? _txHash;
  String? get txHash => _txHash;

  // 缓存总额，避免 addItem 时 O(n²) 重复求和
  BigInt _cachedTotalAmount = BigInt.zero;
  BigInt get totalAmount => _cachedTotalAmount;
  int get recipientCount => _items.length;
  bool get isNativeToken => _tokenAddress == null || _tokenAddress!.isEmpty;
  bool get supportsMulticall => _api.supportsMulticall(_chainSymbol);

  /// 初始化
  void initialize({
    required String chainSymbol,
    required String rpcUrl,
    required int chainId,
    required String fromAddress,
    String? tokenAddress,
    required String tokenSymbol,
    required int decimals,
  }) {
    _quoteRevision++;
    _chainSymbol = chainSymbol;
    _rpcUrl = rpcUrl;
    _chainId = chainId;
    _fromAddress = fromAddress;
    _tokenAddress = tokenAddress;
    _tokenSymbol = tokenSymbol;
    _decimals = decimals;
    _state = BatchTransferState.initial;
    _items = [];
    _cachedTotalAmount = BigInt.zero;
    _parseErrors = [];
    _gasEstimate = null;
    _errorMessage = null;
    _txHash = null;
    notifyListeners();
  }

  /// 解析 CSV 内容
  Future<void> parseCsv(String csvContent) async {
    _invalidateGasEstimate();
    _state = BatchTransferState.parsing;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = _api.parseCsv(csvContent, _decimals);
      _items = result.items;
      // Imported ids are 'item_<line>', at most the line count.
      _nextItemId = result.totalLines + 1;
      _cachedTotalAmount = result.items.fold(
        BigInt.zero,
        (s, i) => s + i.amount,
      );
      _parseErrors = result.errors;

      if (result.success) {
        _state = BatchTransferState.ready;
      } else {
        _state = BatchTransferState.error;
        _errorMessage = 'Failed to parse CSV: ${result.errors.join(', ')}';
      }
    } catch (e) {
      _state = BatchTransferState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  /// 手动添加转账项
  void addItem(String toAddress, BigInt amount, {String? memo}) {
    _items.add(
      BatchTransferItem(
        id: 'item_${_nextItemId++}',
        toAddress: toAddress,
        amount: amount,
        memo: memo,
      ),
    );
    _cachedTotalAmount += amount;

    if (_state == BatchTransferState.initial) {
      _state = BatchTransferState.ready;
    }
    _invalidateGasEstimate();
    notifyListeners();
  }

  /// 移除转账项
  void removeItem(int index) {
    if (index < 0 || index >= _items.length) return;

    _cachedTotalAmount -= _items[index].amount;
    _items.removeAt(index);

    if (_items.isEmpty) {
      _state = BatchTransferState.initial;
    }
    _invalidateGasEstimate();
    notifyListeners();
  }

  /// 清除所有项目
  void clearItems() {
    _resetSharedState();
    notifyListeners();
  }

  /// 更新转账项金额
  void updateItemAmount(int index, BigInt newAmount) {
    if (index < 0 || index >= _items.length) return;

    _cachedTotalAmount = _cachedTotalAmount - _items[index].amount + newAmount;
    _items[index] = BatchTransferItem(
      id: _items[index].id,
      toAddress: _items[index].toAddress,
      amount: newAmount,
      memo: _items[index].memo,
    );
    _invalidateGasEstimate();
    notifyListeners();
  }

  /// 估算 Gas
  Future<void> estimateGas() async {
    if (_items.isEmpty) {
      _errorMessage = 'No transfer items';
      return;
    }

    final revision = ++_quoteRevision;
    _gasEstimate = null;
    _state = BatchTransferState.estimatingGas;
    _errorMessage = null;
    notifyListeners();

    try {
      final quote = await _api.getGasEstimate(
        rpcUrl: _rpcUrl,
        chainSymbol: _chainSymbol,
        fromAddress: _fromAddress,
        tokenAddress: _tokenAddress,
        items: _items,
      );
      if (_disposed || revision != _quoteRevision) return;
      _gasEstimate = quote;
      _state = BatchTransferState.gasEstimated;
    } catch (e) {
      if (_disposed || revision != _quoteRevision) return;
      _state = BatchTransferState.error;
      _gasEstimate = null;
      _errorMessage = 'Failed to estimate gas: $e';
    }

    notifyListeners();
  }

  /// 构建交易
  Future<Map<String, dynamic>?> buildTransaction() async {
    if (_gasEstimate == null) {
      await estimateGas();
      if (_gasEstimate == null) return null;
    }

    final revision = _quoteRevision;
    _state = BatchTransferState.confirming;
    notifyListeners();

    try {
      await _api.validateNetwork(_rpcUrl, _chainId, _chainSymbol);
      if (!isTransactionCurrent(revision)) return null;
      final nonce = await _api.getNonce(_rpcUrl, _fromAddress);
      if (_disposed || revision != _quoteRevision || _gasEstimate == null) {
        return null;
      }
      final result = await _api.buildBatchTransaction(
        chainSymbol: _chainSymbol,
        fromAddress: _fromAddress,
        tokenAddress: _tokenAddress,
        items: _items,
        gasLimit: _gasEstimate!.gasLimit,
        nonce: nonce,
        chainId: _chainId,
        gasPrice: _gasEstimate!.isEip1559 ? null : _gasEstimate!.gasPrice,
        maxFeePerGas: _gasEstimate!.maxFeePerGas,
        maxPriorityFeePerGas: _gasEstimate!.maxPriorityFeePerGas,
      );

      if (_disposed || revision != _quoteRevision) return null;
      if (result.error) {
        _errorMessage =
            result.data?.toString() ?? 'Failed to build transaction';
        _state = BatchTransferState.error;
        notifyListeners();
        return null;
      }

      final payload = result.data;
      if (payload is! Map || payload['txData'] is! Map) {
        throw StateError('Invalid batch signing payload');
      }
      return Map<String, dynamic>.from(payload['txData'] as Map);
    } catch (e) {
      if (_disposed || revision != _quoteRevision) return null;
      _errorMessage = e.toString();
      _state = BatchTransferState.error;
      notifyListeners();
      return null;
    }
  }

  Future<void> recoverPending() async {
    final revision = _quoteRevision;
    final chainId = _chainId;
    final sender = _fromAddress;
    final rpcUrl = _rpcUrl;
    try {
      final hash = await _journal.pendingHash(chainId, sender);
      if (!isTransactionCurrent(revision) || hash == null) return;
      _txHash = hash;
      _state = BatchTransferState.awaitingConfirmation;
      notifyListeners();
      final receipt = await _api.pollReceipt(rpcUrl, hash);
      if (!isTransactionCurrent(revision)) return;
      final resolved =
          receipt != null &&
          await _journal.resolve(
            chainId,
            sender,
            hash,
            () => _api.isReceiptFinal(rpcUrl, chainId, receipt),
          );
      if (!isTransactionCurrent(revision)) return;
      if (resolved) {
        _state = receipt['status'] == '0x1'
            ? BatchTransferState.success
            : BatchTransferState.error;
      }
      notifyListeners();
    } catch (e) {
      if (!isTransactionCurrent(revision)) return;
      _state = BatchTransferState.awaitingConfirmation;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// 广播交易
  Future<bool> broadcastTransaction(
    String signedTx, {
    bool Function()? isOwnerCurrent,
  }) async {
    if (_state == BatchTransferState.broadcasting ||
        _state == BatchTransferState.awaitingConfirmation) {
      return false;
    }
    var submitted = false;
    final revision = _quoteRevision;
    final rpcUrl = _rpcUrl;
    bool current() =>
        !_disposed &&
        revision == _quoteRevision &&
        (isOwnerCurrent == null || isOwnerCurrent());
    if (!current()) return false;
    _state = BatchTransferState.broadcasting;
    _errorMessage = null;
    notifyListeners();

    try {
      if (!current()) return false;
      final chainId = _chainId;
      final sender = _fromAddress;
      await _api.validateNetwork(rpcUrl, chainId, _chainSymbol);
      if (!current()) return false;
      final localHash = await _journal.broadcast(
        chainId: chainId,
        sender: sender,
        signedTx: signedTx,
        isCurrent: current,
        send: (hash) async {
          _txHash = hash;
          submitted = true;
          final response = await _api.broadcastTransaction(rpcUrl, signedTx);
          if (response.error ||
              response.data is! String ||
              (response.data as String).toLowerCase() != hash) {
            throw StateError(
              'Submission outcome unknown; reconcile original hash',
            );
          }
        },
      );
      if (!current()) return false;

      final hash = localHash;
      _txHash = hash;
      _state = BatchTransferState.awaitingConfirmation;
      notifyListeners();

      if (!current()) return false;
      final receipt = await _api.pollReceipt(rpcUrl, hash);
      if (!current()) return false;

      final finalized =
          receipt != null &&
          await _journal.resolve(
            chainId,
            sender,
            hash,
            () => _api.isReceiptFinal(rpcUrl, chainId, receipt),
          );
      if (!current()) return false;
      if (finalized && receipt['status'] == '0x1') {
        // 交易成功上链
        _state = BatchTransferState.success;
        _updateItemStatuses(BatchTransferStatus.success);
      } else if (finalized) {
        // 交易已上链但 reverted
        _errorMessage = 'Transaction reverted on-chain';
        _state = BatchTransferState.error;
        _updateItemStatuses(BatchTransferStatus.failed);
        notifyListeners();
        return false;
      } else {
        // A timeout is not confirmation and must not produce a success UI.
        _state = BatchTransferState.awaitingConfirmation;
        _updateItemStatuses(BatchTransferStatus.pending);
        notifyListeners();
        return false;
      }

      notifyListeners();
      return true;
    } catch (e) {
      if (!current()) return false;
      if (e is BatchSubmissionPending) _txHash = e.hash;
      _errorMessage = e.toString();
      _state = submitted || e is BatchSubmissionPending
          ? BatchTransferState.awaitingConfirmation
          : BatchTransferState.error;
      notifyListeners();
      return false;
    }
  }

  /// 设置签名状态
  void setSigningState() {
    _state = BatchTransferState.signing;
    notifyListeners();
  }

  /// 设置错误状态
  void setError(String message) {
    _errorMessage = message;
    _state = BatchTransferState.error;
    notifyListeners();
  }

  /// 重置状态（含 txHash 清理，比 clearItems 更彻底）
  void reset() {
    _resetSharedState();
    _txHash = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  static final RegExp _trailingZeros = RegExp(r'0+$');

  /// 格式化金额显示
  String formatAmount(BigInt amount) {
    final divisor = BigInt.from(10).pow(_decimals);
    final wholePart = amount ~/ divisor;
    final fractionalPart = amount % divisor;

    if (fractionalPart == BigInt.zero) return wholePart.toString();

    final fractionalStr = fractionalPart.toString().padLeft(_decimals, '0');
    final trimmed = fractionalStr.replaceAll(_trailingZeros, '');
    return '$wholePart.$trimmed';
  }

  /// 获取 CSV 模板
  String getCsvTemplate() {
    return '# Batch transfer template\n'
        '# Columns: address, amount, memo(optional)\n'
        'address,amount,memo\n'
        '0x1234567890123456789012345678901234567890,1.5,Payment 1\n'
        '0xabcdefabcdefabcdefabcdefabcdefabcdefabcd,2.0,Payment 2\n'
        '0x9876543210987654321098765432109876543210,0.5,';
  }

  /// 生成转账结果报告 CSV（UTF-8 with BOM，Excel 直接打开兼容）
  ///
  /// 列：No, Address, Amount (symbol), Memo, Status, TxHash, Error, Time
  String generateReportCsv() {
    final buf = StringBuffer();
    // UTF-8 BOM — Excel 识别中文不乱码
    buf.write('\uFEFF');
    buf.writeln(
      'No,Address,Amount ($_tokenSymbol),Memo,Status,TxHash,Error,Time',
    );
    final time = DateTime.now()
        .toIso8601String()
        .replaceFirst('T', ' ')
        .substring(0, 19);
    for (var i = 0; i < _items.length; i++) {
      final item = _items[i];
      final amount = formatAmount(item.amount);
      final memo = _escapeCsvField(item.memo ?? '');
      final txHash = item.txHash ?? '';
      final error = _escapeCsvField(item.error ?? '');
      buf.writeln(
        '${i + 1},${item.toAddress},$amount,$memo,${item.status.name},$txHash,$error,$time',
      );
    }
    return buf.toString();
  }

  // ---------- private helpers ----------

  /// Shared state reset used by both [clearItems] and [reset].
  void _resetSharedState() {
    _quoteRevision++;
    _items = [];
    _cachedTotalAmount = BigInt.zero;
    _parseErrors = [];
    _state = BatchTransferState.initial;
    _gasEstimate = null;
    _errorMessage = null;
  }

  void _invalidateGasEstimate() {
    _quoteRevision++;
    _gasEstimate = null;
  }

  void _updateItemStatuses(BatchTransferStatus status) {
    for (final item in _items) {
      item.status = status;
      item.txHash = _txHash;
    }
  }

  /// RFC-4180 CSV 字段转义：含逗号、双引号、换行时加引号包裹
  static final _csvSpecialChars = RegExp(r'[,"\r\n]');

  /// Formula-neutralized first, so memos and errors cannot inject spreadsheet formulas.
  static String _escapeCsvField(String field) {
    final value = csvNeutralizeFormula(field);
    if (_csvSpecialChars.hasMatch(value)) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
