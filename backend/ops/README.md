# 积分与 Swap 恢复

网关使用 n42-ledgers.timer 调用 /usr/local/sbin/n42-backup-ledgers。每日 UTC 04:00 起随机延迟不超过 20 分钟。先在无网络 PostgreSQL 16 容器校验，再发布两份转储到 /var/backups/n42-ledgers，保留至少七天。

管理 Mac 的 local.n42.ledger-archive 每六小时运行一次，依赖用户登录、网络以及两台服务器的受管 SSH 配置。它从网关读取最新且不足两天的已验证目录，经 SSH 流式传给本机 age，以独立公钥加密。只有密文临时落盘。wallet2 在 /var/backups/n42-ledgers-encrypted 校验密文 SHA-256 后发布，成功新增后清理超过 14 天的归档。两台服务器都不保存解密密钥。该方案不能覆盖管理机长期离线。

- 脚本安装到 ~/.local/share/n42-ledgers，目录仅限当前用户，bin/age 与 bin/age-keygen 使用 v1.2.1。recipient.txt 为公钥文件，recovery.agekey 是受控本地恢复密钥。请通过独立受控渠道托管恢复材料，切勿覆盖原密钥。
- 查看 `launchctl print gui/$(id -u)/local.n42.ledger-archive` 的退出码。手工执行 archive-ledgers.sh 可补传。同名已存在则跳过，需用恢复演练验证可读性。
- 执行 `backend/ops/check-archive.sh 20261230T175536Z`，替换为实际 UTC 时间戳。工具仅向新建的无网络、临时内存文件系统 PostgreSQL 容器解密并恢复。校验签到任务、会话排除、余额和已提交订单哈希，结束时停止容器。不会覆盖生产。
- 停止复制可执行 `launchctl bootout gui/$(id -u)/local.n42.ledger-archive` 并移出对应 LaunchAgents 配置。保留归档与恢复材料。网关原备份独立运行。
