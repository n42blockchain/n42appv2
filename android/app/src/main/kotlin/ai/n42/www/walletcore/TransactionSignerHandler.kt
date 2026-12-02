package ai.n42.www.walletcore

import android.util.Base64 as aBase64
import com.google.protobuf.ByteString
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject
import wallet.core.java.AnySigner
import wallet.core.jni.BitcoinAddress
import wallet.core.jni.BitcoinScript
import wallet.core.jni.BitcoinSigHashType
import wallet.core.jni.CoinType
import wallet.core.jni.DataVector
import wallet.core.jni.HDWallet
import wallet.core.jni.PrivateKey
import wallet.core.jni.SolanaAddress
import wallet.core.jni.TransactionCompiler
import wallet.core.jni.proto.Algorand
import wallet.core.jni.proto.Aptos
import wallet.core.jni.proto.Bitcoin
import wallet.core.jni.proto.BitcoinV2
import wallet.core.jni.proto.Cosmos
import wallet.core.jni.proto.Ethereum
import wallet.core.jni.proto.Filecoin
import wallet.core.jni.proto.Polkadot
import wallet.core.jni.proto.Ripple
import wallet.core.jni.proto.Solana
import wallet.core.jni.proto.TransactionCompiler as TxCompiler
import wallet.core.jni.proto.Stellar
import wallet.core.jni.proto.Sui
import wallet.core.jni.proto.Tezos
import wallet.core.jni.proto.TheOpenNetwork
import wallet.core.jni.proto.Tron
import wallet.core.jni.proto.Utxo
import wallet.core.jni.proto.VeChain
import wallet.core.jni.proto.NEAR
import wallet.core.jni.proto.Zilliqa
import wallet.core.jni.proto.Theta
import wallet.core.jni.proto.Cardano
import wallet.core.jni.proto.MultiversX
import ai.n42.www.Numeric
import evmsdk.Evmsdk
import java.math.BigInteger

/**
 * Handles all transaction signing and message signing operations.
 */
class TransactionSignerHandler(private val keyHandler: KeyManagementHandler) {

    fun handleSignTransaction(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: Map<String, Any>? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {
            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val txHash: String? = signTransaction(wallet, coin, path, txData, null)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)

                val privateKey: PrivateKey? = keyHandler.getPrivateKeyFromBytes(pk)
                if (privateKey == null) {
                    result.error("privateKey", "failed to privateKey", null)
                } else {
                    val txHash: String? = signTransaction(null, coin, path, txData, privateKey)
                    if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)
                }

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleSignTransactionG(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: Map<String, Any>? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {
            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val coinType: CoinType = keyHandler.getCoinTypeWithCoinString(coin)
                val txHash: String? = signEthereumTransactionWithData(wallet, path, txData, coinType, null)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)

                val privateKey: PrivateKey? = keyHandler.getPrivateKeyFromBytes(pk)
                if (privateKey == null) {
                    result.error("privateKey", "failed to privateKey", null)
                } else {
                    val coinType: CoinType = keyHandler.getCoinTypeWithCoinString(coin)
                    val txHash: String? = signEthereumTransactionWithData(null, path, txData, coinType, privateKey)
                    if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)
                }

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleSignTransactionBtcP2wsh(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: Map<String, Any>? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {
            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val txHash: String? = signBitcoinTransactionP2wsh(wallet, path, txData, null)
                if (txHash == null) result.error("txhash_null", "failed to build and sign transaction", null) else result.success(txHash)
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)

                val privateKey = PrivateKey(pk)
                val txHash: String? = signBitcoinTransactionP2wsh(null, path, txData, privateKey)
                if (txHash == null) result.error("txhash_null", "failed to build and sign transaction", null) else result.success(txHash)

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleSignTransactionByteArray(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: Map<String, Any>? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {

            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val txHash: String? = signTransactionByteArray(wallet, coin, path, txData, null)
                if (txHash == null) {
                    result.error("txhash_null", "failed to buid and sign transaction", null)
                } else {
                    result.success(txHash)
                }
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)
                val privateKey = PrivateKey(pk)
                val txHash: String? = signTransactionByteArray(null, coin, path, txData, privateKey)
                if (txHash == null)
                    result.error("txhash_null", "failed to buid and sign transaction", null)
                else result.success(txHash)

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleSignMessage(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: String? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {

            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val txHash: String? = signMessage(wallet, coin, path, txData, null)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign message", null) else result.success(txHash)
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)
                val privateKey = PrivateKey(pk)
                val txHash: String? = signMessage(null, coin, path, txData, privateKey)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign messagee", null) else result.success(txHash)

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleGetTransactionMaxValue(call: MethodCall, result: MethodChannel.Result) {
        val coin: String? = call.argument("coin")
        val path: String? = call.argument("path")
        val mnemonic: String? = call.argument("mnemonic")
        val passphrase: String? = call.argument("passphrase")
        val txData: Map<String, Any>? = call.argument("txData")
        val pkStr: String? = call.argument("pk")
        if (txData != null && path != null && coin != null && mnemonic != null && pkStr != null) {

            if (mnemonic != "") {
                val wallet = HDWallet(mnemonic, passphrase)
                val txHash: String? = signTransactionMaxValue(wallet, coin, path, txData, null)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)
            } else if (pkStr != "") {
                val pk: ByteArray = aBase64.decode(pkStr, 64)

                val privateKey = PrivateKey(pk)
                val txHash: String? = signTransactionMaxValue(null, coin, path, txData, privateKey)
                if (txHash == null) result.error("txhash_null", "failed to buid and sign transaction", null) else result.success(txHash)

            } else {
                result.error("no_wallet",
                    "Could not generate wallet, why?", null)
            }
        } else {
            result.error("arguments_null", "[txData], [coin] and [path] and [mnemonic] and [privateKey] cannot be null", null)
        }
    }

    fun handleEvmEmit(call: MethodCall, result: MethodChannel.Result) {
        try {
            val params = call.arguments<Map<String, Any>>()
            if (params == null) {
                result.error("Evm", "params is null", null)
                return
            }
            val paramsJson = JSONObject(params).toString()
            val responseStringJson = Evmsdk.emit(paramsJson)
            if (responseStringJson != null) {
                result.success(responseStringJson)
            } else {
                result.error("Evm", "evm response no data", null)
            }
        } catch (e: Exception) {
            result.error("Evm", e.message, null)
        }
    }

    fun handleGetPubKeySOL(call: MethodCall, result: MethodChannel.Result) {
        val mintAddress: String? = call.argument("mintAddress")
        val address: String? = call.argument("address")
        val pubKey: String = SolanaAddress(address).defaultTokenAddress(mintAddress)
        result.success(pubKey)
    }

    // ── Internal signing implementations ─────────────────────────────────

    private fun signTransactionMaxValue(wallet: HDWallet?, coin: String, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val chainType: String = keyHandler.getChainTypeWithCoinString(coin)
        if (chainType == "") {
            return null
        }
        val coinType: CoinType = keyHandler.getCoinTypeWithCoinString(coin)
        return when (chainType) {
            "Bitcoin" -> {
                signBitcoinTransactionMaxValue(wallet, path, txData, coinType, pk)
            }
            else -> null
        }
    }

    private fun signTransaction(wallet: HDWallet?, coin: String, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val chainType: String = keyHandler.getChainTypeWithCoinString(coin)
        if (chainType == "") {
            return null
        }
        val coinType: CoinType = keyHandler.getCoinTypeWithCoinString(coin)
        return when (chainType) {
            "Bitcoin" -> {
                signBitcoinTransaction(wallet, path, txData, coinType, pk)
            }
            "Ethereum" -> {
                signEthereumTransactionErc721(wallet, path, txData, coinType, pk)
            }
            "Tron" -> {
                signTronTransaction(wallet, path, txData, pk)
            }
            "Tezos" -> {
                signTezosTransaction(wallet, path, txData, pk)
            }
            "Solana" -> {
                signSolanaTransaction(wallet, path, txData, pk)
            }
            "Ripple" -> {
                signXRPTransaction(wallet, path, txData, pk)
            }
            "Cosmos" -> {
                signCosmosTransaction(wallet, coinType, path, txData, pk)
            }
            "Filecoin" -> {
                signFilecoinTransaction(wallet, path, txData, pk)
            }
            "Polkadot" -> {
                signPOLKADOTTransaction(wallet, path, txData, coinType, pk)
            }
            "Acala" -> {
                signPOLKADOTTransaction(wallet, path, txData, coinType, pk)
            }
            "Kusama" -> {
                signPOLKADOTTransaction(wallet, path, txData, coinType, pk)
            }
            "Aptos" -> {
                signAptosTransaction(wallet, path, txData, pk)
            }
            "Sui" -> {
                signSuiTransaction(wallet, path, txData, pk)
            }
            "Ton" -> {
                signTonTransaction(wallet, path, txData, pk)
            }
            "Stellar" -> {
                signStellarTransaction(wallet, path, txData, pk)
            }
            "VeChain" -> {
                signVeChainTransaction(wallet, path, txData, pk)
            }
            "Near" -> {
                signNearTransaction(wallet, path, txData, pk)
            }
            "Zilliqa" -> {
                signZilliqaTransaction(wallet, path, txData, pk)
            }
            "Theta" -> {
                signThetaTransaction(wallet, path, txData, pk)
            }
            "Cardano" -> {
                signCardanoTransaction(wallet, path, txData, pk)
            }
            "MultiversX" -> {
                signMultiversXTransaction(wallet, path, txData, pk)
            }
            else -> null
        }
    }

    private fun signTransactionByteArray(wallet: HDWallet?, coin: String, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        return when (coin) {
            "ALGO" -> {
                signAlgorandTransaction(wallet, path, txData, pk)
            }
            else -> null
        }
    }

    private fun signMessage(wallet: HDWallet?, coin: String, path: String, txData: String, pk: PrivateKey?): String? {
        val chainType: String = keyHandler.getChainTypeWithCoinString(coin)
        if (chainType == "") {
            return null
        }
        val coinType: CoinType = keyHandler.getCoinTypeWithCoinString(coin)
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        if (coinType == CoinType.TRON) {

            val ba: ByteArray = privateKey.sign(txData.toByteArray(), coinType.curve())
            return Numeric.toHexString(ba)
        }
        val ba: ByteArray = privateKey.sign(Numeric.hexStringToByteArray(txData), coinType.curve())
        return Numeric.toHexString(ba)
    }

    /**
     * Cosmos-SDK bank send (ATOM, INJ, OSMO, TIA, DYDX, NTRN…). Signs in
     * protobuf mode for /cosmos/tx/v1beta1/txs and returns the base64
     * `tx_bytes`. [coinType] selects the bech32 prefix, key type (Injective's
     * ethsecp256k1) and address of the chain being signed for.
     */
    private fun signCosmosTransaction(wallet: HDWallet?, coinType: CoinType, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        fun u64(v: Any?): Long? = when (v) {
            is Number -> v.toLong()
            is String -> v.toLongOrNull()
            else -> null
        }
        val feeMap = txData["fee"] as? Map<*, *> ?: return null
        val amount = txData["amount"] as? Map<*, *> ?: return null
        val chainId = (txData["chainId"] as? String)?.takeIf { it.isNotEmpty() } ?: return null
        val toAddress = txData["toAddress"] as? String ?: return null
        val accountNumber = u64(txData["accountNumber"]) ?: return null
        val sequence = u64(txData["sequence"]) ?: return null
        val gas = u64(feeMap["gas"]) ?: return null
        val fromAddress: String = coinType.deriveAddress(privateKey)

        val fee = Cosmos.Fee.newBuilder()
            .setGas(gas)
            .addAmounts(
                Cosmos.Amount.newBuilder()
                    .setAmount(feeMap["amount"] as? String ?: return null)
                    .setDenom(feeMap["denom"] as? String ?: return null)
            )

        val input = Cosmos.SigningInput.newBuilder()
            .setSigningMode(Cosmos.SigningMode.Protobuf)
            .setMode(Cosmos.BroadcastMode.SYNC)
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setChainId(chainId)
            .setFee(fee)
            .setAccountNumber(accountNumber)
            .setSequence(sequence)
            .setMemo(txData["memo"] as? String ?: "")
            .addMessages(
                Cosmos.Message.newBuilder()
                    .setSendCoinsMessage(Cosmos.Message.Send.newBuilder()
                        .setFromAddress(fromAddress)
                        .setToAddress(toAddress)
                        .addAmounts(
                            Cosmos.Amount.newBuilder()
                                .setAmount(amount["amount"] as? String ?: return null)
                                .setDenom(amount["denom"] as? String ?: return null)
                        )
                    )
            )
        val result = AnySigner.sign(input.build(), coinType, Cosmos.SigningOutput.parser())
        if (result.errorMessage.isNotEmpty()) return null
        return try {
            org.json.JSONObject(result.serialized).optString("tx_bytes").ifEmpty { null }
        } catch (e: org.json.JSONException) {
            null
        }
    }

    private fun signTronTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val cmd = txData["cmd"] as String
        val privateKey = pk ?: wallet!!.getKey(CoinType.TRON, path)
        val txHash: String?
        val number: Number = txData["number"] as Number
        val blockTime: Number = txData["blockTime"] as Number
        val timestamp: Number = txData["timestamp"] as Number
        val version: Int = txData["version"] as Int
        when (cmd) {
            "TRC20" -> {
                val feeLimit: Number = txData["feeLimit"] as Number
                val trc20Contract = Tron.TransferTRC20Contract.newBuilder()
                    .setOwnerAddress(txData["ownerAddress"] as String)
                    .setContractAddress(txData["contractAddress"] as String)
                    .setToAddress(txData["toAddress"] as String)
                    .setAmount(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["amount"] as String))))

                val blockHeader = Tron.BlockHeader.newBuilder()
                    .setTimestamp(blockTime.toLong())
                    .setTxTrieRoot(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["txTrieRoot"] as String))))
                    .setParentHash(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["parentHash"] as String))))
                    .setNumber(number.toLong())
                    .setWitnessAddress(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["witnessAddress"] as String))))
                    .setVersion(version)
                    .build()

                val transaction = Tron.Transaction.newBuilder()
                    .setTimestamp(timestamp.toLong())
                    .setTransferTrc20Contract(trc20Contract)
                    .setBlockHeader(blockHeader)
                    .setFeeLimit(feeLimit.toLong())
                    .build()

                val signingInput = Tron.SigningInput.newBuilder()
                    .setTransaction(transaction)
                    .setPrivateKey(ByteString.copyFrom(privateKey.data()))

                val output = AnySigner.sign(signingInput.build(), CoinType.TRON, Tron.SigningOutput.parser())
                txHash = output.json
            }
            "TRC10" -> {
                val amountNum: Number = txData["amount"] as Number
                val trc10Contract = Tron.TransferAssetContract.newBuilder()
                    .setOwnerAddress(txData["ownerAddress"] as String)
                    .setAssetName(txData["assetName"] as String)
                    .setToAddress(txData["toAddress"] as String)
                    .setAmount(amountNum.toLong())

                val blockHeader = Tron.BlockHeader.newBuilder()
                    .setTimestamp(blockTime.toLong())
                    .setTxTrieRoot(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["txTrieRoot"] as String))))
                    .setParentHash(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["parentHash"] as String))))
                    .setNumber(number.toLong())
                    .setWitnessAddress(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["witnessAddress"] as String))))
                    .setVersion(version)
                    .build()

                val transaction = Tron.Transaction.newBuilder()
                    .setTimestamp(timestamp.toLong())
                    .setTransferAsset(trc10Contract)
                    .setBlockHeader(blockHeader)
                    .build()

                val signingInput = Tron.SigningInput.newBuilder()
                    .setTransaction(transaction)
                    .setPrivateKey(ByteString.copyFrom(privateKey.data()))

                val output = AnySigner.sign(signingInput.build(), CoinType.TRON, Tron.SigningOutput.parser())
                txHash = output.json
            }
            "TRX" -> {
                val amountNum: Number = txData["amount"] as Number
                val transfer = Tron.TransferContract.newBuilder()
                    .setOwnerAddress(txData["ownerAddress"] as String)
                    .setToAddress(txData["toAddress"] as String)
                    .setAmount(amountNum.toLong())

                val blockHeader = Tron.BlockHeader.newBuilder()
                    .setTimestamp(blockTime.toLong())
                    .setTxTrieRoot(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["txTrieRoot"] as String))))
                    .setParentHash(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["parentHash"] as String))))
                    .setNumber(number.toLong())
                    .setWitnessAddress(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["witnessAddress"] as String))))
                    .setVersion(version)
                    .build()

                val transaction = Tron.Transaction.newBuilder()
                    .setTimestamp(timestamp.toLong())
                    .setTransfer(transfer)
                    .setBlockHeader(blockHeader)
                    .build()

                val signingInput = Tron.SigningInput.newBuilder()
                    .setTransaction(transaction)
                    .setPrivateKey(ByteString.copyFrom(privateKey.data()))

                val output = AnySigner.sign(signingInput.build(), CoinType.TRON, Tron.SigningOutput.parser())
                txHash = output.json
            }
            "FREEZE" -> {
                val frozenDuration: Number = txData["frozenDuration"] as Number
                val frozenBalance: Number = txData["frozenBalance"] as Number
                val freezeContract = Tron.FreezeBalanceContract.newBuilder()
                    .setOwnerAddress(txData["ownerAddress"] as String)
                    .setResource(txData["resource"] as String)
                    .setFrozenDuration(frozenDuration.toLong())
                    .setFrozenBalance(frozenBalance.toLong())

                val blockHeader = Tron.BlockHeader.newBuilder()
                    .setTimestamp(blockTime.toLong())
                    .setTxTrieRoot(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["txTrieRoot"] as String))))
                    .setParentHash(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["parentHash"] as String))))
                    .setNumber(number.toLong())
                    .setWitnessAddress(ByteString.copyFrom(Numeric.hexStringToByteArray((txData["witnessAddress"] as String))))
                    .setVersion(version)
                    .build()

                val transaction = Tron.Transaction.newBuilder()
                    .setTimestamp(timestamp.toLong())
                    .setFreezeBalance(freezeContract)
                    .setBlockHeader(blockHeader)
                    .build()

                val signingInput = Tron.SigningInput.newBuilder()
                    .setTransaction(transaction)
                    .setPrivateKey(ByteString.copyFrom(privateKey.data()))

                val output = AnySigner.sign(signingInput.build(), CoinType.TRON, Tron.SigningOutput.parser())
                txHash = output.json
            }
            "CONTRACT" -> {
                txHash = null
            }
            else -> txHash = null
        }
        return txHash
    }

    private fun signTezosTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(CoinType.TEZOS, path)
        val publickKey: ByteString = ByteString.copyFrom(privateKey.publicKeyEd25519.data())
        val branchStr: String = txData["branch"] as String
        val fee: Long = (txData["fee"] as Number).toLong()
        val gasLimit: Long = (txData["gasLimit"] as Number).toLong()
        val amount: Long = (txData["amount"] as Number).toLong()
        val toAddress: String = txData["toAddress"] as String
        val counter: Long = (txData["counter"] as Number).toLong()
        val storageLimit: Long = (txData["storageLimit"] as Number).toLong()
        val reveal: Boolean = txData["reveal"] as Boolean
        val contractAddres: String = txData["contractAddres"] as String
        val fromAddress = CoinType.TEZOS.deriveAddress(privateKey)

        val tOperation = Tezos.Operation.newBuilder()
            .setKind(Tezos.Operation.OperationKind.TRANSACTION).setFee(fee)
            .setSource(fromAddress)
            .setGasLimit(gasLimit)
            .setStorageLimit(storageLimit)

        if (contractAddres == "") {
            tOperation.setTransactionOperationData(
                Tezos.TransactionOperationData.newBuilder()
                    .setAmount(amount)
                    .setDestination(toAddress)
            )
        } else {
            tOperation.setTransactionOperationData(
                Tezos.TransactionOperationData.newBuilder()
                    .setAmount(0)
                    .setDestination(contractAddres)
                    .setParameters(
                        Tezos.OperationParameters.newBuilder()
                            .setFa12Parameters(
                                Tezos.FA12Parameters.newBuilder()
                                    .setValue(amount.toString())
                                    .setEntrypoint("transfer")
                                    .setFrom(fromAddress)
                                    .setTo(toAddress)
                            )
                    )
            )
        }

        val input = Tezos.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
        if (!reveal) {
            tOperation.setCounter(counter + 1)
            input.setOperationList(
                Tezos.OperationList.newBuilder()
                    .setBranch(branchStr)
                    .addOperations(Tezos.Operation.newBuilder()
                        .setKind(Tezos.Operation.OperationKind.REVEAL).setFee(fee)
                        .setSource(fromAddress)
                        .setGasLimit(gasLimit)
                        .setStorageLimit(storageLimit)
                        .setCounter(counter)
                        .setRevealOperationData(
                            Tezos.RevealOperationData.newBuilder()
                                .setPublicKey(publickKey)
                        )
                    )
                    .addOperations(tOperation)

            )

        } else {
            tOperation.setCounter(counter)
            input.setOperationList(
                Tezos.OperationList.newBuilder()
                    .setBranch(branchStr)
                    .addOperations(tOperation)
            )
        }

        val result = AnySigner.sign(input.build(), CoinType.TEZOS, Tezos.SigningOutput.parser())
        return Numeric.toHexString(result.encoded.toByteArray())
    }

    private fun signXRPTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.XRP, path)
        val amount: Long = (txData["amount"] as String).toLong()
        val sequence: Int = txData["sequence"] as Int
        val ledgerIndex: Int = txData["ledgerIndex"] as Int
        val account: String = CoinType.XRP.deriveAddress(privateKey)
        val destination: String = txData["toAddress"] as String
        val fee: Long = (txData["fee"] as String).toLong()
        val txType: String = txData["txType"] as String
        val issuer: String = txData["issuer"] as String
        val currency: String = txData["currency"] as String
        // Exchange deposits are credited by destination tag; dropping it loses funds.
        val destinationTag: Long? = when (val raw = txData["destinationTag"]) {
            null -> null
            is Number -> raw.toLong()
            else -> raw.toString().toLongOrNull() ?: return null
        }
        if (destinationTag != null && (destinationTag < 0 || destinationTag > 0xFFFFFFFFL)) return null
        val input: Ripple.SigningInput.Builder = Ripple.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setFee(fee)
            .setSequence(sequence)
            .setLastLedgerSequence(ledgerIndex + 20)
            .setAccount(account)
        when (txType) {
            "Trustline" -> {
                input.setOpTrustSet(
                    Ripple.OperationTrustSet.newBuilder()
                        .setLimitAmount(
                            Ripple.CurrencyAmount.newBuilder()
                                .setValue(amount.toString())
                                .setCurrency(currency)
                                .setIssuer(issuer)
                        )
                )
                    .setFlags(131072)
            }
            "XRPL" -> {
                input.setOpPayment(
                    Ripple.OperationPayment.newBuilder()
                        .setCurrencyAmount(
                            Ripple.CurrencyAmount.newBuilder()
                                .setValue(amount.toString())
                                .setCurrency(currency)
                                .setIssuer(issuer)
                        )
                        .setDestination(destination)
                        .apply { destinationTag?.let { setDestinationTag(it) } }
                )
            }
            else -> {
                input.setOpPayment(
                    Ripple.OperationPayment.newBuilder()
                        .setAmount(amount)
                        .setDestination(destination)
                        .apply { destinationTag?.let { setDestinationTag(it) } }
                        .build()
                )
            }
        }
        val output = AnySigner.sign(input.build(), CoinType.XRP, Ripple.SigningOutput.parser())
        return Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun signEthereumTransactionErc721(wallet: HDWallet?, path: String, txData: Map<String, Any>, coinType: CoinType, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        val chainId: String = txData["chainId"] as String
        val gasLimit: String = txData["gasLimit"] as String
        val gasPrice: String = txData["gasPrice"] as String
        val gasPrice2: String = txData["gasPrice2"] as String
        val nonce: String = txData["nonce"] as String
        val toAddress: String = txData["toAddress"] as String
        val amount: String = txData["amount"] as String
        val erc721Or1155: String = txData["erc721Or1155"] as String
        // ERC721/1155 分支不使用 msgData，缺键时不能让 `as String` 抛异常。
        val messageData: String = txData["msgData"] as? String ?: ""
        val is1559: String = txData["is1559"] as String

        val chainIdBS: ByteString = ByteString.copyFrom(BigInteger(chainId, 16).toByteArray())
        val gasLimitBS: ByteString = ByteString.copyFrom(BigInteger(gasLimit, 16).toByteArray())
        val gasPriceBS: ByteString = ByteString.copyFrom(BigInteger(gasPrice, 16).toByteArray())
        val gasPrice2BS: ByteString = ByteString.copyFrom(BigInteger(gasPrice2, 16).toByteArray())
        val nonceBS: ByteString = ByteString.copyFrom(BigInteger(nonce, 16).toByteArray())
        val amountBS: ByteString = ByteString.copyFrom(BigInteger(amount, 16).toByteArray())
        // msgData 由 Dart 侧统一下发为不带 0x 的 hex（calldata 与 memo 皆然）。
        // 此前用 toByteArray() 按 UTF-8 编码，会把 hex 文本本身当字符串写进
        // tx data——所有合约调用（swap/approve/staking）上链必 revert 却报成功。
        val messageDataBS: ByteString =
            ByteString.copyFrom(Numeric.hexStringToByteArray(messageData))
        val privateKeyBS: ByteString = ByteString.copyFrom(privateKey.data())
        val input = Ethereum.SigningInput.newBuilder()
            .setChainId(chainIdBS)
            .setGasLimit(gasLimitBS)
            .setNonce(nonceBS)
            .setPrivateKey(privateKeyBS)
        if (is1559 == "true") {
            input.setMaxFeePerGas(gasPriceBS)
            input.setMaxInclusionFeePerGas(gasPrice2BS)
            input.setTxMode(Ethereum.TransactionMode.Enveloped)
        } else {
            input.setGasPrice(gasPriceBS)
            input.setTxMode(Ethereum.TransactionMode.Legacy)
        }
        val contract: String = txData["contract"] as String
        if (contract == "") {
            input.setToAddress(toAddress)
            input.setTransaction(Ethereum.Transaction.newBuilder()
                .setTransfer(Ethereum.Transaction.Transfer.newBuilder()
                    .setAmount(amountBS)
                    .setData(messageDataBS)
                )
            )
        } else if (erc721Or1155 == "721") {
            val tokenIdBS: ByteString = ByteString.copyFrom(BigInteger((txData["tokenId"] as String), 16).toByteArray())
            val fromAddress = coinType.deriveAddress(privateKey)
            input.setToAddress(contract)
            input.setTransaction(
                Ethereum.Transaction.newBuilder()
                    .setErc721Transfer(
                        Ethereum.Transaction.ERC721Transfer.newBuilder()
                            .setFrom(fromAddress)
                            .setTo(toAddress)
                            .setTokenId(tokenIdBS)
                    )
            )
        } else if (erc721Or1155 == "1155") {
            val tokenIdBS: ByteString = ByteString.copyFrom(BigInteger((txData["tokenId"] as String), 16).toByteArray())
            val trValueBS: ByteString = ByteString.copyFrom(BigInteger((txData["trValue"] as String), 16).toByteArray())
            val fromAddress = coinType.deriveAddress(privateKey)
            input.setToAddress(contract)
            input.setTransaction(
                Ethereum.Transaction.newBuilder()
                    .setErc1155Transfer(
                        Ethereum.Transaction.ERC1155Transfer.newBuilder()
                            .setFrom(fromAddress)
                            .setTo(toAddress)
                            .setTokenId(tokenIdBS)
                            .setValue(trValueBS)
                    )
            )
        } else if (erc721Or1155 == "approve") {
            input.setToAddress(contract)
            input.setTransaction(
                Ethereum.Transaction.newBuilder().setErc20Approve(
                    Ethereum.Transaction.ERC20Approve.newBuilder()
                        .setAmount(amountBS)
                        .setSpender(toAddress)
                )
            )
        } else {
            input.setToAddress(contract)
            input.setTransaction(
                Ethereum.Transaction.newBuilder().setErc20Transfer(
                    Ethereum.Transaction.ERC20Transfer.newBuilder()
                        .setAmount(amountBS)
                        .setTo(toAddress)
                )
            )
        }

        val result = AnySigner.sign(input.build(), coinType, Ethereum.SigningOutput.parser())
        return Numeric.toHexString(result.encoded.toByteArray())
    }

    private fun signEthereumTransactionWithData(wallet: HDWallet?, path: String, txData: Map<String, Any>, coinType: CoinType, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        val chainId: String = txData["chainId"] as String
        val gasLimit: String = txData["gasLimit"] as String
        val gasPrice: String = txData["gasPrice"] as String
        val gasPrice2: String = txData["gasPrice2"] as String
        val nonce: String = txData["nonce"] as String
        val toAddress: String = txData["toAddress"] as String
        val amount: String = txData["amount"] as String
        val messageData: String = txData["msgData"] as String
        val contract: String = txData["contract"] as String

        val chainIdBS: ByteString = ByteString.copyFrom(BigInteger(chainId, 16).toByteArray())
        val gasLimitBS: ByteString = ByteString.copyFrom(BigInteger(gasLimit, 16).toByteArray())
        val gasPriceBS: ByteString = ByteString.copyFrom(BigInteger(gasPrice, 16).toByteArray())
        val gasPrice2BS: ByteString = ByteString.copyFrom(BigInteger(gasPrice2, 16).toByteArray())
        val nonceBS: ByteString = ByteString.copyFrom(BigInteger(nonce, 16).toByteArray())
        val amountBS: ByteString = ByteString.copyFrom(BigInteger(amount, 16).toByteArray())
        // msgData 由 Dart 侧统一下发为不带 0x 的 hex（calldata 与 memo 皆然）。
        // 此前用 toByteArray() 按 UTF-8 编码，会把 hex 文本本身当字符串写进
        // tx data——所有合约调用（swap/approve/staking）上链必 revert 却报成功。
        val messageDataBS: ByteString =
            ByteString.copyFrom(Numeric.hexStringToByteArray(messageData))
        val privateKeyBS: ByteString = ByteString.copyFrom(privateKey.data())
        val input = Ethereum.SigningInput.newBuilder()
            .setTxMode(Ethereum.TransactionMode.Enveloped)
            .setChainId(chainIdBS)
            .setGasLimit(gasLimitBS)
            .setGasPrice(gasPriceBS)
            .setMaxFeePerGas(gasPriceBS)
            .setMaxInclusionFeePerGas(gasPrice2BS)
            .setNonce(nonceBS)
            .setPrivateKey(privateKeyBS)
        input.setToAddress(contract)
        input.setTransaction(
            Ethereum.Transaction.newBuilder().setContractGeneric(
                Ethereum.Transaction.ContractGeneric.newBuilder()
                    .setData(messageDataBS)
                    .setAmount(amountBS)
            )
        )

        val result = AnySigner.sign(input.build(), coinType, Ethereum.SigningOutput.parser())
        return Numeric.toHexString(result.encoded.toByteArray())
    }

    private fun signSolanaTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.SOLANA, path)
        val type: String = txData["type"] as String
        if (type == "WC_SOL") {
            if (txData["encodeType"] != "base64") return null
            val transaction = txData["transaction"] as? String ?: return null
            return SolanaRawTransactionSigner.sign(transaction, privateKey)
        }
        val encodeType: String = txData["encodeType"] as String
        if (type == "createTokenAccount") {
            val createTokenAccount: Map<String, String> = txData["createTokenAccount"] as Map<String, String>
            val mainAddress: String = createTokenAccount["mainAddress"] as String
            val tokenAddress: String = createTokenAccount["tokenAddress"] as String
            val tokenMintAddress: String = createTokenAccount["tokenMintAddress"] as String
            val input = Solana.SigningInput.newBuilder()
                .setCreateTokenAccountTransaction(
                    Solana.CreateTokenAccount.newBuilder()
                        .setMainAddress(mainAddress)
                        .setTokenAddress(tokenAddress)
                        .setTokenMintAddress(tokenMintAddress)
                )
                .setPrivateKey(ByteString.copyFrom(privateKey.data()))
                .setRecentBlockhash(txData["recentBlockhash"] as String)
            val result = AnySigner.sign(input.build(), CoinType.SOLANA, Solana.SigningOutput.parser())
            if (encodeType == "base64") {
                val signedTransaction = result.encoded.toByteArray()
                val base64EncodedTransaction = aBase64.encodeToString(signedTransaction, aBase64.NO_WRAP)
                return base64EncodedTransaction
            } else {
                return result.encoded
            }
        } else if (type == "token") {
            val transferTransaction: Map<String, String> = txData["tokenTransferTransaction"] as Map<String, String>
            val amount: String = transferTransaction["amount"] as String
            val tokenMintAddress: String = transferTransaction["tokenMintAddress"] as String
            val senderTokenAddress: String = SolanaAddress(transferTransaction["senderTokenAddress"] as String).defaultTokenAddress(tokenMintAddress)
            val recipient: String = SolanaAddress(transferTransaction["recipientMainAddress"] as String).defaultTokenAddress(tokenMintAddress)
            val decimals: String = transferTransaction["decimals"] as String
            val input = Solana.SigningInput.newBuilder()
                .setPrivateKey(ByteString.copyFrom(privateKey.data()))
                .setRecentBlockhash(txData["recentBlockhash"] as String)
                .setTokenTransferTransaction(
                    Solana.TokenTransfer.newBuilder()
                        .setRecipientTokenAddress(recipient)
                        .setAmount(amount.toLong())
                        .setTokenMintAddress(tokenMintAddress)
                        .setSenderTokenAddress(senderTokenAddress)
                        .setDecimals(decimals.toInt())
                )
            val result = AnySigner.sign(input.build(), CoinType.SOLANA, Solana.SigningOutput.parser())
            if (encodeType == "base64") {
                val signedTransaction = result.encoded.toByteArray()
                val base64EncodedTransaction = aBase64.encodeToString(signedTransaction, aBase64.NO_WRAP)
                return base64EncodedTransaction
            } else {
                return result.encoded
            }
        } else if (type == "tokenCreate") {
            val transferTransaction: Map<String, String> = txData["tokenTransferTransaction"] as Map<String, String>
            var recipientTokenAddress: String = transferTransaction["recipientTokenAddress"] as String
            val recipientMainAddress: String = transferTransaction["recipientMainAddress"] as String
            val amount: String = transferTransaction["amount"] as String
            val tokenMintAddress: String = transferTransaction["tokenMintAddress"] as String
            val senderTokenAddress: String = SolanaAddress(transferTransaction["senderTokenAddress"] as String).defaultTokenAddress(tokenMintAddress)
            val decimals: String = transferTransaction["decimals"] as String

            val input = Solana.SigningInput.newBuilder()
                .setPrivateKey(ByteString.copyFrom(privateKey.data()))
                .setRecentBlockhash(txData["recentBlockhash"] as String)

            if (recipientTokenAddress == "") {
                recipientTokenAddress = SolanaAddress(recipientMainAddress).defaultTokenAddress(tokenMintAddress)
                input.setCreateAndTransferTokenTransaction(
                    Solana.CreateAndTransferToken.newBuilder()
                        .setSenderTokenAddress(senderTokenAddress)
                        .setTokenMintAddress(tokenMintAddress)
                        .setRecipientMainAddress(recipientMainAddress)
                        .setRecipientTokenAddress(recipientTokenAddress)
                        .setDecimals(decimals.toInt())
                        .setAmount(amount.toLong()))
            } else {
                input.setTokenTransferTransaction(
                    Solana.TokenTransfer.newBuilder()
                        .setRecipientTokenAddress(recipientTokenAddress)
                        .setAmount(amount.toLong())
                        .setTokenMintAddress(tokenMintAddress)
                        .setSenderTokenAddress(senderTokenAddress)
                        .setDecimals(decimals.toInt())
                )
            }
            val result = AnySigner.sign(input.build(), CoinType.SOLANA, Solana.SigningOutput.parser())
            if (encodeType == "base64") {
                val signedTransaction = result.encoded.toByteArray()
                val base64EncodedTransaction = aBase64.encodeToString(signedTransaction, aBase64.NO_WRAP)
                return base64EncodedTransaction
            } else {
                return result.encoded
            }
        } else {
            val transferTransaction: Map<String, String> = txData["transferTransaction"] as Map<String, String>
            val recipient: String = transferTransaction["recipient"] as String
            val value: String = transferTransaction["value"] as String
            val input = Solana.SigningInput.newBuilder()
                .setPrivateKey(ByteString.copyFrom(privateKey.data()))
                .setRecentBlockhash(txData["recentBlockhash"] as String)
                .setTransferTransaction(
                    Solana.Transfer.newBuilder().setRecipient(recipient).setValue(value.toLong()).build()
                )
            val result = AnySigner.sign(input.build(), CoinType.SOLANA, Solana.SigningOutput.parser())
            if (encodeType == "base64") {
                val signedTransaction = result.encoded.toByteArray()
                val base64EncodedTransaction = aBase64.encodeToString(signedTransaction, aBase64.NO_WRAP)
                return base64EncodedTransaction
            } else {
                return result.encoded
            }
        }
    }

    /**
     * Input sequence: BTC opts into BIP-125 replace-by-fee (0xFFFFFFFD) so a
     * stuck transaction can be sped up or cancelled. Other UTXO chains (BCH,
     * DOGE, ...) do not support RBF and keep 0xFFFFFFFF (final).
     */
    private fun utxoSequence(coinType: CoinType): Int =
        if (coinType == CoinType.BITCOIN) 0xFFFFFFFD.toInt() else 0xFFFFFFFF.toInt()

    // ── Taproot (BIP-86 key path) via BitcoinV2 ─────────────────────────────

    /** True when any input to spend is a P2TR output (`OP_1 <32 bytes>`). */
    private fun isTaprootSpend(txData: Map<String, Any>): Boolean {
        val utxos = txData["utxo"] as? List<*> ?: return false
        return utxos.any {
            val script = ((it as? Map<*, *>)?.get("script") as? String)?.lowercase() ?: ""
            script.startsWith("5120") && script.length == 68
        }
    }

    /**
     * BitcoinV2 input for a key-path Taproot spend of [txData]'s UTXOs (all
     * owned by [privateKey]): exact payment with change, or a sweep (`max`).
     */
    private fun taprootSigningInput(privateKey: PrivateKey, txData: Map<String, Any>): BitcoinV2.SigningInput? {
        val utxos = txData["utxo"] as? List<Map<String, Any>> ?: return null
        if (utxos.isEmpty()) return null
        val toAddress = txData["toAddress"] as? String ?: return null
        val changeAddress = txData["changeAddress"] as? String ?: return null
        val byteFee = (txData["byteFee"] as? Number)?.toLong() ?: return null
        val max = txData["max"] as? Boolean ?: false
        val amount = (txData["amount"] as? Number)?.toLong() ?: 0L
        if (!max && amount <= 0L) return null
        val internalKey = ByteString.copyFrom(privateKey.getPublicKeySecp256k1(true).data())
        val builder = BitcoinV2.TransactionBuilder.newBuilder()
            .setVersion(BitcoinV2.TransactionVersion.V2)
            .setFeePerVb(byteFee)
            .setInputSelector(BitcoinV2.InputSelector.UseAll)
            .setFixedDustThreshold(546L)
        for (utx in utxos) {
            val txHash = Numeric.hexStringToByteArray(utx["txid"] as? String ?: return null)
            if (txHash.size != 32) return null
            txHash.reverse()
            builder.addInputs(
                BitcoinV2.Input.newBuilder()
                    .setOutPoint(
                        Utxo.OutPoint.newBuilder()
                            .setHash(ByteString.copyFrom(txHash))
                            .setVout((utx["vout"] as? Number)?.toInt() ?: return null)
                    )
                    // BIP-125 opt-in RBF, same as the V1 path.
                    .setSequence(BitcoinV2.Input.Sequence.newBuilder().setSequence(0xFFFFFFFD.toInt()))
                    .setValue((utx["value"] as? String)?.toLongOrNull() ?: return null)
                    .setSighashType(BitcoinSigHashType.ALL.value())
                    .setScriptBuilder(BitcoinV2.Input.InputBuilder.newBuilder().setP2TrKeyPath(internalKey))
            )
        }
        if (max) {
            builder.setMaxAmountOutput(BitcoinV2.Output.newBuilder().setToAddress(toAddress))
        } else {
            builder.addOutputs(BitcoinV2.Output.newBuilder().setToAddress(toAddress).setValue(amount))
            builder.setChangeOutput(BitcoinV2.Output.newBuilder().setToAddress(changeAddress))
        }
        return BitcoinV2.SigningInput.newBuilder()
            .setBuilder(builder)
            .setChainInfo(BitcoinV2.ChainInfo.newBuilder().setP2PkhPrefix(0).setP2ShPrefix(5).setHrp("bc"))
            .addPrivateKeys(ByteString.copyFrom(privateKey.data()))
            .build()
    }

    private fun signBitcoinTaproot(privateKey: PrivateKey, txData: Map<String, Any>): String {
        val v2 = taprootSigningInput(privateKey, txData) ?: return ""
        val output = AnySigner.sign(
            Bitcoin.SigningInput.newBuilder().setSigningV2(v2).build(),
            CoinType.BITCOIN,
            Bitcoin.SigningOutput.parser(),
        )
        val signed = output.signingResultV2
        if (output.errorValue != 0 || signed.errorValue != 0 || signed.encoded.isEmpty) return ""
        return Numeric.toHexString(signed.encoded.toByteArray())
    }

    private fun planBitcoinTaproot(privateKey: PrivateKey, txData: Map<String, Any>): String {
        val v2 = taprootSigningInput(privateKey, txData) ?: return ""
        val plan = AnySigner.plan(
            Bitcoin.SigningInput.newBuilder().setSigningV2(v2).build(),
            CoinType.BITCOIN,
            Bitcoin.TransactionPlan.parser(),
        ).planningResultV2
        if (plan.errorValue != 0 || plan.vsizeEstimate <= 0L) return ""
        return plan.vsizeEstimate.toString()
    }

    private fun signBitcoinTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, coinType: CoinType, pk: PrivateKey?): String {
        if (coinType == CoinType.BITCOIN && isTaprootSpend(txData)) {
            return signBitcoinTaproot(pk ?: wallet!!.getKey(coinType, path), txData)
        }
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        val utxos: List<Map<String, Any>> = txData["utxo"] as List<Map<String, Any>>

        val amount: Long = (txData["amount"] as Number).toLong()
        val useMaxAmount: Boolean = txData["max"] as Boolean
        var input = Bitcoin.SigningInput.newBuilder()
            .setByteFee((txData["byteFee"] as Number).toLong())
            .setChangeAddress(txData["changeAddress"] as String)
            .setToAddress(txData["toAddress"] as String)
            .setCoinType(coinType.value())
            .setHashType(BitcoinScript.hashTypeForCoin(coinType))
            .addPrivateKey(ByteString.copyFrom(privateKey.data()))
        if (useMaxAmount) {
            input.setUseMaxAmount(true)
        } else {
            input.setAmount(amount)
        }
        for (utx in utxos) {
            val txHash = Numeric.hexStringToByteArray(utx["txid"] as String)
            txHash.reverse()
            val outPoint = Bitcoin.OutPoint.newBuilder()
                .setHash(ByteString.copyFrom(txHash))
                .setIndex(utx["vout"] as Int)
                .setSequence(utxoSequence(coinType))
                .build()

            val txScript = Numeric.hexStringToByteArray(utx["script"] as String)
            val utxo = Bitcoin.UnspentTransaction.newBuilder()
                .setAmount((utx["value"] as String).toLong())
                .setOutPoint(outPoint)
                .setScript(ByteString.copyFrom(txScript))
                .build()
            input.addUtxo(utxo)
        }
        val output = AnySigner.sign(input.build(), coinType, Bitcoin.SigningOutput.parser())
        return Numeric.toHexString(output.encoded.toByteArray())
    }

    /**
     * Signs a BitcoinV2 transaction through TransactionCompiler.
     *
     * Each UTXO's `witnessValue` is the spending scriptPubkey of that output.
     * WalletCore 4.9.3 builds witnesses for P2PKH / P2WPKH (ECDSA) only; P2SH
     * and P2WSH scriptPubkeys and custom scripts are reported as unsupported,
     * and so is anything that does not compile to a fully signed transaction:
     * this returns null instead of an unsigned or partially signed result.
     * The chain defaults to testnet, as before; `isTest == false` is mainnet.
     */
    private fun signBitcoinTransactionP2wsh(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.BITCOIN, path)
        val publicKey = privateKey.getPublicKeySecp256k1(true).data()

        val utxos: List<Map<String, Any>> = txData["utxo"] as List<Map<String, Any>>
        if (utxos.isEmpty()) return null
        val amount: Long = (txData["amount"] as Number).toLong()
        val transactionV2 = BitcoinV2.TransactionBuilder.newBuilder()
            .setLockTime((utxos[0]["lockTime"] as Number).toInt())
            .setFeePerVb((txData["byteFee"] as Number).toLong())
            .setVersion(
                BitcoinV2.TransactionVersion.V2
            )
            .setInputSelector(BitcoinV2.InputSelector.forNumber(BitcoinV2.InputSelector.UseAll_VALUE))
            .setFixedDustThreshold(546.toLong())
        for (utx in utxos) {
            val txHash = Numeric.hexStringToByteArray(utx["txid"] as String)
            txHash.reverse()
            val witnessScript = Numeric.hexStringToByteArray(utx["witnessValue"] as String)
            val inputV2 = BitcoinV2.Input.newBuilder()
                .setOutPoint(
                    Utxo.OutPoint.newBuilder()
                        .setHash(ByteString.copyFrom(txHash))
                        .setVout(utx["vout"] as Int)
                        .build()
                )
                .setSequence(BitcoinV2.Input.Sequence.newBuilder().setSequence(Int.MAX_VALUE))
                .setValue((utx["value"] as String).toLong())
                .setSighashType(BitcoinSigHashType.ALL.value())
                .setScriptData(ByteString.copyFrom(witnessScript)).build()
            transactionV2.addInputs(inputV2)
        }
        val outputV2 = BitcoinV2.Output.newBuilder()
            .setToAddress(txData["toAddress"] as String)
            .setValue(amount).build()
        transactionV2.setMaxAmountOutput(outputV2)
        val isTest = txData["isTest"] as? Boolean ?: true
        val signingInput = BitcoinV2.SigningInput.newBuilder()
            .setBuilder(transactionV2)
            .setChainInfo(
                if (isTest) BitcoinV2.ChainInfo.newBuilder().setP2PkhPrefix(111).setP2ShPrefix(196).setHrp("tb")
                else BitcoinV2.ChainInfo.newBuilder().setP2PkhPrefix(0).setP2ShPrefix(5).setHrp("bc")
            )
            // The compiler needs the signer's public key to match each input.
            .addPublicKeys(ByteString.copyFrom(publicKey))
        val inputData = Bitcoin.SigningInput.newBuilder()
            .setSigningV2(signingInput).build().toByteArray()
        val preSigningOutput = Bitcoin.PreSigningOutput.parseFrom(
            TransactionCompiler.preImageHashes(CoinType.BITCOIN, inputData))
        // BitcoinV2 reports its sighashes in preSigningResultV2, not hashPublicKeys.
        val preV2 = preSigningOutput.preSigningResultV2
        if (preSigningOutput.errorValue != 0 || preV2.errorValue != 0 ||
            preV2.sighashesCount != utxos.size) return null
        val signatureVec = DataVector()
        val pubkeyVec = DataVector()
        for (h in preV2.sighashesList) {
            val method = h.signingMethod
            if ((method != BitcoinV2.PreSigningOutput.SigningMethod.Legacy &&
                    method != BitcoinV2.PreSigningOutput.SigningMethod.Segwit) ||
                !h.publicKey.toByteArray().contentEquals(publicKey) || h.sighash.size() != 32) return null
            signatureVec.add(privateKey.signAsDER(h.sighash.toByteArray()))
            pubkeyVec.add(publicKey)
        }
        val output = Bitcoin.SigningOutput.parseFrom(TransactionCompiler.compileWithSignatures(
            CoinType.BITCOIN,
            inputData,
            signatureVec,
            pubkeyVec
        ))
        val signed = output.signingResultV2
        if (output.errorValue != 0 || signed.errorValue != 0 || signed.encoded.isEmpty) return null
        return Numeric.toHexString(signed.encoded.toByteArray())
    }

    private fun signBitcoinTransactionMaxValue(wallet: HDWallet?, path: String, txData: Map<String, Any>, coinType: CoinType, pk: PrivateKey?): String {
        if (coinType == CoinType.BITCOIN && isTaprootSpend(txData)) {
            return planBitcoinTaproot(pk ?: wallet!!.getKey(coinType, path), txData)
        }
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        val utxos: List<Map<String, Any>> = txData["utxo"] as List<Map<String, Any>>
        val useMaxAmount: Boolean = txData["max"] as Boolean
        val amount: Long = (txData["amount"] as Number).toLong()

        val input = Bitcoin.SigningInput.newBuilder()
            .setByteFee((txData["byteFee"] as Number).toLong())
            .setChangeAddress(txData["changeAddress"] as String)
            .setToAddress(txData["toAddress"] as String)
            .setCoinType(coinType.value())
            .setHashType(BitcoinScript.hashTypeForCoin(coinType))
            .addPrivateKey(ByteString.copyFrom(privateKey.data()))
        if (useMaxAmount) {
            input.setUseMaxAmount(true)
        } else {
            input.setAmount(amount)
        }
        for (utx in utxos) {
            val txHash = Numeric.hexStringToByteArray(utx["txid"] as String)
            txHash.reverse()
            val outPoint = Bitcoin.OutPoint.newBuilder()
                .setHash(ByteString.copyFrom(txHash))
                .setIndex(utx["vout"] as Int)
                .setSequence(utxoSequence(coinType))
                .build()
            val txScript = Numeric.hexStringToByteArray(utx["script"] as String)
            val utxo = Bitcoin.UnspentTransaction.newBuilder()
                .setAmount((utx["value"] as String).toLong())
                .setOutPoint(outPoint)
                .setScript(ByteString.copyFrom(txScript))
                .build()
            input.addUtxo(utxo)
        }
        val plan = AnySigner.plan(input.build(), coinType, Bitcoin.TransactionPlan.parser())
        val output = AnySigner.sign(input.setPlan(plan).build(), coinType, Bitcoin.SigningOutput.parser())
        if (output.errorValue != 0 || output.encoded.isEmpty) return ""
        val encoded = output.encoded
        val total = encoded.size()
        if (coinType != CoinType.BITCOIN || total <= 6 ||
            encoded.byteAt(4).toInt() != 0 || encoded.byteAt(5).toInt() != 1) return total.toString()
        // BIP-141 weight = 3 * stripped size + total serialized size.
        fun compactSize(count: Int) = if (count < 253) 1 else if (count <= 65535) 3 else 5
        val tx = output.transaction
        var stripped = 8 + compactSize(tx.inputsCount) + compactSize(tx.outputsCount)
        for (input in tx.inputsList) stripped += 40 + compactSize(input.script.size()) + input.script.size()
        for (out in tx.outputsList) stripped += 8 + compactSize(out.script.size()) + out.script.size()
        return ((3 * stripped + total + 3) / 4).toString()
    }

    private fun signFilecoinTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.FILECOIN, path)
        val gasLimit: String = txData["gasLimit"] as String
        val gasFeeCap: String = txData["gasFeeCap"] as String
        val gasPremium: String = txData["gasPremium"] as String
        val nonce: String = txData["nonce"] as String
        val toAddress: String = txData["toAddress"] as String
        val amount: String = txData["amount"] as String
        val input = Filecoin.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setTo(toAddress)
            .setNonce(nonce.toLong())
            .setValue(ByteString.copyFrom(BigInteger((amount), 16).toByteArray()))
            .setGasLimit(gasLimit.toLong())
            .setGasFeeCap(ByteString.copyFrom(BigInteger((gasFeeCap), 16).toByteArray()))
            .setGasPremium(ByteString.copyFrom(BigInteger(gasPremium, 16).toByteArray()))

        val result = AnySigner.sign(input.build(), CoinType.FILECOIN, Filecoin.SigningOutput.parser())
        return result.json

    }

    private fun signAlgorandTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(CoinType.ALGORAND, path)
        val type: String = txData["type"] as String
        val amount: Long = (txData["amount"] as String).toLong()
        val genesisHash: ByteArray? = aBase64.decode(txData["genesisHash"] as String, 16)
        val fee: Long = (txData["fee"] as Int).toLong()
        val round: Long = (txData["round"] as Int).toLong()
        val toAddress: String = txData["toAddress"] as String
        val input = Algorand.SigningInput.newBuilder()
            .setGenesisId(txData["genesisId"] as String)
            .setGenesisHash(ByteString.copyFrom(genesisHash))
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setFirstRound(round)
            .setLastRound(round + fee)
            .setFee(fee)

        when (type) {
            "Asset" -> {
                val assetId: Long = (txData["assetId"] as String).toLong()
                input.setAssetTransfer(Algorand.AssetTransfer.newBuilder()
                    .setAmount(amount)
                    .setAssetId(assetId)
                    .setToAddress(toAddress)
                )
            }
            "Add" -> {
                val assetId: Long = (txData["assetId"] as String).toLong()
                input.setAssetOptIn(
                    Algorand.AssetOptIn.newBuilder().setAssetId(assetId)
                )
            }
            else -> {
                input.setTransfer(Algorand.Transfer.newBuilder()
                    .setAmount(amount)
                    .setToAddress(toAddress))

            }
        }

        val result = AnySigner.sign(input.build(), CoinType.ALGORAND, Algorand.SigningOutput.parser())
        val rValue: Map<String, Any> = mapOf("result" to true, "signHash" to Numeric.toHexString(result.encoded.toByteArray()))
        return JSONObject(rValue).toString()
    }

    private fun signPOLKADOTTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, coinType: CoinType, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(coinType, path)
        val amount: String = txData["amount"] as String
        val genesisHash: ByteArray = Numeric.hexStringToByteArray(txData["genesisHash"] as String)
        val blockHash: ByteArray = Numeric.hexStringToByteArray(txData["blockHash"] as String)
        val nonce: Long = (txData["nonce"] as Int).toLong()
        val specVersion: Int = txData["specVersion"] as Int
        val transactionVersion: Int = txData["transactionVersion"] as Int
        val toAddress: String = txData["toAddress"] as String
        val blockNumber: Long = (txData["blockNumber"] as Int).toLong()
        val input = Polkadot.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setGenesisHash(ByteString.copyFrom(genesisHash))
            .setBlockHash(ByteString.copyFrom(blockHash))
            .setNonce(nonce)
            .setSpecVersion(specVersion)
            .setTransactionVersion(transactionVersion)
            .setNetwork(coinType.ss58Prefix())
            .setMultiAddress(true)
            .setEra(
                Polkadot.Era.newBuilder()
                    .setBlockNumber(blockNumber)
                    .setPeriod(64).build()
            )
            .setBalanceCall(
                Polkadot.Balance.newBuilder()
                    .setTransfer(
                        Polkadot.Balance.Transfer.newBuilder()
                            .setValue(ByteString.copyFrom(Numeric.hexStringToByteArray(amount)))
                            .setToAddress(toAddress)
                    ).build()
            ).build()
        val output = AnySigner.sign(input, coinType, Polkadot.SigningOutput.parser())
        // author_submitExtrinsic needs 0x; this Numeric omits it (iOS adds it).
        return "0x" + Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun signAptosTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(CoinType.APTOS, path)

        if (txData["type"] == "WC_APT") {
            val encoded = txData["encodedTransaction"] as? String ?: return ""
            val chain = txData["chainId"] as? Int ?: return ""
            if (encoded.length > 90_000) return ""
            return try {
                val raw = java.util.Base64.getDecoder().decode(encoded)
                AptosRawTransactionSigner.sign(raw, chain, privateKey)?.let {
                    Numeric.toHexString(it)
                } ?: ""
            } catch (_: Exception) { "" }
        }

        val input = AptosTransferParameters.build(txData) ?: return ""
        if (input.sender != AptosTransferParameters.address(CoinType.APTOS.deriveAddress(privateKey))) return ""
        input.setPrivateKey(ByteString.copyFrom(privateKey.data()))
        val output = AnySigner.sign(input.build(), CoinType.APTOS, Aptos.SigningOutput.parser())
        if (output.errorValue != 0 || output.encoded.isEmpty) return ""
        return Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun signSuiTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String {
        val privateKey = pk ?: wallet!!.getKey(CoinType.SUI, path)

        if (txData["type"] == "WC_SUI") {
            return SuiRawTransactionSigner.sign(txData["transaction"] as? String, privateKey) ?: ""
        }

        val input = SuiTransferParameters.build(txData) ?: return ""
        if (txData["type"] == "SUI_TRANSFER" &&
            SuiTransferParameters.address(txData["fromAddress"]) != CoinType.SUI.deriveAddress(privateKey)) return ""
        val output = AnySigner.sign(input.setPrivateKey(ByteString.copyFrom(privateKey.data())).build(),
            CoinType.SUI, Sui.SigningOutput.parser())
        if (output.errorValue != 0 || output.unsignedTx.isEmpty() || output.signature.isEmpty()) return ""
        return if (txData["type"] == "SUI_TRANSFER") output.unsignedTx + "|" + output.signature else output.unsignedTx
    }

    private fun signTonTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.TON, path)

        val expireAt = (txData["expireAt"] as? Number)?.toInt() ?: return null
        val sequenceNumber = (txData["sequenceNumber"] as? Number)?.toInt() ?: return null
        val toAddress = txData["toAddress"] as? String ?: return null
        val fromAddress = txData["fromAddress"] as? String ?: return null
        val amount = tonHexAmount(txData["amount"]) ?: return null
        val contractAddress = txData["contractAddress"] as? String ?: ""
        val memo = txData["memo"] as? String ?: ""
        val bounceable = txData["bounceable"] as? Boolean ?: true
        val mode = TheOpenNetwork.SendMode.PAY_FEES_SEPARATELY_VALUE or TheOpenNetwork.SendMode.IGNORE_ACTION_PHASE_ERRORS_VALUE

        val transfer = if (contractAddress.isEmpty()) {
            TheOpenNetwork.Transfer.newBuilder()
                .setDest(toAddress)
                .setAmount(amount)
                .setMode(mode)
                .setBounceable(bounceable)
                .setComment(memo)
                .build()
        } else {
            // contractAddress is the sender's jetton wallet. The message carries
            // a little TON for gas (attachedAmount); the jetton amount goes in
            // the jetton payload.
            val attached = tonHexAmount(txData["attachedAmount"]) ?: return null
            val forward = tonHexAmount(txData["forwardAmount"] ?: "01") ?: return null
            val jettonTransfer = TheOpenNetwork.JettonTransfer.newBuilder()
                .setJettonAmount(amount)
                .setToOwner(toAddress)
                .setResponseAddress(fromAddress)
                .setForwardAmount(forward)
                .build()
            TheOpenNetwork.Transfer.newBuilder()
                .setDest(contractAddress)
                .setAmount(attached)
                .setMode(mode)
                .setComment(memo)
                .setBounceable(true)
                .setJettonTransfer(jettonTransfer)
                .build()
        }

        val input = TheOpenNetwork.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .addMessages(transfer)
            .setSequenceNumber(sequenceNumber)
            .setExpireAt(expireAt)
            .setWalletVersion(TheOpenNetwork.WalletVersion.WALLET_V4_R2)
            .build()

        val output = AnySigner.sign(input, CoinType.TON, TheOpenNetwork.SigningOutput.parser())
        // `encoded` is already the base64 BOC; re-encoding it corrupted every transfer.
        if (output.encoded.isEmpty()) return null
        // withHash: also return the external message hash, the ID explorers
        // and toncenter's transactionsByMessage look the transfer up by.
        if (txData["withHash"] == true) {
            return org.json.JSONObject()
                .put("boc", output.encoded)
                .put("hash", Numeric.toHexString(output.hash.toByteArray()))
                .toString()
        }
        return output.encoded
    }

    /** Big-endian bytes of a hex amount ("1a2b", "0x1a2b", odd length ok). */
    private fun tonHexAmount(raw: Any?): ByteString? {
        var hex = (raw as? String)?.removePrefix("0x")?.removePrefix("0X") ?: return null
        if (hex.isEmpty() || !hex.all { it.isDigit() || it.lowercaseChar() in 'a'..'f' }) return null
        if (hex.length % 2 == 1) hex = "0$hex"
        return ByteString.copyFrom(Numeric.hexStringToByteArray(hex))
    }

    private fun validStellarSigningInput(txData: Map<String, Any>): Boolean {
        fun positive(value: Any?, max: Long): Boolean {
            val text = value as? String ?: return false
            if (text.isEmpty() || !text.all { it in '0'..'9' }) return false
            val number = text.toLongOrNull() ?: return false
            return number > 0 && number <= max && number.toString() == text
        }
        val recipient = txData["toAddress"] as? String ?: return false
        if (recipient.isEmpty() || !positive(txData["amount"], Long.MAX_VALUE) ||
            !positive(txData["sequence"], Long.MAX_VALUE) ||
            !positive(txData["fee"], Int.MAX_VALUE.toLong())) return false
        if (txData.containsKey("memo")) {
            val memo = txData["memo"] as? String ?: return false
            if (memo.toByteArray(Charsets.UTF_8).size > 28) return false
        }
        if (txData.containsKey("passphrase")) {
            val network = txData["passphrase"] as? String ?: return false
            if (network.isEmpty()) return false
        }
        return true
    }

    private fun signStellarTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        if (!validStellarSigningInput(txData)) return null
        val privateKey = pk ?: wallet?.getKey(CoinType.STELLAR, path) ?: return null

        val toAddress: String = txData["toAddress"] as String
        val amount: Long = (txData["amount"] as String).toLong()
        val fee: Int = (txData["fee"] as String).toInt()
        val sequence: Long = (txData["sequence"] as String).toLong()
        val memo: String? = txData["memo"] as String?
        val passphrase: String = txData["passphrase"] as String? ?: "Public Global Stellar Network ; September 2015"

        val opPayment = Stellar.OperationPayment.newBuilder()
            .setDestination(toAddress)
            .setAmount(amount)
            .build()

        val inputBuilder = Stellar.SigningInput.newBuilder()
            .setPassphrase(passphrase)
            .setAccount(CoinType.STELLAR.deriveAddress(privateKey))
            .setFee(fee)
            .setSequence(sequence)
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setOpPayment(opPayment)

        if (!memo.isNullOrEmpty()) {
            inputBuilder.setMemoText(Stellar.MemoText.newBuilder().setText(memo).build())
        }

        val output = AnySigner.sign(inputBuilder.build(), CoinType.STELLAR, Stellar.SigningOutput.parser())
        if (output.errorValue != 0 || output.signature.isEmpty()) return null
        if (txData["returnMetadata"] == true) {
            val preimage = TxCompiler.PreSigningOutput.parseFrom(
                TransactionCompiler.preImageHashes(CoinType.STELLAR, inputBuilder.build().toByteArray()))
            if (preimage.errorValue != 0 || preimage.dataHash.size() != 32) return null
            return JSONObject().put("encoded", output.signature)
                .put("txHash", Numeric.toHexString(preimage.dataHash.toByteArray()).removePrefix("0x")).toString()
        }
        return output.signature
    }

    private fun signVeChainTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.VECHAIN, path)

        // Integers arrive as decimal strings; numbers and 0x-hex are accepted
        // too. blockRef uses the full unsigned 64-bit range.
        fun u64(v: Any?): Long? = when (v) {
            is Number -> v.toLong()
            is String -> if (v.startsWith("0x") || v.startsWith("0X")) {
                v.substring(2).toULongOrNull(16)?.toLong()
            } else {
                v.toULongOrNull()?.toLong()
            }
            else -> null
        }
        val toAddress = txData["toAddress"] as? String ?: return null
        val amount: ByteArray = Numeric.hexStringToByteArray(txData["amount"] as? String ?: return null)
        val chainTag = u64(txData["chainTag"])?.takeIf { it in 0..0xFF }?.toInt() ?: return null
        val blockRef = u64(txData["blockRef"]) ?: return null
        val expiration = u64(txData["expiration"])?.takeIf { it in 0..0xFFFFFFFFL }?.toInt() ?: return null
        val gas = u64(txData["gas"]) ?: return null
        val nonce = u64(txData["nonce"]) ?: return null
        val gasPriceCoef = (u64(txData["gasPriceCoef"]) ?: 0L).coerceIn(0, 255).toInt()
        val data: String = txData["data"] as String? ?: ""

        val clause = VeChain.Clause.newBuilder()
            .setTo(toAddress)
            .setValue(ByteString.copyFrom(amount))
            .setData(ByteString.copyFrom(Numeric.hexStringToByteArray(data)))
            .build()

        val input = VeChain.SigningInput.newBuilder()
            .setChainTag(chainTag)
            .setBlockRef(blockRef)
            .setExpiration(expiration)
            .addClauses(clause)
            .setGas(gas)
            .setGasPriceCoef(gasPriceCoef)
            .setNonce(nonce)
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .build()

        val output = AnySigner.sign(input, CoinType.VECHAIN, VeChain.SigningOutput.parser())
        // Thor's POST /transactions needs 0x; this Numeric omits it (iOS adds it).
        return "0x" + Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun validNearSigningInput(txData: Map<String, Any>): Boolean {
        fun account(value: Any?): Boolean {
            val text = value as? String ?: return false
            return text.length in 2..64 && Regex("[a-z0-9]+([._-][a-z0-9]+)*").matches(text)
        }
        fun hex(value: Any?, bytes: Int): Boolean {
            val text = value as? String ?: return false
            return text.length == bytes * 2 && text.all { it in '0'..'9' || it in 'a'..'f' || it in 'A'..'F' }
        }
        val nonce = txData["nonce"] as? String ?: return false
        val number = nonce.toLongOrNull() ?: return false
        return account(txData["signerId"]) && account(txData["receiverId"]) &&
            hex(txData["blockHash"], 32) && hex(txData["amount"], 16) &&
            nonce.all { it in '0'..'9' } && number > 0 && number.toString() == nonce
    }

    private fun signNearTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        if (!validNearSigningInput(txData)) return null
        val privateKey = pk ?: wallet?.getKey(CoinType.NEAR, path) ?: return null

        val signerId: String = txData["signerId"] as String
        val receiverId: String = txData["receiverId"] as String
        val nonce: Long = (txData["nonce"] as String).toLong()
        val blockHash: String = txData["blockHash"] as String
        val amount: String = txData["amount"] as String

        val transfer = NEAR.Transfer.newBuilder()
            .setDeposit(ByteString.copyFrom(Numeric.hexStringToByteArray(amount)))
            .build()

        val action = NEAR.Action.newBuilder()
            .setTransfer(transfer)
            .build()

        val input = NEAR.SigningInput.newBuilder()
            .setSignerId(signerId)
            .setReceiverId(receiverId)
            .setNonce(nonce)
            .setBlockHash(ByteString.copyFrom(Numeric.hexStringToByteArray(blockHash)))
            .addActions(action)
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .build()

        val output = AnySigner.sign(input, CoinType.NEAR, NEAR.SigningOutput.parser())
        if (output.errorValue != 0 || output.signedTransaction.isEmpty) return null
        return aBase64.encodeToString(output.signedTransaction.toByteArray(), aBase64.NO_WRAP)
    }

    private fun signZilliqaTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.ZILLIQA, path)

        val toAddress: String = txData["toAddress"] as String
        val amount: ByteArray = Numeric.hexStringToByteArray(txData["amount"] as String)
        val gasPrice: ByteArray = Numeric.hexStringToByteArray(txData["gasPrice"] as String)
        val gasLimit: Long = (txData["gasLimit"] as String).toLong()
        val nonce: Long = (txData["nonce"] as Int).toLong()
        val version: Int = txData["version"] as Int
        val code: String = txData["code"] as String? ?: ""
        val data: String = txData["data"] as String? ?: ""

        val transaction = Zilliqa.Transaction.newBuilder()
            .setTransfer(
                Zilliqa.Transaction.Transfer.newBuilder()
                    .setAmount(ByteString.copyFrom(amount))
            )
            .build()

        val input = Zilliqa.SigningInput.newBuilder()
            .setVersion(version)
            .setNonce(nonce)
            .setTo(toAddress)
            .setGasPrice(ByteString.copyFrom(gasPrice))
            .setGasLimit(gasLimit)
            .setTransaction(transaction)
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .build()

        val output = AnySigner.sign(input, CoinType.ZILLIQA, Zilliqa.SigningOutput.parser())
        return output.json
    }

    private fun signThetaTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        val privateKey = pk ?: wallet!!.getKey(CoinType.THETA, path)

        val toAddress: String = txData["toAddress"] as String
        val thetaAmount: ByteArray = Numeric.hexStringToByteArray(txData["thetaAmount"] as String? ?: "0x0")
        val tfuelAmount: ByteArray = Numeric.hexStringToByteArray(txData["tfuelAmount"] as String)
        val sequence: Long = (txData["sequence"] as String).toLong()
        val fee: ByteArray = Numeric.hexStringToByteArray(txData["fee"] as String)

        val input = Theta.SigningInput.newBuilder()
            .setToAddress(toAddress)
            .setThetaAmount(ByteString.copyFrom(thetaAmount))
            .setTfuelAmount(ByteString.copyFrom(tfuelAmount))
            .setSequence(sequence)
            .setFee(ByteString.copyFrom(fee))
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .build()

        val output = AnySigner.sign(input, CoinType.THETA, Theta.SigningOutput.parser())
        return Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun validCardanoSigningInput(txData: Map<String, Any>): Boolean {
        fun positive(value: Any?): Boolean {
            val text = value as? String ?: return false
            val number = text.toLongOrNull() ?: return false
            return number > 0 && number.toString() == text
        }
        if ((txData["toAddress"] as? String).isNullOrEmpty() ||
            !positive(txData["amount"]) || !positive(txData["ttl"])) return false
        val utxos = txData["utxos"] as? List<*> ?: return false
        if (utxos.isEmpty()) return false
        val seen = mutableSetOf<String>()
        for (raw in utxos) {
            val utxo = raw as? Map<*, *> ?: return false
            val hash = utxo["txHash"] as? String ?: return false
            if (!Regex("[0-9a-fA-F]{64}").matches(hash)) return false
            val index = when (val value = utxo["outputIndex"]) {
                is Int -> value.toLong()
                is Long -> value
                else -> return false
            }
            if (index < 0 || index > 0xffffffffL || !positive(utxo["amount"]) ||
                (utxo["address"] as? String).isNullOrEmpty() ||
                !seen.add("${hash.lowercase()}:$index")) return false
        }
        return true
    }

    fun handlePlanCardanoTransaction(call: MethodCall, result: MethodChannel.Result) {
        try {
            val txData = call.argument<Map<String, Any>>("txData")
            val plan = txData?.let { planCardanoTransaction(it) }
            if (plan == null) result.error("invalid_cardano_plan", "Unable to plan Cardano transfer", null)
            else result.success(plan)
        } catch (_: Exception) {
            result.error("invalid_cardano_plan", "Unable to plan Cardano transfer", null)
        }
    }

    // Does not resolve keys or invoke AnySigner.sign.
    private fun planCardanoTransaction(txData: Map<String, Any>): Map<String, String>? {
        if (!validCardanoSigningInput(txData)) return null
        val change = txData["changeAddress"] as? String ?: return null
        if (change.isEmpty() || !CoinType.CARDANO.validate(change) ||
            !CoinType.CARDANO.validate(txData["toAddress"] as String)) return null
        val utxos = txData["utxos"] as List<Map<String, Any>>
        if (utxos.any { it["address"] != change }) return null
        val input = Cardano.SigningInput.newBuilder().setTtl((txData["ttl"] as String).toLong())
        for (utxo in utxos) {
            input.addUtxos(Cardano.TxInput.newBuilder()
                .setOutPoint(Cardano.OutPoint.newBuilder()
                    .setTxHash(ByteString.copyFrom(Numeric.hexStringToByteArray(utxo["txHash"] as String)))
                    .setOutputIndex((utxo["outputIndex"] as Number).toLong()))
                .setAddress(change).setAmount((utxo["amount"] as String).toLong()))
        }
        input.setTransferMessage(Cardano.Transfer.newBuilder()
            .setToAddress(txData["toAddress"] as String).setChangeAddress(change)
            .setAmount((txData["amount"] as String).toLong())
            .setUseMaxAmount(txData["useMaxAmount"] as? Boolean ?: false))
        val plan = AnySigner.plan(input.build(), CoinType.CARDANO, Cardano.TransactionPlan.parser())
        if (plan.errorValue != 0 || plan.amount <= 0 || plan.fee <= 0) return null
        return mapOf("amount" to plan.amount.toString(), "fee" to plan.fee.toString(),
            "change" to plan.change.toString(), "available" to plan.availableAmount.toString())
    }

    private fun signCardanoTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        if (!validCardanoSigningInput(txData)) return null
        val privateKey = pk ?: wallet?.getKey(CoinType.CARDANO, path) ?: return null

        val toAddress: String = txData["toAddress"] as String
        val amount: Long = (txData["amount"] as String).toLong()
        val ttl: Long = (txData["ttl"] as String).toLong()
        val utxos: List<Map<String, Any>> = txData["utxos"] as List<Map<String, Any>>

        val inputBuilder = Cardano.SigningInput.newBuilder()
            .setTtl(ttl)

        inputBuilder.addPrivateKey(ByteString.copyFrom(privateKey.data()))

        for (utxo in utxos) {
            val txHash: String = utxo["txHash"] as String
            val outputIndex: Long = (utxo["outputIndex"] as Number).toLong()
            val utxoAmount: Long = (utxo["amount"] as String).toLong()
            val utxoAddress: String = utxo["address"] as String

            inputBuilder.addUtxos(
                Cardano.TxInput.newBuilder()
                    .setOutPoint(
                        Cardano.OutPoint.newBuilder()
                            .setTxHash(ByteString.copyFrom(Numeric.hexStringToByteArray(txHash)))
                            .setOutputIndex(outputIndex)
                    )
                    .setAddress(utxoAddress)
                    .setAmount(utxoAmount)
            )
        }

        val transferMsg = Cardano.Transfer.newBuilder()
            .setToAddress(toAddress)
            .setChangeAddress(CoinType.CARDANO.deriveAddress(privateKey))
            .setAmount(amount)
            .setUseMaxAmount(txData["useMaxAmount"] as? Boolean ?: false)
            .build()

        inputBuilder.setTransferMessage(transferMsg)

        val plan = AnySigner.plan(inputBuilder.build(), CoinType.CARDANO, Cardano.TransactionPlan.parser())
        if (plan.errorValue != 0 || plan.amount <= 0 || plan.fee <= 0) return null
        inputBuilder.setPlan(plan)
        val output = AnySigner.sign(inputBuilder.build(), CoinType.CARDANO, Cardano.SigningOutput.parser())

        if (output.errorValue != 0 || output.errorMessage.isNotEmpty() || output.encoded.isEmpty) {
            return null
        }

        if (txData["returnMetadata"] == true) {
            if (output.txId.size() != 32) return null
            return JSONObject().put("encoded", "0x" + Numeric.toHexString(output.encoded.toByteArray()).removePrefix("0x"))
                .put("txHash", Numeric.toHexString(output.txId.toByteArray()).removePrefix("0x"))
                .put("amount", plan.amount.toString()).put("fee", plan.fee.toString())
                .put("change", plan.change.toString()).put("available", plan.availableAmount.toString())
                .toString()
        }
        return Numeric.toHexString(output.encoded.toByteArray())
    }

    private fun validMultiversXSigningInput(txData: Map<String, Any>): Boolean {
        fun decimal(value: Any?, zeroAllowed: Boolean = false): String? {
            val text = value as? String ?: return null
            if (text.isEmpty() || !text.all { it in '0'..'9' } ||
                (text != "0" && text.startsWith("0")) || (!zeroAllowed && text == "0")) return null
            return text
        }
        val recipient = txData["toAddress"] as? String ?: return false
        if (recipient.isEmpty() || decimal(txData["amount"], true) == null ||
            decimal(txData["nonce"], true)?.toLongOrNull() == null ||
            decimal(txData["gasPrice"])?.toLongOrNull() == null ||
            decimal(txData["gasLimit"])?.toLongOrNull() == null ||
            decimal(txData["version"])?.toIntOrNull() == null ||
            (txData["chainId"] as? String).isNullOrEmpty()) return false
        if (txData.containsKey("data") && txData["data"] !is String) return false
        return true
    }

    private fun signMultiversXTransaction(wallet: HDWallet?, path: String, txData: Map<String, Any>, pk: PrivateKey?): String? {
        if (!validMultiversXSigningInput(txData)) return null
        if (!CoinType.MULTIVERSX.validate(txData["toAddress"] as String)) return null
        val privateKey = pk ?: wallet?.getKey(CoinType.MULTIVERSX, path) ?: return null

        val toAddress: String = txData["toAddress"] as String
        val amount: String = txData["amount"] as String
        val nonce: Long = (txData["nonce"] as String).toLong()
        val gasPrice: Long = (txData["gasPrice"] as String).toLong()
        val gasLimit: Long = (txData["gasLimit"] as String).toLong()
        val data: String = txData["data"] as String? ?: ""
        val chainId: String = txData["chainId"] as String? ?: "1"
        val version: Int = (txData["version"] as String? ?: "1").toInt()

        val sender = CoinType.MULTIVERSX.deriveAddress(privateKey)

        val genericAction = MultiversX.GenericAction.newBuilder()
            .setAccounts(
                MultiversX.Accounts.newBuilder()
                    .setSenderNonce(nonce)
                    .setSender(sender)
                    .setReceiver(toAddress)
            )
            .setValue(amount)
            .setData(data)
            .setVersion(version)

        val input = MultiversX.SigningInput.newBuilder()
            .setPrivateKey(ByteString.copyFrom(privateKey.data()))
            .setGasPrice(gasPrice)
            .setGasLimit(gasLimit)
            .setChainId(chainId)
            .setGenericAction(genericAction)
            .build()

        val output = AnySigner.sign(input, CoinType.MULTIVERSX, MultiversX.SigningOutput.parser())
        if (output.errorValue != 0 || output.errorMessage.isNotEmpty() || output.encoded.isEmpty() || output.signature.isEmpty()) return null
        return output.encoded
    }
}
