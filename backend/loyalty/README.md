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

## Off-chain deployment

Use the [dedicated Compose project](ops/compose.yaml) with LOYALTY_MODE=offchain. The original onchain mode remains the default for the standalone Go binary. Never connect the two modes to the same database. No automatic conversion, cash value, payment or token issuance is provided.

- The gateway runs the API on 127.0.0.1:18092. Its PostgreSQL 16 database n42_loyalty_offchain is private. Keep N42_CONFIG outside Git, directory mode 0700. Generate different random passwords for db_admin and db_app, readable by the image's postgres UID. In points.env set DB_DSN to the points_app PostgreSQL URL on db:5432. Do not supply RPC, signing keys or old user-center tokens.
- On the gateway use /opt/n42-points/5fb01480c and `sudo env N42_TAG=5fb01480c N42_CONFIG=/etc/n42-points docker compose ps`. Deploy with `up -d --no-build --wait` after loading the reviewed image. Include rate.conf at HTTP scope and points.conf only inside the api.n42.world virtual host. Validate Nginx before reload. To roll back remove the site include first, reload, then stop the API. Preserve the database volume. Back up the DB before schema upgrades.
- POST /loyalty/v1/auth/challenge accepts wallet and returns a one-use nonce valid for two minutes. The app constructs the exact loginMessage in offchain.go, displays it and requests personal_sign from the selected EVM wallet. POST /auth/verify under the same prefix takes wallet, nonce and signature. The opaque bearer session expires after 15 minutes. POST /auth/logout invalidates it. Only hashes of issued tokens are stored. Login proves control of an address, not one unique human per account.
- The existing wallet queries and /check-in require this bearer session and matching wallet. No award, referral registration, redemption or relayer endpoints are exposed in this mode. Ranking hides addresses. A single SQL statement writes one daily entry and updates the balance, using the database UTC date. Duplicate check-in returns 409. No chain hash is fabricated.
