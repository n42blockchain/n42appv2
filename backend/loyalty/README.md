# N42 Loyalty Relayer

This service restores the main-app points feature on the non-transferable
`N42LoyaltyPoints` contract. The relayer pays N42 gas; clients never receive
the relayer key and cannot choose award amounts.

## Trust boundary

1. App calls the public API with its existing `UUID` and `Token` headers.
2. The service calls `AUTH_VERIFY_URL` and reads the wallet bound to that user.
3. The submitted wallet must match the verified wallet.
4. The relayer sends the contract transaction and waits for a successful receipt.
5. PostgreSQL indexes confirmed history and leaderboard data; account balances
   are refreshed from the contract.

Task and referral awards are service-to-service operations protected by
`X-Internal-Token`. Public clients cannot call them. Rotate the relayer and
internal tokens through the deployment secret manager.

## Routes

- `GET /loyalty/v1/account`
- `GET /loyalty/v1/tasks`
- `GET /loyalty/v1/rewards`
- `GET /loyalty/v1/history`
- `GET /loyalty/v1/referral/list`
- `GET /loyalty/v1/leaderboard`
- `POST /loyalty/v1/check-in`
- `POST /loyalty/v1/internal/award-task`
- `POST /loyalty/v1/internal/referral`

Deploy the contract first, fund only the relayer address with N42 gas, and set
the environment values from `.env.example`. `RELAYER_PRIVATE_KEY`, database
credentials, and tokens must never be committed or passed to the Flutter app.

## 隔离联调

在仓库根目录执行 `backend/loyalty/integration.sh`。需要 Docker、Foundry、Python 3、Go、OpenSSL 和本地 Solidity 0.8.30。脚本在回环地址启动临时 PostgreSQL 16 与 Anvil（31337），用随机测试账户部署真实合约，模拟身份服务，执行 Go HTTP 路由、合约回执和数据库流水核对。退出时删除临时实例和测试配置。此结果不覆盖 N42 测试网、正式身份绑定或生产中继。
