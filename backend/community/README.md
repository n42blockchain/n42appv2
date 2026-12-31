# Chat 群签到

生产目录为 m.si46.world 的 /opt/n42-community/39bc4ec2d，使用 `N42_TAG=39bc4ec2d docker-compose up -d --no-build --wait`。仅绑定 127.0.0.1:18095，独立 SQLite 卷。站点在 HTTPS server 引入 points.conf，http 层加载 n42-community-limit.conf。匿名配置查询应返回 401。

## 开关及记账

- /etc/n42-community/rooms.json 使用 `{"all_groups":true}`。单群灰度可填房间 ID 数组，停用时写入 `[]`。在同目录原子替换，文件 root:65532、0640，目录 0750。每次请求重读，无需重启。
- 钱包默认 N42_CHAT_POINTS_ROOM 为星号。可指定单个房间，或传空字符串关闭。iOS 钱包积分和空投限制保持不变。
- 群设置 → 群积分 → 打卡。打开页面只查询。POST /n42/community/api/points/check-in 只传 userId、roomId，使用当前 Matrix 令牌。校验当前用户和入群状态，每人每群 UTC 每日一次，首次 201 加 10 分，重复 200 不加分。全群模式拒绝旧 award 路径。服务端校验成员资格，群聊入口由客户端控制，不能依赖 Matrix 房间状态区分私聊。
- 无钱包权益、转账和兑换。下线先关闭服务开关，再关闭客户端入口。完全撤除时只移除站点对应 include，nginx -t 后重载并停止该容器，保留账本卷。

## 独立备份

在 /opt/n42-community/backup（root、0700）安装 backup.sh、Linux age 可执行文件及 recipient.txt 公钥。解密私钥只保存在受控恢复端。将 service、timer 装到 /etc/systemd/system，daemon-reload 后手动启动 service 并启用 timer。

每天 UTC 03:20 对在线数据库做一致性快照并在内存校验。仅密文写入 /var/backups/n42-community，成功后清理超过 14 天的同类快照。此副本与服务同机，不能抵御整机丢失。恢复演练在受控端解密至内存，运行 PRAGMA integrity_check 并核对 checkins；实际恢复需先停止写入并保留当前卷。
