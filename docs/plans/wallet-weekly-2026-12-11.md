# N42 钱包｜12 月 11 日周报十阶段实施与验收

12 月 13 日从钱包 master 的 a3a18ea3b 开始，使用 Flutter 3.47.8。研究窗口为 12 月 4 日至 11 日 08:38 EST。基线取自仓库与本轮实测。已和[上周计划](wallet-weekly-2026-12-04.md)核对，未做全部历史去重。

## 取舍依据

- [TokenPocket 服务调整](https://www.tokenpocket.pro/en/blog/suspension-of-on-chain-data-services-for-three-networks)在上周已经出现。本周的价值是检验服务分离。N42 不按其他钱包的名单下架网络。优先消除假零余额、错误到账和重复执行。
- [MetaMask 与 MoonPay](https://metamask.com/en-GB/news/metamask-money-users-can-now-get-paid-in-stablecoins-through-local-bank-transfers)展示银行收款到 mUSD 的流程。[Noah 五周数据](https://noah.com/blog/noah-bitgetwallet-casestudy)中，约 10% 已开户者入金，已入金者平均入金四次。分母不同，不能用作 N42 的转化预测。N42 的 PaymentCapability 已支持环境、地区、KYC 和网络判断。本轮复用本地沙盒，生产入金继续禁用。
- [行业声明](https://trustwallet.com/blog/company/joint-post-quantum-readiness-statement)提出密码盘点与迁移。[NIST 标准](https://csrc.nist.gov/projects/post-quantum-cryptography)不构成对现有 Falcon 实现的产品认证。N42 已有独立 Falcon-512 账户和备份，本轮增加原生签名样本。
- Phantom 条款、Rabby 仅版本号和其他品牌入口调整不足以支持新建 Agent、浏览器扩展或品牌迁移。借鉴 imToken 的离线确认思路，回归 Keystone、Ledger 和二维码协议。复测已有 MPC 路径，不将服务可用性和用户控制权混为一谈。

## 十阶段

| 阶段 | 责任与本轮交付 | 验收边界及下一步 |
|---|---|---|
| 1 P0 基线 | QA 扩展 scripts/verify_wallet_reliability.sh，保留版本、提交、源码摘要及日志 | 本地回归与模拟器、链节点、运营分别记录。只用临时账本及合成账号 |
| 2 P0 余额 | 钱包读取层为 ERC-20、SPL 每个读取器递增请求 ID，检查版本与响应 ID。复测旧请求、缺字段、空列表和切号 | [JSON-RPC 2.0](https://www.jsonrpc.org/specification) 不匹配时进入错误或旧缓存路径。真实节点兼容性及首页缺价提示另验 |
| 3 P0 服务退出 | 网络和历史模块复测按链切换、广播前链 ID、Stellar/Cardano 待确认记录及账户隔离 | 分开关闭 RPC、索引、报价、推送。记录最后有效时间、服务商与替代节点；备用节点链 ID 错误必须停止发送。上链前不得以旧余额作为可花费证明 |
| 4 P0 广播与补偿 | 复测 EVM 预存哈希、数据库重开、原哈希查回执。新增双端支付探针，检查断网、丢回执、重复提交和乱序读 | 未确认时先查原请求，禁止凭超时或 404 重新签名。下一步用获准测试网对照节点与历史索引，验证进程中断和推送丢失 |
| 5 P0 到账 | ERC-20 Transfer 日志排除 removed、跨交易、跨区块、非规范地址填充和重复索引，保留规范区块与确认数检查 | [EIP-1474](https://eips.ethereum.org/EIPS/eip-1474) 数据形状和负例回归。可选日志标识存在时核对，多条匹配日志必须有不同索引。需补真实重组演练 |
| 6 P1 ERC-4337 | Bundler 核对 RPC ID、操作哈希、交易哈希和 EntryPoint。缺少明确结果或内外执行结果矛盾时不认成功。复测代付选择切链、加载失败和重试 | [ERC-4337](https://eips.ethereum.org/EIPS/eip-4337) 与 [ERC-7769](https://eips.ethereum.org/EIPS/eip-7769)。缺少 EntryPoint 的旧实现会查不到可信回执，需要服务商兼容测试和真实代付拒绝演练 |
| 7 P1 委托与恢复 | 7702 限定非零链、可执行 nonce、无损链 ID 和精确编码长度。验签拒绝高 s 与空恢复结果。复测 Permit、会话密钥、备份、MPC 和硬件接口 | [7702](https://eips.ethereum.org/EIPS/eip-7702) 协议允许链零，钱包主动收紧。委托持续到替换或撤销。签名校验不能证明当前链上 nonce 未使用。按[2612](https://eips.ethereum.org/EIPS/eip-2612)另验 spender、额度、截止、nonce 和跨域重放。真机恢复前后对比授权集合 |
| 8 P1 密码迁移 | 主机真实 Falcon 库新增 100 组不同 nonce 的签名，每组验证原文并拒绝变更链、变更 nonce。复测错误密码与账户隔离 | [Falcon 基线](../qa/FALCON512_WALLET.md)。节点对照、硬件支持、旧地址授权清退、手机时延及灾备未验。保留经典地址访问，逐项核对余额、授权及在途交易后再决定迁移 |
| 9 P2 跨境收款 | 产品用 scripts/wallet_income_pilot.py 离线统计对照及试验两组。加入退款和待定分母，测试重复行拒绝 | 支付伙伴确认资格、费用、退款责任及数据共享后，再经同意纳入 10–15 名收款者。观察两个周期，未提供真实样本，不推断需求 |
| 10 P0 验收 | QA 对照下方本地结果与发布门槛 | 沙盒、真实链、服务商分别验收。任何重复执行或假成功都停止扩大。此次仅任务分支，不发布或迁移资金 |

## 模拟器复现

只使用专用空白模拟器。每个平台单独启动一次全新服务，端口 18976。运行前确认没有其他进程占用。Android 仅向指定模拟器映射该端口。测试会消耗本地模拟余额，不读取钱包密钥。

```sh
python3 backend/payment-sandbox/run_local.py --port 18976
# 在另一终端运行，DEVICE 是 iOS 模拟器 UDID 或 Android 模拟器序列号
# 仅 Android 执行 adb -s "$DEVICE" reverse tcp:18976 tcp:18976
flutter run --debug --no-pub -d "$DEVICE" -t integration_test/payment_recovery_probe.dart
# Android 完成后执行 adb -s "$DEVICE" reverse --remove tcp:18976
# Ctrl+C 结束服务，下一平台重新创建账本
```

每端 100 个独立意图，四类各 25 笔。提交前离线时，探针确认请求根本没有发出才用原键发送。提交后丢回执时只查原键。并发两次提交要求返回同一 ID。请求先查后写时，传输层将旧的 404 延迟到写入完成之后，再按原键读取最终记录。每笔比对回执、操作详情、币种、金额、收款人及发送方余额。最后切换到接收账号核对总入账。首轮把未登记请求误判为 unresolved，双端均在第 3 笔停止。按实际协议区分 not_found 后使用新账本完整复测。

| 设备 | 完成 | 唯一 ID | 发送方扣减 / 接收方增加（测试最小单位） |
|---|---:|---:|---:|
| iPhone Duo 27.2 | 100/100 | 100 | 5050 / 5050 |
| Android API 36 arm64 | 100/100 | 100 | 5050 / 5050 |

HTTP 与 SQLite 使用仓库真实本地服务，故障在测试传输层注入。结果文件为应用文档目录下的 payment-qa.json，须核对新 run、passed、unique、units。两端均无重复记账或探针误报成功。此处未测链上交易、生产 UI、物理断网、真实推送或第三方资金。两端服务和模拟器均已停止。

## 收款试验

只收无身份信息的观察汇总。开户、银行收款、兑换、链上入账、可用及失败退款按订单逐步核对。只有入账可用才记 settled，退款完成记 refunded，其余保留 pending。人工记录开户及实际消费人数，脚本只统计转账，不估算开户转化。按人、方案、周期取首笔预先约定的观察订单，每个组合一行，更新状态时替换原行。只比较同一收款人、相近金额和同币种的配对观察。

输入为无标题 CSV。列依次为随机代号 p01–p99、control 或 pilot、周期 1 或 2、结果、全成本美元分、到账秒数、异常至退款秒数、是否主动复用（仅第二周期成功时可为 1）。费用合并汇出费、收款费、汇差和链费，统一参照转账时基准报价，不计重复费用。待定行不计成本和时长。P95 取最近秩，小样本须同时看样本量和异常个案。禁止输入账号、姓名、地址、订单号、银行资料或 KYC 材料。

```sh
printf '%s\n' 'p01,control,1,settled,90,600,,0' 'p01,pilot,1,settled,75,300,,0' 'p01,pilot,2,refunded,15,,420,0' | python3 scripts/wallet_income_pilot.py
```

比较主动复用人数、待定及退款比例、配对成本与到账时间。只在成本或体验改善、出现自主复用且没有未解决资金差异时再考虑扩大。没有真实试验结果前不启用生产银行入口。

## 复测记录

- 以 362a9410a 的 Dart 实现运行 `bash scripts/verify_wallet_reliability.sh`，3,046 项通过。静态分析无错误或警告，保留 95 条 info。之后仅补离线统计工具、文档及钩子自动构建号。
- `bash scripts/test_falcon_native.sh` 通过 Rust 1 项及 Flutter 25 项。使用主机编译的库，安全存储和网络仍有测试替身。
- 在 backend/payment-sandbox 前台运行 `python3 -m unittest discover`，54 项通过。首次后台启动时 Ctrl+C 子进程测试超时，独立复跑和完整前台复跑均通过。
- `python3 -m unittest discover -s test/scripts -p test_wallet_income_pilot.py` 通过 2 项。例子只使用合成数据。
- 双端探针只执行 LocalPaymentClient 与本地 HTTP/SQLite 路径。最后的余额请求关联和签名修复有独立自动化覆盖，不计入双端 200 笔。
