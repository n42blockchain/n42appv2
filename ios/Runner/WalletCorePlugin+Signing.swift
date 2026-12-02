//
//  WalletCorePlugin+Signing.swift
//  Runner
//
//  Transaction signing functions for all supported chains.
//

import Flutter
import UIKit
import WalletCore

extension WalletCorePlugin {

    private func resolveSigningPrivateKey(
        wallet: HDWallet?,
        coin: CoinType,
        path: String,
        privateKey: PrivateKey?
    ) -> PrivateKey? {
        if let privateKey = privateKey {
            return privateKey
        }
        return wallet?.getKey(coin: coin, derivationPath: path)
    }

    func signTransaction_maxValue(wallet: HDWallet?, coin: String, path: String, txData: [String: Any],pk: PrivateKey?) -> String? {
        let chainType:String = self.getChainTypeWithCoinString(coin: coin)
        let coinType:CoinType? = self.getCoinTypeWithCoinString(coin: coin)
        var txHash: String?
        switch chainType{
        case "Bitcoin":
            txHash = signBitcoinTransaction_maxValue(wallet: wallet, path: path, txData: txData,coinType: coinType!,pk: pk)
            break
        default:
            txHash=nil
        }
        return txHash
    }

    func signTransaction(wallet: HDWallet?, coin: String, path: String, txData: [String: Any],pk: PrivateKey?) -> String? {
        let chainType:String = self.getChainTypeWithCoinString(coin: coin)
        let coinType:CoinType? = self.getCoinTypeWithCoinString(coin: coin)
        var txHash: String?
        switch chainType{
        case "Bitcoin":
            txHash = signBitcoinTransaction(wallet: wallet, path: path, txData: txData,coinType: coinType!,pk: pk)
            break
        case "Ethereum":
            txHash = signEthereumTransaction_erc721(wallet: wallet, path: path, txData: txData,coinType: coinType!,privateKey: pk)
            break
        case "Tron":
            txHash = signTronTransaction(wallet: wallet, path: path, txData: txData,pk: pk)
            break
        case "Tezos":
            txHash = signTezosTransaction(wallet: wallet, path: path, txData: txData,pk: pk)
            break
        case "Solana":
            txHash = signSolanaTransaction(wallet: wallet, path: path, txData: txData,pk: pk)
            break
        case "Ripple":
            txHash = signXrpTransaction(wallet: wallet, path: path, txData: txData,pk: pk)
            break
        case "Cosmos":
            txHash = signCosmosTransaction(wallet: wallet, coin: coin, path: path, txData: txData,pk: pk)
            break
        case "Filecoin":
            txHash = signFilecoinTransaction(wallet: wallet, path: path, txData: txData, coinType: coinType!, privateKey: pk)
            break
        case "Polkadot":
            txHash = signPolkadotTransaction(wallet: wallet, path: path, txData: txData, coinType: coinType!, privateKey: pk)
            break
        case "Acala":
            txHash = signPolkadotTransaction(wallet: wallet, path: path, txData: txData, coinType: coinType!, privateKey: pk)
            break
        case "Kusama":
            txHash = signPolkadotTransaction(wallet: wallet, path: path, txData: txData, coinType: coinType!, privateKey: pk)
            break
        case "Aptos":
            txHash = signAptosTransaction(wallet: wallet, path: path, txData: txData, privateKey: pk)
            break
        case "Sui":
            txHash = signSuiTransaction(wallet: wallet, path: path, txData: txData, privateKey: pk)
            break
        case "Ton":
            txHash = signTonTransaction(wallet: wallet, path: path, txData: txData, privateKey: pk)
            break
        case "Zilliqa":
            txHash = signZilTransaction(wallet: wallet, path: path, txData: txData, privateKey: pk)
            break
        case "Stellar":
            txHash = signStellarTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        case "VeChain":
            txHash = signVeChainTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        case "Near":
            txHash = signNearTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        case "Theta":
            txHash = signThetaTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        case "Cardano":
            txHash = signCardanoTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        case "MultiversX":
            txHash = signMultiversXTransaction(wallet: wallet, path: path, txData: txData, pk: pk)
            break
        default:
            txHash=nil
        }
        return txHash
    }

    func signTransaction_byteArray(wallet: HDWallet?, coin: String, path: String, txData: [String: Any],pk: PrivateKey?) -> String? {
        var txHash: String?
        switch coin {
        case "ALGO":
            txHash = signAlgorandTransaction(wallet: wallet, path: path, txData: txData,coinType: CoinType.algorand, privateKey: pk)

        default:
            txHash = objToJson(from: ["result":false,"signHash":""])
        }
        return txHash

    }

    func signMessage(wallet: HDWallet?, coin: String, path: String, txData: String,pk: PrivateKey?) -> String? {
        guard let coinType = self.getCoinTypeWithCoinString(coin: coin),
              let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else {
            return nil
        }
        if let messageData = handHexData(from: txData) {
            let digestData = coin == "TRX" && messageData.count != 32
                ? Hash.sha256(data: messageData)
                : messageData
            if let ba = privateKey.sign(digest: digestData, curve: coinType.curve) {
                return ba.hexString
            }
        }

        return nil
    }

    /// Cosmos-SDK bank send (ATOM, INJ, OSMO, TIA, DYDX, NTRN…). Signs in
    /// protobuf mode for /cosmos/tx/v1beta1/txs and returns the base64
    /// `tx_bytes`. The coin selects the bech32 prefix, key type (Injective's
    /// ethsecp256k1) and address of the chain being signed for.
    func signCosmosTransaction(wallet: HDWallet?, coin: String, path:String, txData: [String: Any], pk: PrivateKey?)-> String?{
        guard let coinType = getCoinTypeWithCoinString(coin: coin),
              let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else {
            return nil
        }
        func u64(_ v: Any?) -> UInt64? {
            if let n = v as? NSNumber { return n.uint64Value }
            if let s = v as? String { return UInt64(s) }
            return nil
        }
        guard let toAddress = txData["toAddress"] as? String,
              let chainId = txData["chainId"] as? String, !chainId.isEmpty,
              let accountNumber = u64(txData["accountNumber"]),
              let sequence = u64(txData["sequence"]),
              let feeMap = txData["fee"] as? [String: Any],
              let gas = u64(feeMap["gas"]),
              let feeAmount = feeMap["amount"] as? String,
              let feeDenom = feeMap["denom"] as? String,
              let amountMap = txData["amount"] as? [String: Any],
              let amount = amountMap["amount"] as? String,
              let denom = amountMap["denom"] as? String else {
            return nil
        }
        let fromAddress = coinType.deriveAddress(privateKey: privateKey)

        let input = CosmosSigningInput.with{
            $0.signingMode = .protobuf
            $0.privateKey = privateKey.data
            $0.chainID = chainId
            $0.accountNumber = accountNumber
            $0.sequence = sequence
            $0.memo = txData["memo"] as? String ?? ""
            $0.mode = .sync
            $0.fee = CosmosFee.with{
                $0.gas = gas
                $0.amounts = [CosmosAmount.with{
                    $0.amount = feeAmount
                    $0.denom = feeDenom
                }]
            }
            $0.messages = [CosmosMessage.with{
                $0.sendCoinsMessage = CosmosMessage.Send.with{
                    $0.fromAddress = fromAddress
                    $0.toAddress = toAddress
                    $0.amounts = [CosmosAmount.with{
                        $0.amount = amount
                        $0.denom = denom
                    }]
                }
            }]
        }
        let output: CosmosSigningOutput = AnySigner.sign(input: input, coin: coinType)
        guard output.errorMessage.isEmpty,
              let data = output.serialized.data(using: .utf8),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let txBytes = json["tx_bytes"] as? String, !txBytes.isEmpty else {
            return nil
        }
        return txBytes
    }

    func signTezosTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],pk: PrivateKey?) -> String? {
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.tezos, path: path, privateKey: pk) else {
            return nil
        }
        let branchStr: String = txData["branch"] as! String
        let reveal: Bool = txData["reveal"] as! Bool
        let counter: Int64 = txData["counter"] as! Int64
        let amount: Int64 = txData["amount"] as! Int64
        let toAddress: String = txData["toAddress"] as! String
        let fee : Int64 = txData["fee"] as! Int64
        let gasLimit : Int64 = txData["gasLimit"] as! Int64
        let storageLimit : Int64 = txData["storageLimit"] as! Int64
        let contractAddres : String = txData["contractAddres"] as! String
        let fromAddress : String = CoinType.tezos.deriveAddress(privateKey: privateKey)

        var tOperation : TezosOperation = TezosOperation.init()
        tOperation.storageLimit=storageLimit
        tOperation.fee=fee
        tOperation.kind=TW_Tezos_Proto_Operation.OperationKind.transaction
        tOperation.source=fromAddress
        tOperation.gasLimit=gasLimit

        var transactionOperationData = TezosTransactionOperationData.init()
        if contractAddres=="" {
            transactionOperationData.amount=amount
            transactionOperationData.destination=toAddress
        }else {
            transactionOperationData.amount=0
            transactionOperationData.destination=contractAddres
            transactionOperationData.parameters.fa12Parameters.entrypoint = "transfer"
            transactionOperationData.parameters.fa12Parameters.from = fromAddress
            transactionOperationData.parameters.fa12Parameters.to = toAddress
            transactionOperationData.parameters.fa12Parameters.value = String(amount)
        }
        tOperation.transactionOperationData=transactionOperationData
        var input = TezosSigningInput.with{
            $0.privateKey = privateKey.data
        }
        if reveal == false {
            tOperation.counter=counter+1
            input.operationList = TezosOperationList.with{
                $0.branch = branchStr
                $0.operations.append(
                   TezosOperation.with{
                       $0.storageLimit=storageLimit
                       $0.fee=fee
                       $0.kind=TW_Tezos_Proto_Operation.OperationKind.reveal
                       $0.source=fromAddress
                       $0.gasLimit=gasLimit
                       $0.counter=counter
                       $0.revealOperationData=TezosRevealOperationData.with{
                           $0.publicKey=privateKey.getPublicKeyEd25519().data
                       }
                   }
                )
                $0.operations.append(tOperation)
            }
        }else{
            tOperation.counter=counter
            input.operationList = TezosOperationList.with{
                $0.branch = branchStr
                $0.operations.append(tOperation)
            }
        }
        let result: TezosSigningOutput = AnySigner.sign(input: input, coin: CoinType.tezos)
        return result.encoded.hexString
    }

    func signXrpTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],pk: PrivateKey?) -> String? {
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.xrp, path: path, privateKey: pk) else {
            return nil
        }
        let amount: Int64 = Int64.init(txData["amount"] as! String)!
        let sequence : Int32 = txData["sequence"] as! Int32
        let ledgerIndex : Int32 = txData["ledgerIndex"] as! Int32
        let fee : Int64 = Int64.init(txData["fee"] as! String)!
        let account : String = CoinType.xrp.deriveAddress(privateKey: privateKey)
        let destination : String = txData["toAddress"] as! String
        let txType : String = txData["txType"] as! String//Trustline,XRP,XRPL,
        let issuer : String = txData["issuer"] as! String
        let currency : String = txData["currency"] as! String
        // Exchange deposits are credited by destination tag; dropping it loses funds.
        var destinationTag: UInt64? = nil
        if let raw = txData["destinationTag"], !(raw is NSNull) {
            let parsed: UInt64? = (raw as? NSNumber)?.uint64Value ?? UInt64("\(raw)")
            guard let tag = parsed, tag <= UInt64(UInt32.max) else { return nil }
            destinationTag = tag
        }

        var input = RippleSigningInput.with{
            $0.privateKey=privateKey.data
            $0.fee=fee
            $0.sequence=UInt32(sequence)
            $0.lastLedgerSequence = UInt32(ledgerIndex+20)
            $0.account=account
        }

        if txType == "Trustline" {
            input.opTrustSet=RippleOperationTrustSet.with{
                $0.limitAmount=RippleCurrencyAmount.with{
                    $0.currency=currency
                    $0.issuer=issuer
                    $0.value=String(amount)
                }
            }
        }else if txType == "XRPL" {
            input.opPayment=RippleOperationPayment.with{
                $0.currencyAmount=RippleCurrencyAmount.with{
                    $0.currency=currency
                    $0.issuer=issuer
                    $0.value=String(amount)
                }
                $0.destination=destination
                if let tag = destinationTag { $0.destinationTag = tag }
            }
        }else {
            input.opPayment=RippleOperationPayment.with{
                $0.destination=destination
                $0.amount=amount
                if let tag = destinationTag { $0.destinationTag = tag }
            }
        }


        let result: RippleSigningOutput = AnySigner.sign(input: input, coin: CoinType.xrp)
        return result.encoded.hexString
     }

    func signEthereumTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],coinType:CoinType,privateKey: PrivateKey?) -> String? {

//        let privateKey = wallet!.getKey(coin: coinType, derivationPath: path)
        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: privateKey) else {
            return nil
        }

        let chainId : String = txData["chainId"] as! String
        let gasLimit : String = txData["gasLimit"] as! String
        let gasPrice : String = txData["gasPrice"] as! String
        let nonce : String = txData["nonce"] as! String
        let toAddress : String = txData["toAddress"] as! String
        let amount : String = txData["amount"] as! String

        var input = EthereumSigningInput.with{
            //Data(hexString: gasPrice)!
            $0.chainID = handHexData(from: chainId)!
            $0.gasPrice = handHexData(from: gasPrice)!
            $0.gasLimit = handHexData(from: gasLimit)!
            $0.nonce = handHexData(from: nonce)!
            $0.privateKey=pk.data
        }
        let contract: String = txData["contract"] as! String
        if contract == "" {
            input.toAddress=toAddress
            input.transaction=EthereumTransaction.with{
                $0.transfer = EthereumTransaction.Transfer.with {
//                    $0.amount = Data(hexString: amount)
                    $0.amount = handHexData(from: amount)!
                }
            }
        }else{
            input.toAddress=contract
            input.transaction=EthereumTransaction.with{
                $0.erc20Transfer=EthereumTransaction.ERC20Transfer.with{
//                    $0.amount=Data(hexString: amount)!
                    $0.amount = handHexData(from: amount)!
                    $0.to=toAddress
                }
            }
        }
        let output: EthereumSigningOutput = AnySigner.sign(input: input, coin: coinType)
        return output.encoded.hexString
        /*let privateKey = wallet.getKey(coin: CoinType.ethereum, derivationPath: path)
        let opJson =  objToJson(from:txData)
        let result = AnySigner.signJSON(opJson!, key: privateKey.data, coin: CoinType.ethereum)
        return result*/
      }

    func signEthereumTransaction_erc721(wallet: HDWallet?, path: String, txData:  [String: Any],coinType:CoinType,privateKey: PrivateKey?) -> String? {
        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: privateKey) else {
            return nil
        }

        let chainId : String = txData["chainId"] as! String
        let gasLimit : String = txData["gasLimit"] as! String
        let gasPrice : String = txData["gasPrice"] as! String
        let gasPrice2 : String = txData["gasPrice2"] as! String
        let nonce : String = txData["nonce"] as! String
        let toAddress : String = txData["toAddress"] as! String
        let amount : String = txData["amount"] as! String
        let erc721Or1155 : String = txData["erc721Or1155"] as! String
        let messageData :String = txData["msgData"] as! String
        let is1559 : String = txData["is1559"] as! String

        var input = EthereumSigningInput.with{
            //Data(hexString: gasPrice)!
            //$0.txMode = TW_Ethereum_Proto_TransactionMode.enveloped
            $0.chainID = handHexData(from: chainId)!
            //$0.gasPrice = handHexData(from: gasPrice)!
            //$0.maxInclusionFeePerGas = handHexData(from: gasPrice2)!
            //$0.maxFeePerGas = handHexData(from: gasPrice)!
            $0.gasLimit = handHexData(from: gasLimit)!
            $0.nonce = handHexData(from: nonce)!
            $0.privateKey=pk.data
        }
        if is1559 == "true" {
            input.maxFeePerGas=handHexData(from: gasPrice)!
            input.maxInclusionFeePerGas = handHexData(from: gasPrice2)!
            input.txMode = TW_Ethereum_Proto_TransactionMode.enveloped
        }else{
            input.gasPrice=handHexData(from: gasPrice)!
            input.txMode = TW_Ethereum_Proto_TransactionMode.legacy
        }
        let contract: String = txData["contract"] as! String
        if contract == "" {
            input.toAddress=toAddress
            input.transaction=EthereumTransaction.with{
                $0.transfer = EthereumTransaction.Transfer.with {
//                    $0.amount = Data(hexString: amount)
                    $0.amount = handHexData(from: amount)!
                    $0.data = handHexData(from: messageData)!
                    //Data(from: String.Encoding.utf8 as! Decoder)！
                    //Data.init(messageData.Encoding.utf8)
                }
            }
        }else if erc721Or1155 == "721" {
            let fromAddress: String = coinType.deriveAddress(privateKey: pk)
            let tokenId: String = txData["tokenId"] as! String
            input.toAddress=contract
            input.transaction=EthereumTransaction.with{
                $0.erc721Transfer=EthereumTransaction.ERC721Transfer.with{
                    $0.from = fromAddress
                    $0.tokenID = handHexData(from: tokenId)!
                    $0.to=toAddress
                }
            }
        }else if erc721Or1155 == "1155" {
            let fromAddress: String = coinType.deriveAddress(privateKey: pk)
            let tokenId: String = txData["tokenId"] as! String
            let trValue: String = txData["trValue"] as! String
            input.toAddress=contract
            input.transaction=EthereumTransaction.with{
                $0.erc1155Transfer=EthereumTransaction.ERC1155Transfer.with{
                    $0.from = fromAddress
                    $0.tokenID = handHexData(from: tokenId)!
                    $0.to=toAddress
                    $0.value=handHexData(from: trValue)!
                }
            }
        }else if erc721Or1155 == "approve"{
            input.toAddress=contract
            input.transaction=EthereumTransaction.with{
                $0.erc20Approve=EthereumTransaction.ERC20Approve.with{
                    $0.amount=handHexData(from: amount)!
                    $0.spender=toAddress
                }
            }
        }
        else{
            input.toAddress=contract
            input.transaction=EthereumTransaction.with{
                $0.erc20Transfer=EthereumTransaction.ERC20Transfer.with{
//                    $0.amount=Data(hexString: amount)!
                    $0.amount = handHexData(from: amount)!
                    $0.to=toAddress
                }
            }
        }
        let output: EthereumSigningOutput = AnySigner.sign(input: input, coin: coinType)
        return output.encoded.hexString
      }

    func signSolanaTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],pk: PrivateKey?) -> String? {
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.solana, path: path, privateKey: pk) else {
            return nil
        }
        guard let type = txData["type"] as? String else { return nil }
        if type == "WC_SOL" {
            guard txData["encodeType"] as? String == "base64",
                  let transaction = txData["transaction"] as? String else { return nil }
            return signWalletConnectSolana(transaction, privateKey: privateKey)
        }
        let encodeType = txData["encodeType"] as! String
        var txHash: String?
        if type == "token" {
            let transferTransaction = txData["tokenTransferTransaction"] as! [String:String]
            let amount : String = transferTransaction["amount"] as! String
            let tokenMintAddress = transferTransaction["tokenMintAddress"] as! String
            let recipient = SolanaAddress(string: transferTransaction["recipientMainAddress"] as! String)?.defaultTokenAddress(tokenMintAddress: tokenMintAddress)
            let senderTokenAddress = SolanaAddress(string: transferTransaction["senderTokenAddress"] as! String)?.defaultTokenAddress(tokenMintAddress: tokenMintAddress)
            let decimals : String = transferTransaction["decimals"] as! String
            let contract = SolanaTokenTransfer.with{
                $0.recipientTokenAddress = recipient!
                $0.amount = UInt64.init(amount)!
                $0.tokenMintAddress = tokenMintAddress
                $0.senderTokenAddress = senderTokenAddress!
                $0.decimals = UInt32.init(decimals)!
            }
            var input = SolanaSigningInput.init()
            input.privateKey = privateKey.data
            input.tokenTransferTransaction = contract
            input.recentBlockhash = txData["recentBlockhash"] as! String
            let output: SolanaSigningOutput = AnySigner.sign(input: input, coin: CoinType.solana)
            txHash = output.encoded
        }else if type == "tokenCreate" {
            let transferTransaction = txData["tokenTransferTransaction"] as! [String:String]
            var recipientTokenAddress : String = transferTransaction["recipientTokenAddress"] as! String
            let recipientMainAddress : String = transferTransaction["recipientMainAddress"] as! String
            let amount : String = transferTransaction["amount"] as! String
            let tokenMintAddress = transferTransaction["tokenMintAddress"] as! String
            let senderTokenAddress = SolanaAddress(string: transferTransaction["senderTokenAddress"] as! String)?.defaultTokenAddress(tokenMintAddress: tokenMintAddress)
            let decimals : String = transferTransaction["decimals"] as! String

            var input = SolanaSigningInput.init()
            input.privateKey = privateKey.data
            input.recentBlockhash = txData["recentBlockhash"] as! String
            if recipientTokenAddress == "" {
                recipientTokenAddress = (SolanaAddress(string: recipientMainAddress)?.defaultTokenAddress(tokenMintAddress: tokenMintAddress))!
                input.createAndTransferTokenTransaction=SolanaCreateAndTransferToken.with{
                    $0.amount = UInt64.init(amount)!
                    $0.tokenMintAddress = tokenMintAddress
                    $0.senderTokenAddress = senderTokenAddress!
                    $0.decimals = UInt32.init(decimals)!
                    $0.recipientTokenAddress=recipientTokenAddress
                    $0.recipientMainAddress=recipientMainAddress
                }
            }else {
                input.tokenTransferTransaction=SolanaTokenTransfer.with{
                    $0.recipientTokenAddress = recipientTokenAddress
                    $0.amount = UInt64.init(amount)!
                    $0.tokenMintAddress = tokenMintAddress
                    $0.senderTokenAddress = senderTokenAddress!
                    $0.decimals = UInt32.init(decimals)!
                }
            }
            let output: SolanaSigningOutput = AnySigner.sign(input: input, coin: CoinType.solana)
            txHash = output.encoded
        }
        else{
            let transferTransaction = txData["transferTransaction"] as! [String:String]
            let recipient = transferTransaction["recipient"] as! String
            let value : String = transferTransaction["value"] as! String
            let contract = SolanaTransfer.with {
                $0.value = UInt64(value)!
                $0.recipient = recipient
            }
            var input = SolanaSigningInput.init()
            input.recentBlockhash = txData["recentBlockhash"] as! String
            input.privateKey = privateKey.data
            input.transferTransaction = contract
            let output: SolanaSigningOutput = AnySigner.sign(input: input, coin: CoinType.solana)
            txHash = output.encoded
        }
        return txHash
        /*
        let opJson =  objToJson(from:txData)
        let result = AnySigner.signJSON(opJson!, key: privateKey.data, coin: CoinType.solana)
        return result
         */
      }

    // WalletCore decodes and signs the original legacy/v0 message. Never
    // rebuild a transfer, refresh a blockhash or overwrite another signer's slot.
    private func signWalletConnectSolana(_ encoded: String, privateKey: PrivateKey) -> String? {
        // Resource bound only; this is not a network packet-size declaration.
        guard encoded.utf8.count <= 90_000,
              let original = Data(base64Encoded: encoded), original.count <= 65_536,
              let envelope = solanaSignatureEnvelope(original) else { return nil }
        do {
            let decoded = try SolanaDecodingTransactionOutput(serializedBytes:
                TransactionDecoder.decode(coinType: .solana, encodedTx: original))
            guard decoded.error == .ok, decoded.hasTransaction else { return nil }
            let raw = decoded.transaction
            let header: SolanaRawMessage.MessageHeader
            let keys: [String]
            let instructions: [SolanaRawMessage.Instruction]
            let loadedAccounts: Int
            switch raw.message {
            case .legacy(let message):
                header = message.header; keys = message.accountKeys
                instructions = message.instructions; loadedAccounts = 0
            case .v0(let message):
                header = message.header; keys = message.accountKeys
                instructions = message.instructions
                loadedAccounts = message.addressTableLookups.reduce(0) {
                    $0 + $1.writableIndexes.count + $1.readonlyIndexes.count
                }
            case .none: return nil
            @unknown default: return nil
            }
            let required = Int(header.numRequiredSignatures)
            guard required == envelope.count, required <= keys.count,
                  keys.count + loadedAccounts <= 256,
                  Int(header.numReadonlySignedAccounts) < required,
                  Int(header.numReadonlyUnsignedAccounts) <= keys.count - required,
                  instructions.allSatisfy({ instruction in
                      Int(instruction.programID) < keys.count &&
                      instruction.accounts.allSatisfy { Int($0) < keys.count + loadedAccounts }
                  }) else { return nil }
            let address = CoinType.solana.deriveAddress(privateKey: privateKey)
            let slots = keys.prefix(required).enumerated().filter { $0.element == address }
            guard slots.count == 1, let slot = slots.first?.offset else { return nil }
            var input = SolanaSigningInput()
            input.privateKey = privateKey.data
            input.rawMessage = raw
            input.txEncoding = .base64
            let signed = try SolanaSigningOutput(serializedBytes:
                AnySigner.nativeSign(data: try input.serializedData(), coin: .solana))
            guard signed.error == .ok,
                  let output = Data(base64Encoded: signed.encoded),
                  let result = solanaSignatureEnvelope(output),
                  result.count == envelope.count, result.offset == envelope.offset,
                  output.subdata(in: result.offset..<output.count) ==
                    original.subdata(in: envelope.offset..<original.count) else { return nil }
            for index in 0..<required where index != slot {
                let range = (envelope.prefix + index * 64)..<(envelope.prefix + (index + 1) * 64)
                guard output.subdata(in: range) == original.subdata(in: range) else { return nil }
            }
            let signatureRange = (envelope.prefix + slot * 64)..<(envelope.prefix + (slot + 1) * 64)
            guard privateKey.getPublicKeyEd25519().verify(
                signature: output.subdata(in: signatureRange),
                message: original.subdata(in: envelope.offset..<original.count)) else { return nil }
            return output.base64EncodedString()
        } catch { return nil }
    }

    // Read only the compact signature envelope. WalletCore owns message decoding.
    private func solanaSignatureEnvelope(_ data: Data) -> (count: Int, prefix: Int, offset: Int)? {
        var count = 0
        for index in 0..<3 {
            guard index < data.count else { return nil }
            let byte = data[index]
            if index == 2 && byte > 3 { return nil }
            count |= Int(byte & 0x7f) << (index * 7)
            if byte & 0x80 == 0 {
                guard count > 0, count <= 255, index == 0 || byte != 0 else { return nil }
                let prefix = index + 1
                let offset = prefix + count * 64
                guard offset < data.count else { return nil }
                return (count, prefix, offset)
            }
        }
        return nil
    }

    func signTronTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],pk:PrivateKey?) -> String? {
       let cmd = txData["cmd"] as! String
        var txHash: String?
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.tron, path: path, privateKey: pk) else {
            return nil
        }
        switch cmd {
        case "TRC20":
                let contract = TronTransferTRC20Contract.with {
                    $0.ownerAddress = txData["ownerAddress"] as! String
                    $0.toAddress = txData["toAddress"] as! String
                    $0.contractAddress = txData["contractAddress"] as! String
                    //$0.amount = Data(count: txData["amount"] as! Int64)!
                    $0.amount = handHexData(from: txData["amount"] as! String)!
                    //Data(hexString: txData["amount"] as! String)!
                }

                let input = TronSigningInput.with {
                    $0.transaction = TronTransaction.with {
                        $0.feeLimit = txData["feeLimit"] as! Int64
                        $0.transferTrc20Contract = contract
                        $0.timestamp = txData["timestamp"] as! Int64
                        $0.blockHeader = TronBlockHeader.with {
                            $0.timestamp = txData["blockTime"] as! Int64
                            $0.number = txData["number"] as! Int64
                            $0.version = txData["version"] as! Int32
                            $0.txTrieRoot = Data(hexString: txData["txTrieRoot"] as! String)!
                            $0.parentHash = Data(hexString: txData["parentHash"] as! String)!
                            $0.witnessAddress = Data(hexString: txData["witnessAddress"] as! String)!
                        }
                    }
                    $0.privateKey = privateKey.data
                }
                let output: TronSigningOutput = AnySigner.sign(input: input, coin: CoinType.tron)
                txHash = output.json
        case "TRC10":
            let transferAsset = TronTransferAssetContract.with {
                $0.ownerAddress = txData["ownerAddress"] as! String
                $0.toAddress = txData["toAddress"] as! String
                $0.amount = txData["amount"] as! Int64
                $0.assetName = txData["assetName"] as! String
            }
            let input = TronSigningInput.with {
                $0.transaction = TronTransaction.with {
                    $0.transferAsset = transferAsset
                    $0.timestamp = txData["timestamp"] as! Int64
                    $0.blockHeader = TronBlockHeader.with {
                        $0.timestamp = txData["blockTime"] as! Int64
                        $0.number = txData["number"] as! Int64
                        $0.version = txData["version"] as! Int32
                        $0.txTrieRoot = Data(hexString: txData["txTrieRoot"] as! String)!
                        $0.parentHash = Data(hexString: txData["parentHash"] as! String)!
                        $0.witnessAddress = Data(hexString: txData["witnessAddress"] as! String)!
                    }
                }
                $0.privateKey = privateKey.data
            }
            let output: TronSigningOutput = AnySigner.sign(input: input, coin: CoinType.tron)
            txHash = output.json
        case "TRX":
            let transfer = TronTransferContract.with {
                $0.ownerAddress = txData["ownerAddress"] as! String
                $0.toAddress = txData["toAddress"] as! String
                $0.amount = txData["amount"] as! Int64
            }
            let input = TronSigningInput.with {
                $0.transaction = TronTransaction.with {
                    $0.transfer = transfer
                    $0.timestamp = txData["timestamp"] as! Int64
                    $0.blockHeader = TronBlockHeader.with {
                        $0.timestamp = txData["blockTime"] as! Int64
                        $0.number = txData["number"] as! Int64
                        $0.version = txData["version"] as! Int32
                        $0.txTrieRoot = Data(hexString: txData["txTrieRoot"] as! String)!
                        $0.parentHash = Data(hexString: txData["parentHash"] as! String)!
                        $0.witnessAddress = Data(hexString: txData["witnessAddress"] as! String)!
                    }
                }
                $0.privateKey = privateKey.data
            }
            let output: TronSigningOutput = AnySigner.sign(input: input, coin: CoinType.tron)
            txHash = output.json
        case "CONTRACT":
            txHash = ""
        case "FREEZE":
            let contract = TronFreezeBalanceContract.with {
                $0.frozenBalance = txData["frozenBalance"] as! Int64
                $0.frozenDuration = txData["frozenDuration"] as! Int64
                $0.ownerAddress = txData["ownerAddress"] as! String
                $0.resource = txData["resource"] as! String
            }
            let input = TronSigningInput.with {
                $0.transaction = TronTransaction.with {
                    $0.freezeBalance = contract
                    $0.timestamp = txData["timestamp"] as! Int64
                    $0.blockHeader = TronBlockHeader.with {
                        $0.timestamp = txData["blockTime"] as! Int64
                        $0.number = txData["number"] as! Int64
                        $0.version = txData["version"] as! Int32
                        $0.txTrieRoot = Data(hexString: txData["txTrieRoot"] as! String)!
                        $0.parentHash = Data(hexString: txData["parentHash"] as! String)!
                        $0.witnessAddress = Data(hexString: txData["witnessAddress"] as! String)!
                    }
                }
                $0.privateKey = privateKey.data
            }
            let output: TronSigningOutput = AnySigner.sign(input: input, coin: CoinType.tron)
            txHash = output.json
        default:
            txHash = nil
        }
        return txHash
    }

    /// Input sequence: BTC opts into BIP-125 replace-by-fee (0xFFFFFFFD) so a
    /// stuck transaction can be sped up or cancelled. Other UTXO chains (BCH,
    /// DOGE, ...) do not support RBF and keep 0xFFFFFFFF (final).
    func utxoSequence(_ coinType: CoinType) -> UInt32 {
        return coinType == .bitcoin ? 0xFFFF_FFFD : UInt32.max
    }

    // MARK: - Taproot (BIP-86 key path) via BitcoinV2

    /// True when any input to spend is a P2TR output (`OP_1 <32 bytes>`).
    /// The V1 signer cannot spend those; everything else keeps using V1.
    func isTaprootSpend(_ txData: [String: Any]) -> Bool {
        guard let utxos = txData["utxo"] as? [[String: Any]] else { return false }
        return utxos.contains { (($0["script"] as? String) ?? "").lowercased().hasPrefix("5120")
            && (($0["script"] as? String) ?? "").count == 68 }
    }

    /// BitcoinV2 input for a key-path Taproot spend of [txData]'s UTXOs
    /// (all inputs must belong to [privateKey]): exact-amount payment with
    /// change back to `changeAddress`, or a sweep when `max` is set.
    func taprootSigningInput(privateKey: PrivateKey, txData: [String: Any]) -> BitcoinV2SigningInput? {
        guard let utxos = txData["utxo"] as? [[String: Any]], !utxos.isEmpty,
              let toAddress = txData["toAddress"] as? String,
              let changeAddress = txData["changeAddress"] as? String,
              let byteFee = (txData["byteFee"] as? NSNumber)?.int64Value else { return nil }
        let max = txData["max"] as? Bool ?? false
        let amount = (txData["amount"] as? NSNumber)?.int64Value
        if !max && (amount ?? 0) <= 0 { return nil }
        let internalKey = privateKey.getPublicKeySecp256k1(compressed: true).data
        var inputs: [BitcoinV2Input] = []
        for utx in utxos {
            guard let txid = utx["txid"] as? String,
                  let txidBytes = Data(hexString: txid), txidBytes.count == 32,
                  let vout = (utx["vout"] as? NSNumber)?.uint32Value,
                  let valueText = utx["value"] as? String, let value = Int64(valueText) else { return nil }
            inputs.append(BitcoinV2Input.with {
                $0.outPoint = UtxoOutPoint.with {
                    $0.hash = Data(txidBytes.reversed())
                    $0.vout = vout
                }
                // BIP-125 opt-in RBF, same as the V1 path.
                $0.sequence = BitcoinV2Input.Sequence.with { $0.sequence = 0xFFFF_FFFD }
                $0.value = value
                $0.sighashType = BitcoinSigHashType.all.rawValue
                $0.scriptBuilder = BitcoinV2Input.InputBuilder.with { $0.p2TrKeyPath = internalKey }
            })
        }
        return BitcoinV2SigningInput.with {
            $0.builder = BitcoinV2TransactionBuilder.with {
                $0.version = .v2
                $0.feePerVb = byteFee
                $0.inputSelector = .useAll
                $0.fixedDustThreshold = 546
                $0.inputs = inputs
                if max {
                    $0.maxAmountOutput = BitcoinV2Output.with { $0.toAddress = toAddress }
                } else {
                    $0.outputs = [BitcoinV2Output.with {
                        $0.toAddress = toAddress
                        $0.value = amount!
                    }]
                    $0.changeOutput = BitcoinV2Output.with { $0.toAddress = changeAddress }
                }
            }
            $0.chainInfo = BitcoinV2ChainInfo.with {
                $0.p2PkhPrefix = 0
                $0.p2ShPrefix = 5
                $0.hrp = "bc"
            }
            $0.privateKeys = [privateKey.data]
        }
    }

    func signBitcoinTaproot(privateKey: PrivateKey, txData: [String: Any]) -> String? {
        guard let v2 = taprootSigningInput(privateKey: privateKey, txData: txData) else { return nil }
        let output: BitcoinSigningOutput = AnySigner.sign(
            input: BitcoinSigningInput.with { $0.signingV2 = v2 }, coin: .bitcoin)
        let result = output.signingResultV2
        guard output.error == .ok, result.error == .ok, !result.encoded.isEmpty else {
            NSLog("[WalletCore] taproot sign failed: %@ %@", output.errorMessage, result.errorMessage)
            return nil
        }
        return result.encoded.hexString
    }

    /// Virtual size of the Taproot spend, as the V1 maxValue path reports
    /// the signed byte size.
    func planBitcoinTaproot(privateKey: PrivateKey, txData: [String: Any]) -> String? {
        guard let v2 = taprootSigningInput(privateKey: privateKey, txData: txData) else { return nil }
        let plan: BitcoinTransactionPlan = AnySigner.plan(
            input: BitcoinSigningInput.with { $0.signingV2 = v2 }, coin: .bitcoin)
        let result = plan.planningResultV2
        guard plan.error == .ok, result.error == .ok, result.vsizeEstimate > 0 else {
            NSLog("[WalletCore] taproot plan failed: %@", result.errorMessage)
            return nil
        }
        return String(result.vsizeEstimate)
    }

    func signBitcoinTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],coinType: CoinType,pk: PrivateKey?) -> String? {
        if coinType == .bitcoin && isTaprootSpend(txData) {
            guard let key = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else { return nil }
            return signBitcoinTaproot(privateKey: key, txData: txData)
        }
        //if wallet == nil { return nil}
        //let privateKey = wallet!.getKey(coin: coinType, derivationPath: path)
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else {
            return nil
        }
        let utxos: [[String: Any]] = txData["utxo"] as! [[String: Any]]
        var unspent: [BitcoinUnspentTransaction] = []
        let max: Bool = txData["max"] as! Bool
        var input: BitcoinSigningInput = BitcoinSigningInput.with {
            $0.hashType = BitcoinScript.hashTypeForCoin(coinType: coinType)//TWBitcoinSigHashTypeAll.rawValue
            //$0.amount = txData["amount"] as! Int64
            //$0.useMaxAmount=max
            $0.byteFee=txData["byteFee"] as! Int64
            $0.toAddress = txData["toAddress"] as! String
            $0.changeAddress = txData["changeAddress"] as! String // can be same sender address
            $0.coinType=coinType.rawValue
            $0.privateKey = [privateKey.data]
        }
        //var scripts = [String: Data]()
        if max==true{
            input.useMaxAmount=true;
        }else{
            input.amount=txData["amount"] as! Int64
        }
        for utx in utxos {
            let lockScript: Data = Data(hexString: utx["script"] as! String)!
            unspent.append(BitcoinUnspentTransaction.with {
                $0.outPoint.hash = Data.reverse(hexString: utx["txid"] as! String)
                //Data(Data(hexString: utx["txid"] as! String)!.reversed())
                $0.outPoint.index = utx["vout"] as! UInt32
                $0.outPoint.sequence = utxoSequence(coinType)
                $0.amount = Int64.init(utx["value"] as! String)!
                $0.script = lockScript

            })
        }
        input.utxo=unspent
        var plan: BitcoinTransactionPlan = AnySigner.plan(input: input, coin: coinType)
        input.plan = plan
        input.amount=plan.amount


        var output: BitcoinSigningOutput = AnySigner.sign(input: input, coin: coinType)
        return output.encoded.hexString

    }

    /// Signs a BitcoinV2 transaction through TransactionCompiler, matching the
    /// Android implementation. Each UTXO's `witnessValue` is the spending
    /// scriptPubkey of that output. WalletCore 4.9.3 builds witnesses for
    /// P2PKH / P2WPKH (ECDSA) only; P2SH and P2WSH scriptPubkeys and custom
    /// scripts are reported as unsupported, and so is anything that does not
    /// compile to a fully signed transaction: this returns nil instead of an
    /// unsigned or partially signed result. The chain defaults to testnet, as
    /// on Android; `isTest == false` selects mainnet.
    func signBitcoinTransaction_p2wsh(wallet: HDWallet?, path: String, txData:  [String: Any],coinType: CoinType,pk: PrivateKey?) -> String? {
        guard coinType == .bitcoin,
              let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk),
              let utxos = txData["utxo"] as? [[String: Any]], !utxos.isEmpty,
              let lockTime = (utxos[0]["lockTime"] as? NSNumber)?.uint32Value,
              let byteFee = (txData["byteFee"] as? NSNumber)?.int64Value,
              let amount = (txData["amount"] as? NSNumber)?.int64Value,
              let toAddress = txData["toAddress"] as? String else { return nil }
        let publicKey = privateKey.getPublicKeySecp256k1(compressed: true).data
        var inputs: [BitcoinV2Input] = []
        for utx in utxos {
            guard let txid = utx["txid"] as? String,
                  let txidBytes = Data(hexString: txid), txidBytes.count == 32,
                  let vout = (utx["vout"] as? NSNumber)?.uint32Value,
                  let valueText = utx["value"] as? String, let value = Int64(valueText),
                  let scriptHex = utx["witnessValue"] as? String,
                  let script = Data(hexString: scriptHex), !script.isEmpty else { return nil }
            inputs.append(BitcoinV2Input.with {
                $0.outPoint = UtxoOutPoint.with {
                    $0.hash = Data(txidBytes.reversed())
                    $0.vout = vout
                }
                $0.sequence = BitcoinV2Input.Sequence.with { $0.sequence = UInt32(Int32.max) }
                $0.value = value
                $0.sighashType = BitcoinSigHashType.all.rawValue
                $0.scriptData = script
            })
        }
        let isTest = txData["isTest"] as? Bool ?? true
        let signingInput = BitcoinV2SigningInput.with {
            $0.builder = BitcoinV2TransactionBuilder.with {
                $0.version = .v2
                $0.lockTime = lockTime
                $0.feePerVb = byteFee
                $0.inputSelector = .useAll
                $0.fixedDustThreshold = 546
                $0.inputs = inputs
                $0.maxAmountOutput = BitcoinV2Output.with {
                    $0.toAddress = toAddress
                    $0.value = amount
                }
            }
            $0.chainInfo = BitcoinV2ChainInfo.with {
                $0.p2PkhPrefix = isTest ? 111 : 0
                $0.p2ShPrefix = isTest ? 196 : 5
                $0.hrp = isTest ? "tb" : "bc"
            }
            // The compiler needs the signer's public key to match each input.
            $0.publicKeys = [publicKey]
        }
        guard let inputData = try? BitcoinSigningInput.with({ $0.signingV2 = signingInput }).serializedData(),
              let preSigning = try? BitcoinPreSigningOutput(
                serializedBytes: TransactionCompiler.preImageHashes(coinType: .bitcoin, txInputData: inputData)) else { return nil }
        // BitcoinV2 reports its sighashes in preSigningResultV2, not hashPublicKeys.
        let preV2 = preSigning.preSigningResultV2
        guard preSigning.error == .ok, preV2.error == .ok, preV2.sighashes.count == utxos.count else { return nil }
        let signatureVec = DataVector()
        let pubkeyVec = DataVector()
        for h in preV2.sighashes {
            guard h.signingMethod == .legacy || h.signingMethod == .segwit,
                  h.publicKey == publicKey, h.sighash.count == 32,
                  let signature = privateKey.signAsDER(digest: h.sighash) else { return nil }
            signatureVec.add(data: signature)
            pubkeyVec.add(data: publicKey)
        }
        guard let output = try? BitcoinSigningOutput(serializedBytes: TransactionCompiler.compileWithSignatures(
            coinType: .bitcoin, txInputData: inputData, signatures: signatureVec, publicKeys: pubkeyVec)),
              output.error == .ok, output.signingResultV2.error == .ok,
              !output.signingResultV2.encoded.isEmpty else { return nil }
        return output.signingResultV2.encoded.hexString
    }

    func signBitcoinTransaction_maxValue(wallet: HDWallet?, path: String, txData:  [String: Any],coinType: CoinType,pk: PrivateKey?) -> String? {
        if coinType == .bitcoin && isTaprootSpend(txData) {
            guard let key = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else { return nil }
            return planBitcoinTaproot(privateKey: key, txData: txData)
        }
        //if wallet == nil { return nil}
        //let privateKey = wallet!.getKey(coin: coinType, derivationPath: path)
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: pk) else {
            return nil
        }
        //let publicKey = privateKey.getPublicKeySecp256k1(compressed: true)
        //let address = coinType.deriveAddress(privateKey: privateKey)

        //let lockScript = BitcoinScript.lockScriptForAddress(address: address, coin: coinType)
        //let scriptHash : Data = lockScript.matchPayToScriptHash() ?? Data()
        let utxos: [[String: Any]] = txData["utxo"] as! [[String: Any]]
        var unspent: [BitcoinUnspentTransaction] = []
        let max: Bool = txData["max"] as! Bool

        var input: BitcoinSigningInput = BitcoinSigningInput.with {
            $0.hashType = BitcoinScript.hashTypeForCoin(coinType: coinType)//TWBitcoinSigHashTypeAll.rawValue
            $0.byteFee=txData["byteFee"] as! Int64
            $0.toAddress = txData["toAddress"] as! String
            $0.changeAddress = txData["changeAddress"] as! String // can be same sender address
            $0.coinType=coinType.rawValue
            $0.privateKey = [privateKey.data]
            //$0.scripts= [scriptHash.hexString:BitcoinScript.buildPayToWitnessPubkeyHash(hash:publicKey.bitcoinKeyHash).data]
        }
        if max==true{
            input.useMaxAmount=true;

        }else{
            input.amount=txData["amount"] as! Int64
        }


        for utx in utxos {
            let lockScript: Data = Data(hexString: utx["script"] as! String)!
            unspent.append(BitcoinUnspentTransaction.with {
                $0.outPoint.hash = Data.reverse(hexString: utx["txid"] as! String)
                //Data(Data(hexString: utx["txid"] as! String)!.reversed())
                $0.outPoint.index = utx["vout"] as! UInt32
                $0.outPoint.sequence = utxoSequence(coinType)
                $0.amount = Int64.init(utx["value"] as! String)!
                $0.script = lockScript//.data

            })
        }
        //input.scripts=scripts
        input.utxo=unspent
        var plan: BitcoinTransactionPlan = AnySigner.plan(input: input, coin: coinType)
        input.plan = plan
        input.amount=plan.amount


        var output: BitcoinSigningOutput = AnySigner.sign(input: input, coin: coinType)
        guard output.error == .ok, !output.encoded.isEmpty else { return nil }
        let total = output.encoded.count
        guard coinType == .bitcoin, total > 6, output.encoded[4] == 0,
              output.encoded[5] == 1 else { return String(total) }
        // BIP-141 weight = 3 * stripped size + total serialized size.
        func compactSize(_ count: Int) -> Int { count < 253 ? 1 : (count <= 65535 ? 3 : 5) }
        let tx = output.transaction
        var stripped = 8 + compactSize(tx.inputs.count) + compactSize(tx.outputs.count)
        for input in tx.inputs { stripped += 40 + compactSize(input.script.count) + input.script.count }
        for output in tx.outputs { stripped += 8 + compactSize(output.script.count) + output.script.count }
        return String((3 * stripped + total + 3) / 4)
        //return String.init(output.transaction.outputs[0].value)
        //return output.transaction.outputs[0].value
    }


    func signAlgorandTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],coinType:CoinType,privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: privateKey) else {
            return nil
        }

        let type : String = txData["type"] as! String
          let amount : UInt64 = UInt64.init(txData["amount"] as! String)!
        let genesisHash : Data = Data.init(base64Encoded: txData["genesisHash"] as! String)!
        let fee : UInt64 = txData["fee"] as! UInt64
        let round : UInt64 = txData["round"] as! UInt64
        let toAddress : String = txData["toAddress"] as! String


        var input : AlgorandSigningInput = AlgorandSigningInput.with{
            $0.privateKey = pk.data
            $0.genesisID=txData["genesisId"] as! String
            $0.genesisHash=genesisHash
            $0.fee=fee
            $0.firstRound=round
            $0.lastRound=round+fee
        }
        if type == "Asset"{
              let assetId : UInt64 = UInt64.init(txData["assetId"] as! String)!
            input.assetTransfer=AlgorandAssetTransfer.with{
                $0.amount=amount
                $0.assetID=assetId
                $0.toAddress=toAddress
            }
        }else if type == "Add"{
              let assetId : UInt64 = UInt64.init(txData["assetId"] as! String)!
            input.assetOptIn=AlgorandAssetOptIn.with{
                $0.assetID=assetId
            }
        }
        else{
            input.transfer=AlgorandTransfer.with{
                $0.amount=amount
                $0.toAddress=toAddress
            }
        }

        let output: AlgorandSigningOutput = AnySigner.sign(input: input, coin: coinType)
        let rValue :[String:Any]=["result":true,"signHash":output.encoded.hexString]
        return objToJson(from: rValue)
      }

    func signFilecoinTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],coinType:CoinType,privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: privateKey) else {
            return nil
        }

        // Amounts are big-endian hex (as on Android); counters decimal strings.
        guard let gasLimitStr = txData["gasLimit"] as? String, let gasLimit = Int64(gasLimitStr),
              let nonceStr = txData["nonce"] as? String, let nonce = UInt64(nonceStr),
              let gasFeeCap = txData["gasFeeCap"] as? String,
              let gasPremium = txData["gasPremium"] as? String,
              let amount = txData["amount"] as? String,
              let toAddress = txData["toAddress"] as? String else {
            return nil
        }

        let input : FilecoinSigningInput = FilecoinSigningInput.with{
            $0.privateKey = pk.data
            $0.to = toAddress
            $0.nonce = nonce
            $0.value = hexStrToData(amount)
            $0.gasLimit = gasLimit
            $0.gasFeeCap = hexStrToData(gasFeeCap)
            $0.gasPremium = hexStrToData(gasPremium)
        }

        let output: FilecoinSigningOutput = AnySigner.sign(input: input, coin: coinType)
        return output.json
      }

    func signPolkadotTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],coinType:CoinType,privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: coinType, path: path, privateKey: privateKey) else {
            return nil
        }


        // Same wire format as Android: hex hashes/amount, integer counters.
        func u64(_ v: Any?) -> UInt64? {
            if let n = v as? NSNumber { return n.uint64Value }
            if let s = v as? String { return UInt64(s) }
            return nil
        }
        guard let amountHex = txData["amount"] as? String,
              let genesisHex = txData["genesisHash"] as? String,
              let blockHex = txData["blockHash"] as? String,
              let toAddress = txData["toAddress"] as? String,
              let nonce = u64(txData["nonce"]),
              let specVersion = u64(txData["specVersion"]), specVersion <= UInt64(UInt32.max),
              let transactionVersion = u64(txData["transactionVersion"]), transactionVersion <= UInt64(UInt32.max),
              let blockNumber = u64(txData["blockNumber"]) else {
            return nil
        }
        let genesisHash = hexStrToData(genesisHex)
        let blockHash = hexStrToData(blockHex)
        let amount = hexStrToData(amountHex)
        guard genesisHash.count == 32, blockHash.count == 32, !amount.isEmpty else { return nil }

        let input : PolkadotSigningInput = PolkadotSigningInput.with{
            $0.privateKey = pk.data
            $0.genesisHash = genesisHash
            $0.blockHash = blockHash
            $0.nonce = nonce
            $0.specVersion = UInt32(specVersion)
            $0.transactionVersion = UInt32(transactionVersion)
            $0.network = coinType.ss58Prefix
            $0.multiAddress = true
            // Mortal for 64 blocks from blockNumber (matches Android): an
            // immortal extrinsic could be replayed if the account is reaped.
            $0.era = PolkadotEra.with {
                $0.blockNumber = blockNumber
                $0.period = 64
            }
            $0.balanceCall.transfer = PolkadotBalance.Transfer.with{
                $0.toAddress = toAddress
                $0.value = amount
            }
        }

        let output: PolkadotSigningOutput = AnySigner.sign(input: input, coin: coinType)
        guard output.errorMessage.isEmpty, !output.encoded.isEmpty else { return nil }
        // author_submitExtrinsic needs the 0x prefix (Android already adds it).
        return "0x" + output.encoded.hexString
      }

    // The host validates complete BCS structure before dispatch. Bind the native
    // key and chain again, sign the original bytes, and append an Ed25519 authenticator.
    private func signWalletConnectAptos(_ raw: Data, chain: Int, privateKey: PrivateKey) -> String? {
        guard raw.count >= 67, raw.count <= 65_536, (1...2).contains(chain),
              raw.last == UInt8(chain) else { return nil }
        let publicKey = privateKey.getPublicKeyEd25519()
        let publicBytes = publicKey.data
        guard publicBytes.count == 32,
              raw.prefix(32) == Hash.sha3_256(data: publicBytes + Data([0])) else { return nil }
        let message = Hash.sha3_256(data: Data("APTOS::RawTransaction".utf8)) + raw
        guard let signature = privateKey.sign(digest: message, curve: .ed25519),
              signature.count == 64,
              publicKey.verify(signature: signature, message: message) else { return nil }
        // TransactionAuthenticator::Ed25519, length-prefixed public key/signature.
        return (raw + Data([0, 32]) + publicBytes + Data([64]) + signature).hexString
    }

    private func aptosAddress(_ value: Any?) -> String? {
        guard let text = value as? String, text.hasPrefix("0x") else { return nil }
        let hex = String(text.dropFirst(2)).lowercased()
        guard (1...64).contains(hex.utf8.count),
              hex.utf8.allSatisfy({ ($0 >= 48 && $0 <= 57) || ($0 >= 97 && $0 <= 102) }) else { return nil }
        return "0x" + String(repeating: "0", count: 64 - hex.utf8.count) + hex
    }

    private func aptosUInt64(_ value: Any?) -> UInt64? {
        let text: String
        if let string = value as? String {
            text = string
        } else if let number = value as? NSNumber,
                  CFGetTypeID(number) != CFBooleanGetTypeID(),
                  !["f", "d"].contains(String(cString: number.objCType)) {
            text = number.stringValue
        } else { return nil }
        guard !text.isEmpty, text.utf8.allSatisfy({ $0 >= 48 && $0 <= 57 }),
              let result = UInt64(text), String(result) == text else { return nil }
        return result
    }

    func signAptosTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.aptos, path: path, privateKey: privateKey) else {
            return nil
        }

        if txData["type"] as? String == "WC_APT" {
            guard let encoded = txData["encodedTransaction"] as? String,
                  encoded.utf8.count <= 90_000,
                  let raw = Data(base64Encoded: encoded),
                  let chain = txData["chainId"] as? Int else { return nil }
            return signWalletConnectAptos(raw, chain: chain, privateKey: pk)
        }

        guard let gasUnitPrice = aptosUInt64(txData["gasUnitPrice"]), gasUnitPrice > 0,
              let maxGasAmount = aptosUInt64(txData["maxGasAmount"]), maxGasAmount > 0,
              let expirationTimestampSecs = aptosUInt64(txData["expirationTimestampSecs"]), expirationTimestampSecs > 0,
              let amount = aptosUInt64(txData["amount"]),
              let chain = aptosUInt64(txData["chainId"]), chain > 0, chain <= 255,
              let sequence = aptosUInt64(txData["SequenceNumber"]),
              let toAddress = aptosAddress(txData["toAddress"]),
              let senderAddress = aptosAddress(txData["fromAddress"]),
              senderAddress == aptosAddress(CoinType.aptos.deriveAddress(privateKey: pk)),
              let contractAddress = txData["contractAddress"] as? String,
              let contractModule = txData["contractModule"] as? String,
              let contractName = txData["contractName"] as? String else { return nil }
        let chainId = UInt32(chain)
        let sequenceNumber = Int64(bitPattern: sequence)

        var input = AptosSigningInput.with {
            $0.chainID = chainId
            $0.sender = senderAddress
            $0.expirationTimestampSecs = expirationTimestampSecs
            $0.gasUnitPrice = gasUnitPrice
            $0.maxGasAmount = maxGasAmount
            $0.sequenceNumber = sequenceNumber
            $0.privateKey = pk.data
        }

        if txData["type"] as? String == "APT_FA_TRANSFER" {
            guard let metadata = aptosAddress(contractAddress) else { return nil }
            input.fungibleAssetTransfer = AptosFungibleAssetTransferMessage.with {
                $0.metadataAddress = metadata
                $0.to = toAddress
                $0.amount = amount
            }
        } else if contractAddress == "" {
            let transferMsg = AptosTransferMessage.with {
                $0.to = toAddress
                $0.amount = amount
            }
            input.transfer = transferMsg
        } else {
            guard let account = aptosAddress(contractAddress),
                  contractModule.range(of: #"^[A-Za-z_][A-Za-z0-9_]*\z"#, options: .regularExpression) != nil,
                  contractName.range(of: #"^[A-Za-z_][A-Za-z0-9_]*\z"#, options: .regularExpression) != nil else { return nil }
            let structTag = AptosStructTag.with {
                $0.accountAddress = account
                $0.module = contractModule
                $0.name = contractName
            }
            input.tokenTransferCoins = AptosTokenTransferCoinsMessage.with {
                $0.to = toAddress
                $0.amount = amount
                $0.function = structTag
            }
        }

        let output: AptosSigningOutput = AnySigner.sign(input: input, coin: CoinType.aptos)
        guard output.error == .ok, !output.encoded.isEmpty else { return nil }
        return output.encoded.hexString
      }

    private func signWalletConnectSui(_ encoded: String, privateKey: PrivateKey) -> String? {
        guard let raw = Data(base64Encoded: encoded), !raw.isEmpty,
              raw.base64EncodedString() == encoded else { return nil }
        let input = SuiSigningInput.with {
            $0.privateKey = privateKey.data
            $0.signDirectMessage = SuiSignDirect.with { $0.unsignedTxMsg = encoded }
        }
        let output: SuiSigningOutput = AnySigner.sign(input: input, coin: .sui)
        guard output.error == .ok, output.unsignedTx == encoded,
              let signature = Data(base64Encoded: output.signature),
              signature.count == 97, signature.first == 0,
              signature.suffix(32) == privateKey.getPublicKeyEd25519().data else { return nil }
        return output.signature
    }

    private func suiUInt64(_ value: Any?) -> UInt64? {
        let text: String
        if let string = value as? String {
            text = string
        } else if let number = value as? NSNumber,
                  CFGetTypeID(number) != CFBooleanGetTypeID() {
            text = number.stringValue
        } else { return nil }
        guard !text.isEmpty, text.utf8.allSatisfy({ $0 >= 48 && $0 <= 57 }),
              let result = UInt64(text), String(result) == text else { return nil }
        return result
    }

    /// Current epoch (or current and next), Base58 chain identifier, uint32 nonce.
    private func suiValidDuring(_ value: Any?) -> SuiValidDuring? {
        guard let window = value as? [String: Any],
              let min = suiUInt64(window["minEpoch"]),
              let max = suiUInt64(window["maxEpoch"]),
              max >= min, max - min <= 1,
              let chain = window["chain"] as? String,
              chain.range(of: "^[1-9A-HJ-NP-Za-km-z]{32,44}$", options: .regularExpression) != nil,
              let nonce = suiUInt64(window["nonce"]), nonce <= UInt64(UInt32.max) else { return nil }
        return SuiValidDuring.with {
            $0.minEpoch = min
            $0.maxEpoch = max
            $0.chain = chain
            $0.nonce = UInt32(nonce)
        }
    }

    func signSuiTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.sui, path: path, privateKey: privateKey) else {
            return nil
        }

        if txData["type"] as? String == "WC_SUI" {
            guard let encoded = txData["transaction"] as? String else { return nil }
            return signWalletConnectSui(encoded, privateKey: pk)
        }

        guard let referenceGasPrice = suiUInt64(txData["referenceGasPrice"]), referenceGasPrice > 0,
              let gasBudget = suiUInt64(txData["gasBudget"]), gasBudget > 0,
              let toAddress = txData["toAddress"] as? String,
              AnyAddress.isValid(string: toAddress, coin: .sui),
              let amount = suiUInt64(txData["amount"]), amount > 0,
              let utxos = txData["utxo"] as? [[String: Any]] else { return nil }
        // SIP-58: optional withdrawal from the address balance, and a validity
        // window when gas is paid from that balance instead of a coin.
        var withdraw: UInt64 = 0
        if txData.keys.contains("addressBalanceAmount") {
            guard let value = suiUInt64(txData["addressBalanceAmount"]), value > 0 else { return nil }
            withdraw = value
        }
        var window: SuiValidDuring? = nil
        if txData.keys.contains("validDuring") {
            guard let value = suiValidDuring(txData["validDuring"]) else { return nil }
            window = value
        }
        guard withdraw.addingReportingOverflow(gasBudget).overflow == false else { return nil }
        if utxos.isEmpty && (window == nil || withdraw != amount) { return nil }
        if txData["type"] as? String == "SUI_TRANSFER" {
            guard let from = txData["fromAddress"] as? String,
                  AnyAddress(string: from, coin: .sui)?.description == CoinType.sui.deriveAddress(privateKey: pk) else { return nil }
        }
        var inputCoins: [SuiObjectRef] = []
        var ids = Set<String>()
        for coin in utxos {
            guard let id = coin["objectId"] as? String,
                  let address = AnyAddress(string: id, coin: .sui),
                  ids.insert(address.description).inserted,
                  let version = suiUInt64(coin["version"]),
                  let digest = coin["objectDigest"] as? String, !digest.isEmpty else { return nil }
            inputCoins.append(SuiObjectRef.with {
                $0.objectID = address.description
                $0.version = version
                $0.objectDigest = digest
            })
        }
        let input = SuiSigningInput.with {
            $0.paySui = SuiPaySui.with {
                $0.amounts = [amount]
                $0.recipients = [toAddress]
                $0.inputCoins = inputCoins
                if withdraw > 0 { $0.addressBalanceAmount = withdraw }
            }
            $0.privateKey = pk.data
            $0.gasBudget = gasBudget
            $0.referenceGasPrice = referenceGasPrice
            if let window = window { $0.validDuring = window }
        }
        let output: SuiSigningOutput = AnySigner.sign(input: input, coin: .sui)
        guard output.error == .ok, !output.unsignedTx.isEmpty, !output.signature.isEmpty else { return nil }
        if txData["type"] as? String == "SUI_TRANSFER" {
            return output.unsignedTx + "|" + output.signature
        }
        // Preserve the old unsigned-only interface for legacy dry-run callers.
        return output.unsignedTx
    }

    func signTonTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.ton, path: path, privateKey: privateKey) else {
            return nil
        }
        guard let expireAt = (txData["expireAt"] as? NSNumber)?.uint32Value,
              let sequenceNumber = (txData["sequenceNumber"] as? NSNumber)?.uint32Value,
              let toAddress = txData["toAddress"] as? String,
              let fromAddress = txData["fromAddress"] as? String,
              // Amounts arrive as big-endian hex (no 0x), as on Android.
              let amount = Self.tonHexAmount(txData["amount"]) else {
            return nil
        }
        let contractAddress = txData["contractAddress"] as? String ?? ""
        let memo = txData["memo"] as? String ?? ""
        let bounceable = (txData["bounceable"] as? Bool) ?? true
        let mode = UInt32(TheOpenNetworkSendMode.payFeesSeparately.rawValue | TheOpenNetworkSendMode.ignoreActionPhaseErrors.rawValue)

        let transfer: TheOpenNetworkTransfer
        if contractAddress.isEmpty {
            transfer = TheOpenNetworkTransfer.with {
                $0.dest = toAddress
                $0.amount = amount
                $0.mode = mode
                $0.bounceable = bounceable
                $0.comment = memo
            }
        } else {
            // contractAddress is the sender's jetton wallet. The message carries
            // a little TON for gas (attachedAmount); the jetton amount goes in
            // the jetton payload.
            guard let attached = Self.tonHexAmount(txData["attachedAmount"]),
                  let forward = Self.tonHexAmount(txData["forwardAmount"] ?? "01") else {
                return nil
            }
            let jettonTransfer = TheOpenNetworkJettonTransfer.with {
                $0.jettonAmount = amount
                $0.toOwner = toAddress
                $0.responseAddress = fromAddress
                $0.forwardAmount = forward
            }
            transfer = TheOpenNetworkTransfer.with {
                $0.dest = contractAddress
                $0.amount = attached
                $0.mode = mode
                $0.comment = memo
                $0.bounceable = true
                $0.jettonTransfer = jettonTransfer
            }
        }

        let input = TheOpenNetworkSigningInput.with {
            $0.messages = [transfer]
            $0.privateKey = pk.data
            $0.sequenceNumber = sequenceNumber
            $0.expireAt = expireAt
            $0.walletVersion = TheOpenNetworkWalletVersion.walletV4R2
        }
        let output: TheOpenNetworkSigningOutput = AnySigner.sign(input: input, coin: CoinType.ton)
        if output.encoded.isEmpty { return nil }
        // withHash: also return the external message hash, the ID explorers
        // and toncenter's transactionsByMessage look the transfer up by.
        if (txData["withHash"] as? Bool) == true {
            let json: [String: String] = ["boc": output.encoded, "hash": output.hash.hexString]
            guard let data = try? JSONSerialization.data(withJSONObject: json, options: [.sortedKeys]) else { return nil }
            return String(data: data, encoding: .utf8)
        }
        return output.encoded
      }

    /// Big-endian bytes of a hex amount ("1a2b", "0x1a2b", odd length ok).
    static func tonHexAmount(_ raw: Any?) -> Data? {
        guard var hex = raw as? String else { return nil }
        if hex.hasPrefix("0x") || hex.hasPrefix("0X") { hex = String(hex.dropFirst(2)) }
        if hex.isEmpty { return nil }
        if hex.count % 2 == 1 { hex = "0" + hex }
        var out = Data(capacity: hex.count / 2)
        var i = hex.startIndex
        while i < hex.endIndex {
            let j = hex.index(i, offsetBy: 2)
            guard let byte = UInt8(hex[i..<j], radix: 16) else { return nil }
            out.append(byte)
            i = j
        }
        return out
    }

    func signZilTransaction(wallet: HDWallet?, path: String, txData:  [String: Any],privateKey: PrivateKey?) -> String? {

        guard let pk = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.zilliqa, path: path, privateKey: privateKey) else {
            return nil
        }
        // Amounts are big-endian hex (as on Android), not base64.
        guard let toAddress = txData["toAddress"] as? String,
              let amount = txData["amount"] as? String,
              let gasPrice = txData["gasPrice"] as? String,
              let gasLimitStr = txData["gasLimit"] as? String, let gasLimit = UInt64(gasLimitStr),
              let nonce = (txData["nonce"] as? NSNumber)?.uint64Value,
              let version = (txData["version"] as? NSNumber)?.uint32Value else {
            return nil
        }
        let input = ZilliqaSigningInput.with{
            $0.gasLimit = gasLimit
            $0.gasPrice = hexStrToData(gasPrice)
            $0.nonce = nonce
            $0.privateKey = pk.data
            $0.to = toAddress
            $0.version = version
            $0.transaction = ZilliqaTransaction.with{
                $0.transfer = ZilliqaTransaction.Transfer.with{
                    $0.amount = hexStrToData(amount)
                }
            }
        }
        let output: ZilliqaSigningOutput = AnySigner.sign(input: input, coin: CoinType.zilliqa)
        return output.json
      }

    // MARK: - 新增链签名（对齐 Android TransactionSignerHandler；由 Windows 侧翻译，
    //         须在 Mac + 真机验证签名结果与 Android/广播地址一致）

    /// 将可能带 0x 前缀、奇数长度的十六进制字符串转 Data，对齐 Android
    /// `Numeric.hexStringToByteArray` 的宽松语义（handHexData 不剥离 0x，故另设）。
    private func hexStrToData(_ hex: String) -> Data {
        var h = (hex.hasPrefix("0x") || hex.hasPrefix("0X")) ? String(hex.dropFirst(2)) : hex
        if h.isEmpty { return Data() }
        if h.count % 2 != 0 { h = "0" + h }
        return Data(hexString: h) ?? Data()
    }

    // Validate the shared wire contract before native casts or key access.
    private func validStellarSigningInput(_ txData: [String: Any]) -> Bool {
        func positive(_ value: Any?, max: Int64) -> Bool {
            guard let text = value as? String, !text.isEmpty,
                  text.utf8.allSatisfy({ $0 >= 48 && $0 <= 57 }),
                  let number = Int64(text), number > 0, number <= max,
                  String(number) == text else { return false }
            return true
        }
        guard let recipient = txData["toAddress"] as? String, !recipient.isEmpty,
              positive(txData["amount"], max: Int64.max),
              positive(txData["sequence"], max: Int64.max),
              positive(txData["fee"], max: Int64(Int32.max)) else { return false }
        if let value = txData["memo"] {
            guard let memo = value as? String, memo.utf8.count <= 28 else { return false }
        }
        if let value = txData["passphrase"] {
            guard let network = value as? String, !network.isEmpty else { return false }
        }
        return true
    }

    func signStellarTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard validStellarSigningInput(txData) else { return nil }
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.stellar, path: path, privateKey: pk) else {
            return nil
        }
        let toAddress: String = txData["toAddress"] as! String
        let amount: Int64 = Int64(txData["amount"] as! String)!
        let fee: Int32 = Int32(txData["fee"] as! String)!
        let sequence: Int64 = Int64(txData["sequence"] as! String)!
        let memo: String? = txData["memo"] as? String
        let passphrase: String = (txData["passphrase"] as? String) ?? "Public Global Stellar Network ; September 2015"

        var input = StellarSigningInput.with {
            $0.passphrase = passphrase
            $0.fee = fee
            $0.sequence = sequence
            $0.privateKey = privateKey.data
            $0.account = CoinType.stellar.deriveAddress(privateKey: privateKey)
            $0.opPayment = StellarOperationPayment.with {
                $0.destination = toAddress
                $0.amount = amount
            }
        }
        if let memo = memo, !memo.isEmpty {
            input.memoText = StellarMemoText.with { $0.text = memo }
        }
        let output: StellarSigningOutput = AnySigner.sign(input: input, coin: CoinType.stellar)
        guard output.error == .ok, !output.signature.isEmpty else { return nil }
        if (txData["returnMetadata"] as? Bool) == true {
            guard let inputData = try? input.serializedData() else { return nil }
            let preimageData = TransactionCompiler.preImageHashes(coinType: .stellar, txInputData: inputData)
            guard let preimage = try? TxCompilerPreSigningOutput(serializedBytes: preimageData),
                  preimage.error == .ok, preimage.dataHash.count == 32 else { return nil }
            let metadata = ["encoded": output.signature, "txHash": preimage.dataHash.hexString]
            guard let json = try? JSONSerialization.data(withJSONObject: metadata) else { return nil }
            return String(data: json, encoding: .utf8)
        }
        return output.signature
    }

    func signVeChainTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.veChain, path: path, privateKey: pk) else {
            return nil
        }
        // Integers arrive as decimal strings; numbers and 0x-hex are accepted too.
        func u64(_ v: Any?) -> UInt64? {
            if let n = v as? NSNumber { return n.uint64Value }
            guard let s = v as? String else { return nil }
            if s.hasPrefix("0x") || s.hasPrefix("0X") { return UInt64(s.dropFirst(2), radix: 16) }
            return UInt64(s)
        }
        guard let toAddress = txData["toAddress"] as? String,
              let amountHex = txData["amount"] as? String,
              let chainTag = u64(txData["chainTag"]), chainTag <= 0xFF,
              let blockRef = u64(txData["blockRef"]),
              let expiration = u64(txData["expiration"]), expiration <= UInt64(UInt32.max),
              let gas = u64(txData["gas"]),
              let nonce = u64(txData["nonce"]) else {
            return nil
        }
        let amount: Data = hexStrToData(amountHex)
        let gasPriceCoef = u64(txData["gasPriceCoef"]) ?? 0
        let data: String = (txData["data"] as? String) ?? ""

        let clause = VeChainClause.with {
            $0.to = toAddress
            $0.value = amount
            $0.data = hexStrToData(data)
        }
        let input = VeChainSigningInput.with {
            $0.chainTag = UInt32(chainTag)
            $0.blockRef = blockRef
            $0.expiration = UInt32(expiration)
            $0.clauses = [clause]
            $0.gas = gas
            $0.gasPriceCoef = UInt32(min(gasPriceCoef, 255))
            $0.nonce = nonce
            $0.privateKey = privateKey.data
        }
        let output: VeChainSigningOutput = AnySigner.sign(input: input, coin: CoinType.veChain)
        return "0x" + output.encoded.hexString
    }

    private func validNearSigningInput(_ txData: [String: Any]) -> Bool {
        func account(_ value: Any?) -> Bool {
            guard let text = value as? String, (2...64).contains(text.utf8.count) else { return false }
            return text.range(of: "^[a-z0-9]+([._-][a-z0-9]+)*$", options: .regularExpression) != nil
                && text.utf8.allSatisfy { (97...122).contains($0) || (48...57).contains($0) || [45, 46, 95].contains($0) }
        }
        func hex(_ value: Any?, bytes: Int) -> Bool {
            guard let text = value as? String, text.utf8.count == bytes * 2 else { return false }
            return text.utf8.allSatisfy { (48...57).contains($0) || (65...70).contains($0) || (97...102).contains($0) }
        }
        guard account(txData["signerId"]), account(txData["receiverId"]),
              hex(txData["blockHash"], bytes: 32), hex(txData["amount"], bytes: 16),
              let text = txData["nonce"] as? String,
              text.utf8.allSatisfy({ (48...57).contains($0) }),
              let nonce = Int64(text), nonce > 0, String(nonce) == text else { return false }
        return true
    }

    func signNearTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard validNearSigningInput(txData) else { return nil }
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.near, path: path, privateKey: pk) else {
            return nil
        }
        let signerId: String = txData["signerId"] as! String
        let receiverId: String = txData["receiverId"] as! String
        let nonce: UInt64 = UInt64(txData["nonce"] as! String)!
        let blockHash: String = txData["blockHash"] as! String
        let amount: String = txData["amount"] as! String

        let transfer = NEARTransfer.with {
            $0.deposit = hexStrToData(amount)
        }
        let action = NEARAction.with {
            $0.transfer = transfer
        }
        let input = NEARSigningInput.with {
            $0.signerID = signerId
            $0.receiverID = receiverId
            $0.nonce = nonce
            $0.blockHash = hexStrToData(blockHash)
            $0.actions = [action]
            $0.privateKey = privateKey.data
        }
        let output: NEARSigningOutput = AnySigner.sign(input: input, coin: CoinType.near)
        guard output.error == .ok, !output.signedTransaction.isEmpty else { return nil }
        return output.signedTransaction.base64EncodedString()
    }

    func signThetaTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.theta, path: path, privateKey: pk) else {
            return nil
        }
        let toAddress: String = txData["toAddress"] as! String
        let thetaAmount: Data = hexStrToData((txData["thetaAmount"] as? String) ?? "0x0")
        let tfuelAmount: Data = hexStrToData(txData["tfuelAmount"] as! String)
        let sequence: UInt64 = UInt64(txData["sequence"] as! String)!
        let fee: Data = hexStrToData(txData["fee"] as! String)

        let input = ThetaSigningInput.with {
            $0.toAddress = toAddress
            $0.thetaAmount = thetaAmount
            $0.tfuelAmount = tfuelAmount
            $0.sequence = sequence
            $0.fee = fee
            $0.privateKey = privateKey.data
        }
        let output: ThetaSigningOutput = AnySigner.sign(input: input, coin: CoinType.theta)
        return "0x" + output.encoded.hexString
    }

    // Shared wire contract with Android. Validate before any cast or key access.
    private func validCardanoSigningInput(_ txData: [String: Any]) -> Bool {
        func positive(_ value: Any?) -> Bool {
            guard let text = value as? String,
                  !text.isEmpty, text.utf8.allSatisfy({ $0 >= 48 && $0 <= 57 }),
                  let number = Int64(text), number > 0,
                  String(number) == text else { return false }
            return true
        }
        guard let recipient = txData["toAddress"] as? String, !recipient.isEmpty,
              positive(txData["amount"]), positive(txData["ttl"]),
              let utxos = txData["utxos"] as? [[String: Any]], !utxos.isEmpty else { return false }
        var seen = Set<String>()
        for utxo in utxos {
            guard let hash = utxo["txHash"] as? String, hash.utf8.count == 64,
                  hash.utf8.allSatisfy({ ($0 >= 48 && $0 <= 57) || ($0 >= 65 && $0 <= 70) || ($0 >= 97 && $0 <= 102) }),
                  let index = utxo["outputIndex"] as? NSNumber,
                  CFGetTypeID(index) != CFBooleanGetTypeID(),
                  !["f", "d"].contains(String(cString: index.objCType)),
                  let parsedIndex = UInt32(index.stringValue),
                  positive(utxo["amount"]),
                  let address = utxo["address"] as? String, !address.isEmpty,
                  seen.insert("\(hash.lowercased()):\(parsedIndex)").inserted else { return false }
        }
        return true
    }

    // Read-only planning: no wallet or private key is required or accessed.
    func planCardanoTransaction(txData: [String: Any]) -> [String: String]? {
        guard validCardanoSigningInput(txData),
              let change = txData["changeAddress"] as? String, !change.isEmpty,
              AnyAddress.isValid(string: change, coin: .cardano),
              AnyAddress.isValid(string: txData["toAddress"] as! String, coin: .cardano),
              let utxos = txData["utxos"] as? [[String: Any]],
              utxos.allSatisfy({ $0["address"] as? String == change }) else { return nil }
        let input = CardanoSigningInput.with {
            $0.ttl = UInt64(txData["ttl"] as! String)!
            $0.utxos = utxos.map { utxo in CardanoTxInput.with {
                $0.outPoint = CardanoOutPoint.with {
                    $0.txHash = hexStrToData(utxo["txHash"] as! String)
                    $0.outputIndex = UInt64(utxo["outputIndex"] as! Int)
                }
                $0.address = change
                $0.amount = UInt64(utxo["amount"] as! String)!
            }}
            $0.transferMessage = CardanoTransfer.with {
                $0.toAddress = txData["toAddress"] as! String
                $0.changeAddress = change
                $0.amount = UInt64(txData["amount"] as! String)!
                $0.useMaxAmount = txData["useMaxAmount"] as? Bool ?? false
            }
        }
        let plan: CardanoTransactionPlan = AnySigner.plan(input: input, coin: .cardano)
        guard plan.error == .ok, plan.amount > 0, plan.fee > 0 else { return nil }
        return ["amount": String(plan.amount), "fee": String(plan.fee),
                "change": String(plan.change), "available": String(plan.availableAmount)]
    }

    func signCardanoTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard validCardanoSigningInput(txData) else { return nil }
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.cardano, path: path, privateKey: pk) else {
            return nil
        }
        let toAddress: String = txData["toAddress"] as! String
        let amount: UInt64 = UInt64(txData["amount"] as! String)!
        let ttl: UInt64 = UInt64(txData["ttl"] as! String)!
        let utxos: [[String: Any]] = txData["utxos"] as! [[String: Any]]

        var utxoList: [CardanoTxInput] = []
        for utxo in utxos {
            let txHash: String = utxo["txHash"] as! String
            let outputIndex: UInt64 = UInt64(utxo["outputIndex"] as! Int)
            let utxoAmount: UInt64 = UInt64(utxo["amount"] as! String)!
            let utxoAddress: String = utxo["address"] as! String
            utxoList.append(CardanoTxInput.with {
                $0.outPoint = CardanoOutPoint.with {
                    $0.txHash = hexStrToData(txHash)
                    $0.outputIndex = outputIndex
                }
                $0.address = utxoAddress
                $0.amount = utxoAmount
            })
        }

        var input = CardanoSigningInput.with {
            $0.ttl = ttl
            $0.privateKey = [privateKey.data]
            $0.utxos = utxoList
            $0.transferMessage = CardanoTransfer.with {
                $0.toAddress = toAddress
                $0.changeAddress = CoinType.cardano.deriveAddress(privateKey: privateKey)
                $0.amount = amount
                $0.useMaxAmount = txData["useMaxAmount"] as? Bool ?? false
            }
        }
        let plan: CardanoTransactionPlan = AnySigner.plan(input: input, coin: .cardano)
        guard plan.error == .ok, plan.amount > 0, plan.fee > 0 else { return nil }
        input.plan = plan
        let output: CardanoSigningOutput = AnySigner.sign(input: input, coin: CoinType.cardano)
        if output.error != .ok || !output.errorMessage.isEmpty || output.encoded.isEmpty {
            return nil
        }
        if txData["returnMetadata"] as? Bool == true {
            guard output.txID.count == 32 else { return nil }
            let result: [String: String] = [
                "encoded": "0x" + output.encoded.hexString,
                "txHash": output.txID.hexString,
                "amount": String(plan.amount), "fee": String(plan.fee),
                "change": String(plan.change), "available": String(plan.availableAmount),
            ]
            guard let data = try? JSONSerialization.data(withJSONObject: result),
                  let json = String(data: data, encoding: .utf8) else { return nil }
            return json
        }
        return "0x" + output.encoded.hexString
    }

    private func validMultiversXSigningInput(_ txData: [String: Any]) -> Bool {
        func decimal(_ value: Any?, zeroAllowed: Bool = false) -> String? {
            guard let text = value as? String, !text.isEmpty,
                  text.utf8.allSatisfy({ $0 >= 48 && $0 <= 57 }),
                  text == "0" || !text.hasPrefix("0"),
                  zeroAllowed || text != "0" else { return nil }
            return text
        }
        guard let recipient = txData["toAddress"] as? String, !recipient.isEmpty,
              decimal(txData["amount"], zeroAllowed: true) != nil,
              let nonce = decimal(txData["nonce"], zeroAllowed: true), Int64(nonce) != nil,
              let price = decimal(txData["gasPrice"]), Int64(price) != nil,
              let limit = decimal(txData["gasLimit"]), Int64(limit) != nil,
              let version = decimal(txData["version"]), Int32(version) != nil,
              let chain = txData["chainId"] as? String, !chain.isEmpty
        else { return false }
        if let value = txData["data"], !(value is String) { return false }
        return true
    }

    func signMultiversXTransaction(wallet: HDWallet?, path: String, txData: [String: Any], pk: PrivateKey?) -> String? {
        guard validMultiversXSigningInput(txData),
              AnyAddress.isValid(string: txData["toAddress"] as! String, coin: .multiversX) else { return nil }
        guard let privateKey = resolveSigningPrivateKey(wallet: wallet, coin: CoinType.multiversX, path: path, privateKey: pk) else {
            return nil
        }
        let toAddress: String = txData["toAddress"] as! String
        let amount: String = txData["amount"] as! String
        let nonce: UInt64 = UInt64(txData["nonce"] as! String)!
        let gasPrice: UInt64 = UInt64(txData["gasPrice"] as! String)!
        let gasLimit: UInt64 = UInt64(txData["gasLimit"] as! String)!
        let data: String = (txData["data"] as? String) ?? ""
        let chainId: String = (txData["chainId"] as? String) ?? "1"
        let version: UInt32 = UInt32((txData["version"] as? String) ?? "1")!
        let sender: String = CoinType.multiversX.deriveAddress(privateKey: privateKey)

        let input = MultiversXSigningInput.with {
            $0.privateKey = privateKey.data
            $0.gasPrice = gasPrice
            $0.gasLimit = gasLimit
            $0.chainID = chainId
            $0.genericAction = MultiversXGenericAction.with {
                $0.accounts = MultiversXAccounts.with {
                    $0.senderNonce = nonce
                    $0.sender = sender
                    $0.receiver = toAddress
                }
                $0.value = amount
                $0.data = data
                $0.version = version
            }
        }
        let output: MultiversXSigningOutput = AnySigner.sign(input: input, coin: CoinType.multiversX)
        guard output.error == .ok, output.errorMessage.isEmpty, !output.encoded.isEmpty, !output.signature.isEmpty else { return nil }
        return output.encoded
    }
}
