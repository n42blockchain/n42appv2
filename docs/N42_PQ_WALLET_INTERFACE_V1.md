# N42 抗量子账户：钱包对接接口 v1

日期：2026-12-28。协议名 `n42-pq-v1`，交易类型 `0x05`，算法 Falcon-512（填充格式）。
五端节点（gov5、n42-rs、n42-26、n42-ra、n42-c）统一按这份接口实现。

## 一、先说结论

- 接口沿用钱包 `n42appv2` 现有代码（`lib/features/wallet/falcon/`）的格式：签名、编码、能力查询和发送**都不用改**。
- 目前**还没有任何公开节点启用**。钱包会查到未启用并拒绝发送，这是正确表现，请保留。
- gas 估算和待确认记录的处理见第六节，钱包已实现。

## 二、开关：先查能力，再允许发送

请求：`n42_getPQCapabilities`，参数 `[]`。返回：

```json
{
  "protocol": "n42-pq-v1",
  "transactionType": "0x05",
  "algorithm": "Falcon-512",
  "signatureEncoding": "padded-666",
  "publicKeyMode": 0,
  "chainId": "0x5e",
  "enabled": false
}
```

- 每个字段都要核对，并且 `chainId` 要和 `eth_chainId` 一致，`enabled` 为 `true` 才能发送。
- `enabled: true` 的意思是：下一个区块就接受这种交易。
- 返回 `-32601`（方法不存在）表示节点不支持，按未启用处理。
- 以后若增加字段，会保留以上字段不变；钱包请忽略不认识的字段。

## 三、账户

| 项目 | 规则 |
|---|---|
| 公钥 | 897 字节，首字节 `0x09` |
| 私钥 | 1,281 字节，只留在钱包，节点从不接收 |
| 签名 | 固定 666 字节，首字节 `0x39`；其他长度一律拒绝 |
| 地址 | `keccak256(公钥)` 的最后 20 字节，显示格式与普通地址相同 |

**必须提醒用户：**

1. 这个地址看上去和以太坊地址一样，但**只能在启用了本协议的 N42 链上花费**。别人若在以太坊等其他链上转币到这个地址，取不出来。
2. 它与原有助记词无关，要单独备份。
3. 它不能给 `personal_sign`、EIP-712、`permit` 这类消息签名：合约用 `ecrecover` 验不了 Falcon 签名。DApp 若要求这类签名，请明确提示不支持。

## 四、交易格式

```
签名原文 = 0x05 || RLP([chainId, nonce, tipCap, feeCap, gas, to, value, data,
                       accessList, sigAlgo, pubKeyMode, publicKey])
签名摘要 = keccak256(签名原文)
签名     = Falcon-512 填充格式，对 32 字节摘要签名
发送内容 = 0x05 || RLP([同上 12 项, signature])
交易哈希 = keccak256(发送内容)
```

| 字段 | 要求 |
|---|---|
| chainId | 大于 0 的 64 位整数 |
| nonce、gas | 64 位整数 |
| tipCap、feeCap | 128 位整数，tipCap 不大于 feeCap |
| to | 必填，20 字节；不支持创建合约 |
| value | 256 位整数 |
| data | 可为空；调用合约时填写 |
| accessList | 可为空列表 |
| sigAlgo、pubKeyMode | 目前都只能是 0 |

- 手续费规则与 EIP-1559（类型 `0x02`）相同。签名和公钥不另外收费。
- **gas 不能固定写 21,000，一律用 `eth_estimateGas` 估算**（`from` 填抗量子地址，并带上 `to`、`value`）。N42 链采用以太坊 Amsterdam 规则：

  | 普通转账 | gas |
  |---|---|
  | 收款地址已存在 | 21,000 |
  | 收款地址是全新的 | 约 204,600，含建账户的费用 |

  gas 给少了，交易照样进区块，但状态是失败：**手续费被扣，钱没有转出**。普通交易（类型 `0x02`）也是同样的规则。
- 每个区块能装的抗量子交易有上限（gas 上限除以 80,000，3,000 万时是 375 笔）。超出的会留在交易池等下一个区块，钱包按"待确认"处理即可。
- 协议已支持合约调用（如 ERC-20 转账），gas 同样估算。钱包可以先只开放普通转账。
- 整数按 RLP 最短形式编码，不能有前导零。

**对照数据**（公开测试账户，切勿转入资金）：完整的公钥、签名和发送内容见 N42-rs 仓库 `feat/falcon512-transactions` 分支的 `crates/n42/tx-types/tests/testdata/falcon512_wallet_v1.json`。

| 项目 | 值 |
|---|---|
| 输入 | chainId 94、nonce 0、tipCap 1、feeCap 2、gas 21000（仅为对照数据）、value 1、to `0x2222222222222222222222222222222222222222` |
| 签名摘要 | `0x556cca618a6a8a705a33c40d1f74e59fe4c29651e3c650f2a14fced3912b3dce` |
| 发送方地址 | `0x8e1fda04fe3442cd9ca8b21b6b76d013cc54e863` |

## 五、完整发送流程

| 步骤 | 调用 | 说明 |
|---|---|---|
| 1 | `n42_getPQCapabilities`、`eth_chainId` | 核对第二节的条件 |
| 2 | `eth_getTransactionCount(地址, "pending")` | 取 nonce |
| 3 | `eth_maxPriorityFeePerGas`、`eth_feeHistory` | 给出建议手续费 |
| 4 | `eth_estimateGas({from, to, value, data})` | 得到 gas；发送前重新估算，不要用旧值 |
| 5 | `eth_getBalance(地址, "pending")` | 余额要够 value + gas × feeCap |
| 6 | 用户确认，设备验证，本机签名并自检 | |
| 7 | 先保存待确认记录，再调用 `eth_sendRawTransaction` | 返回的哈希要与本机算的一致 |
| 8 | `eth_getTransactionReceipt(哈希)` | `status` 为 `0x1` 成功，`0x0` 失败 |
| 9 | `eth_blockNumber`、`eth_getBlockByNumber(高度, false)` | 核对区块哈希，等够 12 个确认；8 秒出块约 1.5 分钟 |

`eth_getTransactionByHash` 返回普通类型 `0x02` 的字段，外加四项，且 `type` 为 `"0x5"`：

```json
{ "type": "0x5", "algType": "0x0", "pubkeyMode": "0x0", "pubkey": "0x09…", "signature": "0x39…" }
```

- `v`、`r`、`s` 没有意义：可能是 `null`，也可能不出现，请不要依赖。
- 收据的 `type` 也是 `"0x5"`，其余字段与普通交易相同。

## 六、gas 与待确认记录

以下四条已于 2026-12-28 在 `lib/features/wallet/falcon/` 中实现：gas 改为估算（留空时自动填，发送前重新核对，低于估算值不发送），以及：

1. **待确认记录里同时保存完整的发送内容（raw）。** 否则节点明确拒绝，或交易根本没送到时，记录会一直停在"待确认"，这个账户就再也发不出交易。
2. **按下表处理待确认记录**，不要靠错误文字判断，因为五端的文字不同：

   | 查到的情况 | 做法 |
   |---|---|
   | 有收据 | 按第五节第 8、9 步确认 |
   | 没有收据，但 `eth_getTransactionByHash` 查得到 | 继续等 |
   | 都查不到，且账户 `latest` 的 nonce 等于记录的 nonce | **征得用户同意后重发同一份 raw**：哈希不变，不会重复付款。若一直被拒，先提示用户检查余额、手续费和网络 |
   | 都查不到，且账户 `latest` 的 nonce 大于记录的 nonce | 换一个独立的节点核对：两边在同一个至少 12 个确认深的区块上 nonce 都已被用掉，且都查不到原交易，才清除记录。这不等于已付款，**再次付款前必须先与收款方核对** |

   绝不要因为超时就用新的 nonce 重新签一笔。
3. **nonce、手续费和 gas 自动填好**（第五节第 2 至 4 步），让用户只填收款地址和金额。

## 七、上线顺序

| 阶段 | 内容 | 钱包要做什么 |
|---|---|---|
| 1，进行中 | 五端实现，用同一套测试数据检验 | 第六节已完成 |
| 2 | 五端 7 节点混合测试链，按第五节的调用顺序逐端验收 | 无 |
| 3 | 提供一个测试节点和测试币 | 真机联调。钱包只接受 HTTPS 或本机地址，联调可用端口转发 |
| 4 | 正式链启用 | 需要统一升级并另行决定日期。含第六节改动的钱包版本要先发布；之后 `enabled` 变为 `true` 就能用 |

## 八、边界

- Falcon 的国家标准（FIPS 206）仍是草案。界面可以写"抗量子签名（Falcon-512）"，不要写"符合 FIPS 206"。
- 本协议保护的是使用抗量子账户的用户；普通账户和节点之间的投票签名不在其中。
- 如需改变格式，会用新的协议名（如 `n42-pq-v2`），不会悄悄改变 v1。
