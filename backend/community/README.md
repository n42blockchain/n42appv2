# Chat 群签到试点

在 m.si46.world 的 /opt/n42-community/7584ffcbf 独立运行。使用 `N42_TAG=7584ffcbf docker-compose up -d --no-build --wait`。容器只绑定 127.0.0.1:18095，独立 SQLite 卷。站点在 HTTPS server 引入 points.conf，http 层加载 n42-community-limit.conf。匿名配置查询返回 401。日志不记录请求路径、令牌或正文。

1. 默认 /etc/n42-community/rooms.json 为 []。选择已同意试点的群，在同目录原子替换 JSON 字符串数组，文件 root:65532、0640，目录 0750。每次请求重读，不重启。只填 Matrix 房间 ID。
2. 钱包构建时用 `--dart-define='N42_CHAT_POINTS_ROOM=!room:server'` 指定同一群。默认关闭，iOS 保持关闭。打开该群设置的积分入口才请求签到。服务只接受当前成员本人，UTC 每日每群最多一次，固定 10 分。客户端时间和描述不参与记账。
3. 复核两账号、重复操作、非成员和移出名单后拒绝。群积分与钱包积分分离，禁止跨群转移、兑换或发放钱包权益。下线先移除名单，再关闭客户端开关。完全撤除时只移除站点对应 include，nginx -t 后重载并停止该容器，保留账本卷。勿恢复整份旧站点文件。
4. 当前仅完成临时群联调，正式启用前需确定群记录保留与备份规则。该卷不在钱包两库备份内。
