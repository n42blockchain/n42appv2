# 积分与 Swap 双机备份

## 当前部署

- 网关的 n42-ledgers.timer 每日 UTC 04:00 起随机延迟最多 20 分钟。先在无网络 PostgreSQL 16 容器校验积分与 Swap 转储，再发布到 /var/backups/n42-ledgers，保留至少七天。
- n42-ledgers.service.d/publish.conf 只在成功后调用 /usr/local/sbin/n42-publish-ledgers。网关以 age v1.2.1 和独立恢复公钥加密，通过原子替换发布最新密文。只读账号 n42archive 仅允许 wallet2 的专用 SSH 密钥读取该包。没有账本读取权限。
- wallet2 通过 n42-ledger-pull.timer 每六小时拉取一次，随机延迟最多 15 分钟。拉取脚本验证来源主机、时间戳、文件头、SHA-256 和同名文件一致性。超过 36 小时的包拒收。目标为 /var/backups/n42-ledgers-encrypted，成功新增后清理满 14 天的归档。停机跨过多个每日快照时只取最新一份。
- 两台服务器均不持有解密密钥。管理 Mac 只用于恢复演练，原 LaunchAgent 已停用。请单独托管恢复材料。此流程不覆盖 Chat 签到、AI 用量及统计库。

## 安装与检查

1. wallet2 创建 root 专用目录 /etc/n42-ledger-pull（0700）。生成专用 Ed25519 传输密钥 id_ed25519。经已有受信管理通道核对网关主机公钥并将其固定到 known_hosts。仅公钥送往网关。
2. 网关创建无密码登录的系统账号 n42archive，家目录 /var/lib/n42-ledger-export 和 .ssh 均归 root:n42archive，0750。authorized_keys 为 root:n42archive，0640。仅加入专用公钥，前缀必须是 `from="5.161.249.184",restrict,command="/bin/cat /var/lib/n42-ledger-export/latest"`。账号不加入其他组。安装 /usr/local/lib/n42-ledgers/age 和 /etc/n42-ledger-export/recipient.txt，仅 root 可读。recipient.txt 是原恢复密钥对应的 age 公钥。
3. 将 publish-ledgers.sh 安装为 /usr/local/sbin/n42-publish-ledgers，publish.conf 放入 /etc/systemd/system/n42-ledgers.service.d/。执行 systemctl daemon-reload 和 systemctl start n42-ledgers.service。检查两个原库恢复成功及新包时间。
4. wallet2 归档目录权限 0700。安装 pull-ledgers.sh 为 /usr/local/sbin/n42-pull-ledgers，将 n42-ledger-pull.service 和 .timer 放到 /etc/systemd/system/。执行 systemctl daemon-reload、systemctl start n42-ledger-pull.service 和 systemctl enable --now n42-ledger-pull.timer。检查 journalctl -u n42-ledger-pull.service，定期核对最新快照时间。
5. 管理机执行 `backend/ops/check-archive.sh 20261230T183438Z`，替换为实际时间戳。使用 ~/.local/share/n42-ledgers/bin/age 和受控 recovery.agekey，仅向临时无网络、内存文件系统 PostgreSQL 容器解密并恢复。校验签到任务、会话排除、余额和订单哈希。不会覆盖生产。
6. 测试脚本 test-pull.sh 在一次性无网络 Linux 容器中运行，需 Bash、flock、GNU date 和 sha256sum。覆盖重复拉取、过期、传输损坏、明文、同名冲突及临时文件清理。

## 回滚

先停用 wallet2 的 n42-ledger-pull.timer，移除网关专用公钥授权和 publish.conf 后重载 systemd。保留网关原备份任务、两机归档及恢复材料。如需临时恢复 Mac 中转，使用原 archive-ledgers.sh 和 local.n42.ledger-archive.plist，避免与服务器流程并行写入同一时间戳。
