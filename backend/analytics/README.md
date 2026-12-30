# 钱包与 Chat 埋点管理 Web

在仓库根目录执行。仅依赖 Python 3.10+ 标准库和仓库内的[事件字典](../../docs/plans/analytics/events.csv)。

```sh
python3 -B -m backend.analytics.server --open
```

- 只监听 http://127.0.0.1:8742/ 。端口冲突可加 `--port 0` 自动分配。浏览器使用 60 秒内一次有效的票据登录，页面随后清除网址片段。会话令牌存于当前标签页。退出清除浏览器令牌，结束进程使本次生成的随机令牌失效。未能打开浏览器时，停止进程后重新运行。
- 无浏览器自动启动时，可通过受控环境配置 N42_ANALYTICS_ADMIN_TOKEN，按需设置 N42_ANALYTICS_VIEW_TOKEN。分别使用不同的高强度随机 ASCII 令牌，至少 32 个字符。不要放入源码或命令行参数。只读角色可筛选、查看和下载已展示的汇总，不能管理报告或读取操作日志。
- 默认数据文件为 `~/.n42/analytics/admin.sqlite3`，可用 `--db` 指定独立私有路径。数据库和导出文件没有应用层加密。请使用受控设备和加密磁盘。停止服务用 Ctrl+C。

## 使用

1. 点「查看演示」浏览七天合成数据。演示由请求即时生成，不能写入管理库。「返回本机」恢复真实导入视图。事件字典收录全部 83 个定义。
2. 在 [Flutter Debug 本机统计](../../docs/plans/analytics/local-pilot.md) 分别授权。点对应类别的导出并确认，保存 JSON 到本机。确认有可导出数据时立即结束并清空该类别，取消文件选择或写入失败也无法恢复。
3. 管理员进入「数据管理」，选择一个或多个 JSON 并导入。每份报告独立提交。先核对导入、重复、无效和未确认数量，再删除原文件。暂停只阻止此后台接收新报告。清空会删除汇总，保留去重记录至报告过期。关闭客户端开关不会删除已有文件或已导入数据。
4. 总览可按日期、范围、优先级、事件类别和关键词筛选。点击事件查看开始和结束条件、结果和互斥耗时档。CSV 只导出当前筛选后的可见单元。操作记录显示最近 100 次成功的写操作。

## 统计口径和保留

- 接收最近七个 UTC 日导出的报告，每份最多 256 KiB。报告日期为导出日，不能推断事件发生时间。报告编号仅用于同类去重，无法识别独立用户或验证报告来源。仅导入可信测试文件。
- 每个事件、结果与耗时档最多计 100 次。40 个质量指标只导出至少 5 次的格子，后台按同日同格累计至少 30 个不同报告编号才展示。流程与页面计数不套用质量门槛。不可见不代表零。数据库内可能存在未到展示门槛的计数。
- 成功占比为可见成功样本除以全部可见非页面样本，含待确认、未知和取消。一个流程可产生多个事件。这不是用户转化率、交易结算率或真实设备覆盖率。
- 去重编号保留至导出日超出七天窗口。每日汇总与操作记录保留最近 90 个 UTC 日，在下次本机读写时清理。请勿以此替代生产数据治理或生产采集授权。

## 验证

```sh
python3 -B -m unittest discover -s test/scripts -p 'test_analytics*.py'
python3 scripts/analytics_coverage.py
python3 -B -m backend.analytics.verify
node backend/analytics/web_test.cjs
```

后两项分别需要已完成依赖解析的 Flutter 环境，以及可解析 Playwright 和 Chromium 的 Node 环境。跨端检查将 60 份合成报告写入临时目录，用真实导入逻辑检查计数和重复导入。浏览器测试使用随机端口与临时数据库。可将 N42_SCREENSHOTS 指向已有目录保存桌面和手机宽度截图。

## 生产接收服务

可选用[统一 Compose 部署](../README.md)，此时无需另装 systemd 服务。手工部署时，为管理服务指定同一数据库并传入 `--collector-db` 关闭文件导入。

生产部署只对外提供 HTTPS POST /v1/analytics/reports。不得将管理页、调试接收器或整个本机端口转发到公网。先确认接收主机、地区、数据负责人、保留和披露范围。

1. 将 backend/analytics 和 docs/plans/analytics/events.csv 按仓库相对路径安装在 /opt/n42-analytics。使用独立的 n42-analytics 系统用户、系统 Gunicorn 与 [systemd 单元](collector.service)。运行目录只读，数据库在 /var/lib/n42-analytics 下。不要复用调试数据库。
2. 在获准的 TLS 主机上配置 [Nginx 精确路径](collector.nginx.conf) 和文件首行的限流区。检查代理链、CDN 和监控不保留请求体、地址、查询串或用户代理。端口 8743 仅绑定回环。验证配置后再加载。未认证匿名报告只能用于趋势分析，不可用于奖励、结算或授权。
3. 在隔离环境验证有效报告及重复报告均返回 204 且只入库一次，暂停返回 503，无效数据返回 400。禁止向生产库注入合成样本。管理员通过受控主机的回环端口访问管理服务，使用同一数据库路径和独立管理令牌。不要手动向生产库导入测试数据。
4. 在私有发布配置加入 N42_ANALYTICS_URL，值为批准的完整 HTTPS 地址，使用标准 443 端口和上述固定路径。重新构建才能生效。未配置、非 HTTPS 或携带查询参数时无上报入口。Debug 只支持手工导出。
5. 配置生效后在设置中分别开启钱包或聊天用途。每次授权重新计数，每 60 至 90 秒尝试发送新增样本，转后台尝试尾批。仅 HTTP 204 确认，临时失败在内存中保留原报告编号并退避。每格最多 100 次，质量格子每次新增至少 5 个样本才发。锁定、账户重置或跨 UTC 日停止投递，撤销会尝试中止在途请求。无法撤回已接收的报告。

回退时先暂停接收，在 TLS 主机移除上报路径并停止接收进程。移除构建配置后重新发布可关闭客户端入口。

### wallet2 接收节点

- 正式入口为 `https://5.161.249.184/v1/analytics/reports`。构建时将此值写入受控发布配置的 `N42_ANALYTICS_URL`。应用仍需用户逐项选择。IP 变化前应先发新版并保留旧入口，避免旧版本发往已转让的地址。
- 服务位于 `/opt/n42-wallet/current`，数据库使用 Compose 持久卷。该机使用 `sudo env DOCKER_API_VERSION=1.43 N42_CONFIG=/etc/n42-wallet N42_TAG=b338f87e0 docker-compose -f backend/compose.yaml ps`。升级时替换镜像标签。不要把管理令牌写到发布配置。
- Nginx 使用 [wallet2.conf](ops/wallet2.conf)。端口 80 保留现有 ACME webroot。私有证书目录 `/etc/n42-wallet/acme` 挂载到 Certbot 的 /etc/letsencrypt，挑战目录 `/var/www/html/.well-known/acme-challenge` 挂载到 /web/.well-known/acme-challenge。使用 [IP 证书短周期配置](https://letsencrypt.org/2026/03/11/shorter-certs-certbot)。[定时器](ops/n42-wallet-cert.timer) 每八小时调用[续期服务](ops/n42-wallet-cert.service)，成功后校验并重载 Nginx。检查 `systemctl list-timers n42-wallet-cert.timer` 和 `journalctl -u n42-wallet-cert.service`。证书剩余时间低于 48 小时需立即排查。
- 后台只走 SSH 隧道。在本机 8742 空闲时运行 `ssh -N -L 127.0.0.1:8742:127.0.0.1:8742 ubuntu@5.161.249.184`，然后打开 http://127.0.0.1:8742/ 。若本机调试容器占用此端口，先执行 `docker compose -f backend/compose.yaml stop dashboard`，使用完毕关闭隧道再启动本机后台。令牌仅存于节点的 /etc/n42-wallet/admin。
- 立即停收可用后台「暂停接收」。移除公网入口只需撤下 /etc/nginx/conf.d/n42-wallet-analytics.conf 并在 nginx -t 通过后重载。回退保留报告卷，避免更改其他站点和链节点。
