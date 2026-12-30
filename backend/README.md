# N42 后端服务

从仓库根目录启动本机埋点管理后台，使用 Python 3.10 或更高版本。

```sh
python3 -B -m backend.analytics.server --open
```

Web 页面、管理 API、报告导入和 SQLite 汇总使用同一个进程、端口和权限检查。无需启动其他业务服务。事件字典和字段规则由管理后台与合成测试共用。测试接收器不读写管理库。

| 目录 | 职责 | 运行边界 |
| --- | --- | --- |
| [analytics](analytics/README.md) | 钱包和 Chat 埋点管理 | 本机 8742，调试报告和演示数据 |
| [payment-sandbox](payment-sandbox/README.md) | 支付与红包模拟 | 本机 8765，隔离测试账本 |
| [ai-proxy](ai-proxy/README.md) | AI 试用代理 | 单独配置上游和额度 |
| [social-auth](social-auth/README.md) | Chat 第三方认证 | 身份服务与 Matrix 登录 |
| [livekit-jwt](livekit-jwt/README.md) | 通话令牌 | Matrix 成员与角色校验 |
| [loyalty](loyalty/README.md) | 积分合约中继和历史 | 独立签名与 PostgreSQL |
| [swap](swap/README.md) | 兑换业务 | 独立数据库与链上监控 |

业务服务按各自目录的说明独立启动。Swap 和 LiveKit JWT 都默认使用 8080，同机运行时为其中之一设置不同的 PORT。管理后台不读取上述服务的数据库、密钥、登录令牌或聊天正文。不要将本机服务挂在公网反向代理下。
