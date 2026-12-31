# N42 钱包后端

[钱包与 Chat 后端评估、M0–M7 实施计划及公网复验方法](../docs/plans/wallet-chat-backend-2026-12-31.md)

[Compose](compose.yaml) 统一构建和启停。默认只运行统计接收端与私有 Web 后台。两者用同一镜像和持久卷，只有后台挂载管理员令牌。其余服务按需启用，各自使用独立网络和配置。所有发布端口只绑定宿主机 127.0.0.1。

| 服务 | Compose profile | 宿主端口 | 配置与边界 |
| --- | --- | --- | --- |
| [collector](analytics/README.md) | 默认 | 8743 | 只接收 POST /v1/analytics/reports |
| [dashboard](analytics/README.md) | 默认 | 8742 | admin 文件。禁用手工导入，可暂停接收、清空汇总 |
| [ai-proxy](ai-proxy/README.md) | ai | 8099 | ai-proxy.env。独立额度库，替换旧服务前需迁移原有额度数据 |
| [social-auth](social-auth/README.md) | social | 8090 | social-auth.env。先确认 Matrix 支持所需注册方式 |
| [livekit-jwt](livekit-jwt/README.md) | rtc | 8091 | livekit-jwt.env。仅供旧客户端，不替换现有 MatrixRTC |
| [loyalty](loyalty/README.md) | loyalty | 8092 | loyalty.env。独立中继签名、RPC 和 PostgreSQL |
| [swap](swap/README.md) | swap | 8093 | swap.env。独立 PostgreSQL，用户请求须先通过网关鉴权 |

[支付沙箱](payment-sandbox/README.md) 只作本机模拟，不进入部署组合。外部 Rust API 代理、Matrix 和 ID Hub 继续独立发布。本目录不会切换现有网关路由。

## 首次启动

在仓库根目录使用 Docker Compose v2.24.4 或更新版本。以下命令不覆盖已有令牌。每个环境使用独立的配置目录、项目名和卷。不要把配置文件放进源码或镜像。

```sh
export N42_CONFIG="${N42_CONFIG:-$HOME/.config/n42/wallet-backend}"
mkdir -p "$N42_CONFIG"
chmod 700 "$N42_CONFIG"
if [ ! -e "$N42_CONFIG/admin" ]; then
  (umask 077 && set -C && openssl rand -hex 32 > "$N42_CONFIG/admin")
fi
docker compose -f backend/compose.yaml build collector
docker compose -f backend/compose.yaml up --no-build -d --wait
docker compose -f backend/compose.yaml ps
```

Linux 的 Compose 文件密钥使用只读绑定挂载。若宿主机 UID 与容器不同，需由运维将该文件的只读权限授予容器 UID 65532，例如使用文件 ACL。不要开放整个配置目录。

访问 [本机后台](http://127.0.0.1:8742/)，用 admin 文件中的令牌登录。macOS 可用 `pbcopy < "$N42_CONFIG/admin"` 复制，登录后清空剪贴板。远程管理使用受控隧道映射到相同的本机端口。管理后台不应暴露公网。只有经批准的 HTTPS 接收路径可反代至 8743，详见[接收服务配置](analytics/README.md#生产接收服务)。

原单进程调试后台仍支持手工报告，与 Compose 接收库分开。两者并行时使用 `python3 -B -m backend.analytics.server --open --port 0` 避免端口冲突。

## 可选服务与升级

四个 Go 模块使用 [Go.Dockerfile](Go.Dockerfile)。旧的模块目录内 `docker build .` 改为 `docker build -f ../Go.Dockerfile .`。镜像以 /service 启动，不要沿用旧的二进制路径覆盖 entrypoint。AI 与统计服务用 [Python.Dockerfile](Python.Dockerfile) 的不同构建目标，不共享密钥或业务表。

```sh
docker compose -f backend/compose.yaml build social-auth livekit-jwt loyalty swap ai-proxy
python3 -B backend/analytics/compose_test.py
```

按表中对应 README 只提供该服务需要的环境变量。容器内连接数据库时使用容器可达地址。确认外部依赖、路由、原实例状态和备份后，仅启动目标服务。例如已配置 AI 服务时运行 `docker compose -f backend/compose.yaml up -d --no-build --wait ai-proxy`。不要让两套中继、链上监控或额度库同时处理同一生产流量。

- 版本部署先设置 N42_TAG 为提交 SHA，构建并保留上一个镜像标签。每个环境固定 Compose 项目名。切换前备份数据库并验证恢复。
- 检查各服务的只读业务接口。容器状态和进程健康不能证明真实签名、登录、支付或公网链路可用。
- 回滚先恢复网关旧 upstream，设置旧 N42_TAG，再用 `up --no-build -d --wait` 重建对应容器。数据库变更需单独核对兼容性。使用 `stop` 停止服务，切勿对持久环境执行 `down -v`。
