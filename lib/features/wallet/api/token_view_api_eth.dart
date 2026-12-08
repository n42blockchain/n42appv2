part of 'token_view_api.dart';

extension TokenViewApiEth on TokenViewApi {
  EthAPI _ethRpc(String coinType, bool isTest, String? rpc) => EthAPI.init(
    coinType,
    rpc ?? EthAPI.walletRpcUrl(coinType, isTest: isTest),
    null,
  );

  Future<MessageModel> getBalanceEth(
    String coinType,
    String address,
    String contract, {
    bool isTest = false,
    String? rpc,
  }) => _ethRpc(
    coinType,
    isTest,
    rpc,
  ).getBalance(address, contract, isTest: isTest);

  Future<MessageModel> getGasEstimateEthV2(
    String from,
    String to,
    BigInt gasPrice,
    BigInt value,
    BigInt gas,
    String coinType, {
    String contract = '',
    String data = '',
    bool isTest = false,
    String? rpc,
  }) async {
    if (coinType == CoinType.TRX.name && rpc == null) {
      return TrxApi().getGasEstimateTrx(
        from,
        to,
        gasPrice,
        value,
        gas,
        contract: contract,
        isTest: isTest,
      );
    }
    return _ethRpc(coinType, isTest, rpc).getGasLimit(
      from,
      to,
      gasPrice,
      value,
      gas,
      contract: contract,
      data: data,
      isTest: isTest,
      addLatest: false,
    );
  }

  Future<MessageModel> getTransactionCountEth(
    String coinType,
    String address, {
    String netMode = 'main',
    String? rpc,
  }) {
    final isTest = netMode == 'test';
    return _ethRpc(
      coinType,
      isTest,
      rpc,
    ).getTransactionCount(address, isTest: isTest);
  }

  Future<MessageModel> sendTxEth(
    String coinType,
    String signHash,
    String netMode, {
    String? rpc,
  }) {
    final isTest = netMode == 'test';
    return _ethRpc(
      coinType,
      isTest,
      rpc,
    ).sendTransaction(signHash, isTest: isTest);
  }

  Future<MessageModel> getTransactionReceiptEth(
    String coinType,
    String txHash, {
    bool isTest = false,
    String? rpc,
  }) => _ethRpc(
    coinType,
    isTest,
    rpc,
  ).getTransactionReceipt(txHash, isTest: isTest);

  Future<MessageModel> getGasPriceEth(
    String coinType, {
    bool isTest = false,
    String? rpc,
  }) => _ethRpc(coinType, isTest, rpc).getGasPrice(isTest: isTest);
}
