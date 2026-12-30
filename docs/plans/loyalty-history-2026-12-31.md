# N42 积分后端来源、提交时间与部署证据

**调查日 2026-12-31。** 表中使用 Git 作者时间，统一为北京时间 UTC+8。作者名是 Git 署名，不能据此认定实际部署人。提交时间、合并时间与上线时间分别取证。

## 判断

可访问代码中，钱包积分服务的维护位置是本仓 [backend/loyalty](../../backend/loyalty/README.md)，链上账本是 [N42LoyaltyPoints.sol](../../contracts/loyalty/src/N42LoyaltyPoints.sol)。钱包客户端早于后端约五个半月。8 月已出现接口 404，10 月更换默认域名。现有资料不足以认定曾有可直接恢复的线上实例，也不足以把故障归因于换域名。

## 提交时间线

| 北京时间 | 署名 | 提交 | 线索 |
|---|---|---|---|
| 2026-01-31 09:21 | Nyxen | [f30049a79](https://github.com/n42blockchain/n42appv2/commit/f30049a79) | 早期钱包积分 API、模型、页面和状态管理，目标为 api.n42.ai/loyalty/v1。旧版存在调试模拟数据 |
| 03-02 02:12 | Nyxen | [Chat 96061b1b](https://github.com/n42blockchain/n42_chat/commit/96061b1b22af5d5df0d0e13db10bb5546f17eeb8) | 群积分模块，按 Matrix 用户与房间查询 /api/points，不能直接替代钱包积分 |
| 04-30 15:27 | jiangyiwei | [c88dfd46f](https://github.com/n42blockchain/n42appv2/commit/c88dfd46f) | 删除一批旧功能，包含早期积分页面及 API |
| 07-15 04:11 | Nyxen | [459e49b0f](https://github.com/n42blockchain/n42appv2/commit/459e49b0f) | 主线恢复积分，加入 Go 中继、PostgreSQL、Solidity 合约及钱包接入。Git 原始时间为 7 月 14 日 16:11 UTC−4 |
| 07-15 04:44 | Nyxen | [38dee5001](https://github.com/n42blockchain/n42appv2/commit/38dee5001) | 扩充积分、空投测试 |
| 08-24 14:04 | Nyxen | [08466ae67](https://github.com/n42blockchain/n42appv2/commit/08466ae67) | [部署记录](../operations/2026-08-24-backend-chat-deployment-runbook.md)已列出 Loyalty 404 和待部署项 |
| 09-23 14:19 | Nyxen | [5e9ac35b8](https://github.com/n42blockchain/n42appv2/commit/5e9ac35b8) | coverage-70 分支补充身份服务、处理器失败测试，原主线缺失 |
| 09-24 08:32 | Nyxen | [34fa25e52](https://github.com/n42blockchain/n42appv2/commit/34fa25e52) | 主线环境配置测试 |
| 09-28 01:55、02:06 | Nyxen | [5072469c8](https://github.com/n42blockchain/n42appv2/commit/5072469c8)、[dd0f6138b](https://github.com/n42blockchain/n42appv2/commit/dd0f6138b) | codex/dependency-completion-20260925 分支处理切换账户、地址及迟到的签到响应 |
| 10-30 08:55 | jiangyiwei | [88a6eefdb](https://github.com/n42blockchain/n42appv2/commit/88a6eefdb) | 客户端默认域名和服务配置样例切换至 api.n42.world，未提供合约部署回执 |
| 12-30 17:19、18:12 | Nyxen | [7ceea14b2](https://github.com/n42blockchain/n42appv2/commit/7ceea14b2)、[0a6307279](https://github.com/n42blockchain/n42appv2/commit/0a6307279) | 观察已确认与未确认的兑换记录，不构成兑换服务上线证据 |
| 12-31 00:27、00:29 | Nyxen | [714a6fe35](https://github.com/n42blockchain/n42appv2/commit/714a6fe35)、[8cc47e449](https://github.com/n42blockchain/n42appv2/commit/8cc47e449) | 修复空列表序列化、接入本地合约和数据库测试、增加只读部署核对 |
| 12-31 00:30、00:34 | Nyxen | [eb32f7d46](https://github.com/n42blockchain/n42appv2/commit/eb32f7d46)、[efe6890ca](https://github.com/n42blockchain/n42appv2/commit/efe6890ca) | 补回覆盖率分支测试，按现有钱包模型移植账号隔离和迟到签到修复，保留新版统计 |

## 跨仓库核对

- 检查本仓所有本地 Git 引用、上级目录中的 Go、Solidity、Rust、TypeScript 源码、可访问的 GitHub 仓库及代码索引。以合约名、配置名和路由检索，没有找到第二套兼容实现。未覆盖无权限、未索引或未提交的私有部署。
- 多条分支存在相同时间和内容的提交，例如 ac5b627fc 与主线 459e49b0f 的 backend/loyalty 目录 Git 树完全相同。不能将其累计为独立版本。对比 459e49b0f 与 efe6890ca 的合约源码及 Go 业务文件，业务差异仅涉及 store.go 的五个空列表返回值。依赖、构建及测试另计。
- 上级目录 user-center 的 Gitee 默认分支 master 为 f6de2f8。11 月 6 日北京时间的 4e7973e 记录过去部署的用户服务来自修改过的 a94d9de，不能直接用本地版本覆盖。该仓 getUserInfo 与 info 分别处理登录资料和用户资料查询。现有代码没有确认一个同时验证 UUID、Token 和已绑定钱包的兼容 profile 路由。
- [ID Hub c45f8e6](https://github.com/n42blockchain/n42-id-hub/blob/c45f8e6894c10b475b6106dd45a0120853d25db6/src/modules/me/routes.ts) 提供 /v1/me 和 /v1/me/bindings，可作为后续身份整合依据。需先定义钱包 UUID、DID、有效绑定及链的对应关系，不能将现有钱包 Token 直接当成 ID Hub 令牌。PerkFlow 属于支付和商户平台，未找到匹配的积分账本。

## 12 月 31 日链下积分上线

公网使用独立 PostgreSQL 账本。以下提交均为 Nyxen 署名，时间为北京时间。

| 时间 | 提交 | 线索 |
|---|---|---|
| 00:46 | 5fb01480c | 钱包签名登录、独立账本、原子签到 |
| 00:48 | e7c095fed | 原 API 网关白名单、限流和私有数据库部署 |
| 00:50 | 94a7b8a88 | 钱包会话只驻内存，切换地址时失效 |
| 00:53 | 707747634 | 显示待签正文，使用当前 ETH 地址，支持本地钱包 |
| 00:57 | ee977b4af | 核对账本与返回地址，隐藏邀请及兑换，签到显示链下积分 |

每个地址每天按 UTC 可签到一次，当前奖励 10 分。多个地址可属于同一人。未开放兑付、转让或自动迁移。钱包默认使用链下模式。恢复旧模式需要同时配置客户端 LOYALTY_OFFCHAIN=false、链上服务地址和下文所列链上依赖。不能把链下记录当成链上交易。

在 api.n42.world 使用临时钱包签名，登录、账户、任务、流水、奖励、邀请、排行和退出均为 200，退出后查询为 401。未向正式账本写入测试分数。隔离 PostgreSQL 实测 8 路并发签到只入账一次，重复签到返回 409。详见[服务部署和回滚](../../backend/loyalty/README.md)。

## 上线前调查记录与链上模式启用条件

1. 本地 [integration.sh](../../backend/loyalty/integration.sh) 使用临时 Anvil 31337、真实合约、临时 PostgreSQL 16 和模拟身份服务。首次签到 10 分，重复签到 409，跨钱包请求 401，余额和唯一流水一致。8 项 Solidity 测试通过。此结果不覆盖实际 N42 节点。
2. 复现旧钱包签到成功或失败迟到后通知新钱包、阻塞新签到的 3 项失败。修复后积分及 Swap 相关 Flutter 测试共 90 项通过。未发布新的移动构建。
3. 原网关已暂存非特权镜像 n42-wallet-loyalty:efe6890ca。构建前核验二进制 SHA-256。隔离、无网络、无配置启动按预期失败并退出，未运行生产中继。生产网关未配置 /loyalty/。积分任务路径及配置样例指定的 /user/v1/r/user/profile 匿名请求均为 404。网关与 wallet2 未发现约定的 loyalty.env。没有证据支持对外启用写入，不用静态成功响应掩盖 404。
4. 先确认身份校验服务，使用受控测试账号验证绑定钱包和不匹配钱包。再在测试网确认链 ID 1142、合约地址、所有者和独立中继。按[只读验收](../../contracts/loyalty/README.md#read-only-deployment-acceptance)验证运行时代码和权限。设置专用数据库和服务端凭据，完成真实签到、重试、历史及对账后再放行公开业务路由。内部奖励入口保持私有。

## 复核命令

```sh
TZ=Asia/Shanghai git log --all --date='format-local:%F %R' --format='%ad %h %an %s' -- backend/loyalty contracts/loyalty lib/features/loyalty
git rev-parse 459e49b0f:backend/loyalty ac5b627fc:backend/loyalty
git diff --stat 459e49b0f efe6890ca -- contracts/loyalty/src backend/loyalty/{auth,chain,config,handler,main,store}.go
git branch -a --contains 5e9ac35b8
git branch -a --contains dd0f6138b
backend/loyalty/integration.sh
```
