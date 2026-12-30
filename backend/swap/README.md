# N42 Swap 后端（Go / gin / PostgreSQL）

App `exchangeHost`（`api.n42.world/swap`）背后的服务。接口需求与请求/响应格式见
`../../docs/BACKEND_REQUIREMENTS.md`（§三 DEX Swap、§五 价格预警）。

## 模块

- **DEX 聚合**：`/v1/dex/tokens|quote|commit|history` — 1inch / Jupiter / Uniswap 聚合报价，兑换提交与历史
- **限价单**：`/v1/dex/limit`（POST/GET/DELETE）— 存取 + 价格监控（30s 轮询聚合器报价）。
  ⚠️ 非托管架构下后端无用户私钥，**不能代签成交**；触发后仅更新状态，成交由客户端完成
- **价格预警**（2026-07-03 新增，补 BACKEND_REQUIREMENTS §五 的 ❌）：
  - `POST /v1/l/alert/price/set` 创建/更新（按 `alert_id` 幂等，更新即重新武装）
  - `GET /v1/l/alert/price/list?uuid=` 列表（含监控缓存的 `current_price`）
  - `DELETE /v1/l/alert/price/remove` 删除（校验归属）
  - `GET /v1/l/alert/price/triggered?uuid=&since=` App 前台轮询兜底（无推送设施也可用）
  - 监控循环：60s 批量查 CoinGecko `simple/price`（USD），达标即标记触发 + 通知
- **交易确认监视**：`monitor/` — 已提交兑换的链上确认状态

## 环境变量

| 变量 | 必填 | 说明 |
|---|---|---|
| `PORT` | 否 | 默认 8080 |
| `DB_DSN` | ✅ | PostgreSQL DSN（启动自动建表，幂等）|
| `INCH_API_KEY` | ✅ | 1inch API key |
| `ETH_RPC` `BSC_RPC` `POLYGON_RPC` `ARB_RPC` `OP_RPC` | ✅ | 各链 RPC |
| `CORS_ORIGINS` | 否 | 逗号分隔的允许来源 |
| `COINGECKO_BASE` | 否 | CoinGecko base URL（默认官方免费端点；可指向代理）|
| `COINGECKO_API_KEY` | 否 | CoinGecko demo key（`x-cg-demo-api-key`，免费额度更高）|
| `PUSH_WEBHOOK_URL` | 否 | 价格预警触发事件的 webhook（POST JSON，负载见 BACKEND_REQUIREMENTS §5.4 + `user_uuid`/`alert_id`）。由运维桥接到 FCM/APNs；未配置仅记日志，App 轮询兜底 |

## 构建 / 测试 / 部署

```bash
go build ./...
go test ./...
docker build -f ../Go.Dockerfile -t n42-swap .
```

## 鉴权说明（诚实标注）

当前所有接口按 `uuid` 归属校验、**无 token 鉴权**（与既有 dex 接口一致）。文档 §五
请求里的 `token` 字段暂未校验——生产部署应在网关层（api.n42.world 反代）统一鉴权，
或后续在本服务加中间件对接 `userInfoHost` 的 token 校验。

## 订单归属与回执

- 钱包报价带上当前账号的 uuid，订单按该账号归档。user_addr 仍是报价使用的链上地址，适配器不接收 uuid。旧请求省略 uuid 时仍按地址归档。历史数据不自动重绑。生产网关仍须校验身份并核对请求归属。
- 完整服务每 5 秒从 PostgreSQL 顺序读取一批待确认订单，单批最多 16 条。进程重启后从头复查。重复提交同一哈希只确认已记录，更换哈希返回 409。
- EVM 回执须匹配交易哈希，包含区块哈希、高度及明确的执行状态。0 表示回滚，1 表示执行成功。节点异常、缺少回执或未支持的链保持待确认。此状态不证明兑换金额、收款方或链上最终性。尚未接入 SOL 回执查询。

## 独立只读目录（2026-12-31）

生产网关以镜像 n42-wallet-swap:42711ae5b 启用 N42_SWAP_CATALOG_ONLY=1。复用同一 Go 入口，在读取交易依赖前仅注册 GET /v1/dex/tokens，未启动数据库、交易服务和监控。Linux amd64 二进制由该版本 CGO_ENABLED=0 交叉构建，传输后验证 SHA-256，使用网关系统 CA 与 scratch 非特权运行。常规重建仍使用共享 Go.Dockerfile。

- 网关目录 /opt/n42-catalog/42711ae5b 下执行 `sudo env N42_TAG=42711ae5b docker compose -p n42-catalog -f backend/compose.yaml up -d --no-build --no-deps swap-catalog`。只监听宿主机 127.0.0.1:18093。
- 只在 api.n42.world 的 server 内引入 [catalog.conf](ops/catalog.conf)，精确匹配 /swap/v1/dex/tokens，保留原 /swap/。验证 nginx -t 后重载。用 ETH 合约地址查询并核对返回链、地址及小数位。回滚先移除此 include，检查重载后再停止 swap-catalog。原配置快照为上述目录下 api.n42.world.before，避免覆盖其它后续变更。
- ETH、BSC、POLYGON、ARB、OP、BASE 按链筛选 Uniswap 代币列表，缓存 30 分钟。拉取失败时返回 503，客户端可使用内置列表。SOL 仅展示与钱包内置地址一致的 SOL、USDC、USDT。列表数据不代表资产背书或报价可用。

## ETH 钱包签名试点 · 2026-12-31

公网入口为 https://api.n42.world/swap/v2/dex 。V1 目录和旧服务保留。V2 仅支持 Ethereum 主网普通账户 WETH 与 USDC 双向兑换，滑点 1 至 100 基点。客户端见 [DexSession](../../lib/features/wallet/api/dex_session.dart)。

1. POST auth/challenge 提交 wallet。按客户端固定模板签署包含钱包地址和一次性 nonce 的 UTF-8 登录消息（personal_sign）。120 秒内 POST auth/verify 提交 wallet、nonce、signature。后续使用 Bearer，15 分钟过期，POST auth/logout 可提前退出。重启使内存会话失效。不会使用 UUID 作登录凭据。
2. POST quote 使用最小单位输入。签名前 GET preflight?order_id=...，超过 30 秒需重新报价。客户端逐字段核对路由、接收方、输入、最小输出及原生币金额。预检不构成链上截止时间。
3. 钱包自行确认、签名和广播。POST commit 提交 order_id 和 tx_hash。服务核对链上交易。广播后可用原哈希补交，禁止因登记失败再次发送。GET history 只读当前钱包订单。登记成功不代表成交或最终确认。

在 backend/swap 下运行以下独立检查。第一条使用本机 Docker、Foundry 与主网只读状态，所有写入限定在 Anvil 31337。第二条在生产创建一次性地址的未提交报价，不广播。

```sh
bash integration.sh
SWAP_PUBLIC_CHECK=1 SWAP_PUBLIC_QUOTE=1 go test -count=1 -tags integration -v -run '^TestPublicSwapLogin$' .
```

网关使用 /opt/n42-swap/853f0a284 的 [Compose](ops/compose.yaml)，N42_TAG=853f0a284，N42_CONFIG=/etc/n42-swap。独立 PostgreSQL 保存订单，API 仅监听宿主回环 18094。先在 nginx 的 http 层加载 [rate.conf](ops/rate.conf)，再在 api.n42.world 引入 [swap.conf](ops/swap.conf)。检查 nginx -t 后重载。回滚先停新报价，保留已广播订单的登记和确认，核对待处理交易后移除 V2 include 并检查重载，再停止 api。保留数据库和 V1 配置。
