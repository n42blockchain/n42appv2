"use strict";
const $ = (id) => document.getElementById(id);
const nav = document.querySelectorAll("nav button");
const labels = {
  success: "成功",
  failed: "失败",
  timeout: "超时",
  pending: "待确认",
  unknown: "未知",
  partial: "部分完成",
  empty: "空结果",
  rejected: "拒绝",
  cancelled: "取消",
  wallet: "钱包",
  market: "市场",
};
const kinds = { aggregate: "质量", flow: "流程", view: "页面" };
const times = {
  lt250ms: "<250ms",
  lt1s: "<1s",
  lt3s: "<3s",
  lt10s: "<10s",
  lt30s: "<30s",
  longer: "≥30s",
};
const actions = {
  import: "接收报告",
  pause: "暂停接收",
  resume: "恢复接收",
  clear: "清空汇总",
  request_clear: "申请清空汇总",
};
const fmt = (n) => n.toLocaleString("zh-CN");
const pct = (n, total) => (total ? ((100 * n) / total).toFixed(1) + "%" : "—");
const sum = (rows) => rows.reduce((s, r) => s + r[4], 0);
const failed = (rows) =>
  sum(rows.filter((r) => ["failed", "timeout"].includes(r[2])));
const rate = (rows) =>
  pct(
    sum(rows.filter((r) => r[2] === "success")),
    sum(rows.filter((r) => r[3] !== "none")),
  );
let token = sessionStorage.getItem("n42") || "",
  data,
  page = "overview",
  selected = [],
  serial = 0;

function notice(message = "") {
  $("notice").textContent = message;
  $("notice").hidden = !message;
}
function logout() {
  serial++;
  token = "";
  sessionStorage.removeItem("n42");
  location.replace("/");
}
async function api(path, body) {
  const response = await fetch("/api/" + path, {
    method: body === undefined ? "GET" : "POST",
    headers: {
      Authorization: "Bearer " + token,
      "Content-Type": "application/json",
    },
    body,
  });
  if (!response.ok) {
    if (response.status === 401) {
      sessionStorage.removeItem("n42");
      $("login").hidden = false;
      $("app").hidden = true;
      $("detail").close();
    }
    const error = new Error(
      {
        401: "登录失效，请重新登录",
        403: "无操作权限",
        409: "导入已暂停",
        400: "报告格式或数据不符合要求",
      }[response.status] || "请求未完成",
    );
    error.status = response.status;
    throw error;
  }
  return response.json();
}
async function load(demo = false) {
  const current = ++serial;
  notice();
  const next = await api("dashboard" + (demo ? "?demo=1" : ""));
  if (current !== serial) return;
  data = next;
  sessionStorage.setItem("n42", token);
  $("login").hidden = true;
  $("app").hidden = false;
  const source = data.collector ? "接收服务" : "本机报告";
  $("demo").textContent = demo ? "返回" + source : "查看演示";
  $("manual").hidden = data.collector;
  $("mode").textContent = source;
  $("source").textContent =
    (demo ? "演示数据" : source) + " · " + data.today + " UTC";
  $("source").className = demo ? "demo" : "";
  $("role").textContent = data.admin ? "管理员" : "只读";
  const manage = data.admin && !demo;
  if (data.operator) $("role").textContent += " · " + data.operator;
  const legacy = data.operator?.startsWith("legacy-");
  const waiting = data.approval && data.approval.operator === data.operator;
  $("clear").disabled = !!(legacy || waiting);
  $("clear").textContent = legacy ? "共享账号不可清空"
    : waiting ? "等待另一位管理员确认"
    : data.approval ? "复核 " + data.approval.operator + " 的清空申请"
    : data.operator ? "申请清空汇总" : "清空汇总";
  for (const button of nav) {
    button.hidden =
      (demo && button.dataset.page === "services") ||
      (!manage && ["manage", "audit"].includes(button.dataset.page));
    if (button.hidden && page === button.dataset.page) page = "overview";
  }
  $("state").textContent = data.enabled ? "接收中" : "暂停中";
  $("pause").textContent = data.enabled ? "暂停接收" : "恢复接收";
  $("upload").disabled = $("files").disabled = !data.enabled;
  $("log").replaceChildren();
  for (const [stamp, action, actor] of data.audit || []) {
    const row = $("log").insertRow();
    row.insertCell().textContent = stamp.slice(0, 19);
    row.insertCell().textContent = actions[action];
    row.insertCell().textContent = actor || "—";
  }
  if (!$("log").rows.length)
    $("log").insertRow().insertCell().textContent = "暂无操作";
  render();
}
function bars(rows, index, dict) {
  const counts = {};
  for (const row of rows)
    counts[row[index]] = (counts[row[index]] || 0) + row[4];
  const total = sum(rows);
  return (
    Object.keys(dict)
      .filter((k) => counts[k])
      .map(
        (k) =>
          '<div class="bar"><span>' +
          dict[k] +
          '</span><progress aria-label="' +
          dict[k] +
          '" max="' +
          total +
          '" value="' +
          counts[k] +
          '"></progress><span>' +
          fmt(counts[k]) +
          "</span></div>",
      )
      .join("") || "<p>暂无可展示样本</p>"
  );
}
function trend(days, rows) {
  const totals = Object.fromEntries(days.map((d) => [d, 0]));
  for (const r of rows) totals[r[0]] += r[4];
  const max = Math.max(1, ...Object.values(totals));
  const width = 510 / days.length;
  const rects = days.map((d, i) => {
    const x = 48 + width * (i + 0.5),
      h = (140 * totals[d]) / max,
      w = Math.min(46, width * 0.75);
    const tick = i % Math.ceil(days.length / 7) === 0;
    return (
      '<rect fill="#00836b" rx="2" x="' +
      (x - w / 2) +
      '" y="' +
      (164 - h) +
      '" width="' +
      w +
      '" height="' +
      h +
      '"><title>' +
      d +
      " · " +
      fmt(totals[d]) +
      "</title></rect>" +
      (tick
        ? '<text x="' +
          x +
          '" y="186" text-anchor="middle">' +
          d.slice(5) +
          "</text>"
        : "")
    );
  });
  return (
    '<svg viewBox="0 0 580 196" role="img" aria-label="每日样本趋势"><text x="2" y="21">' +
    fmt(max) +
    '</text><path stroke="#dee6ee" d="M48 24H558 M48 94H558 M48 164H558"/>' +
    rects.join("") +
    "</svg>"
  );
}
function renderQuality() {
  const since = new Date(Date.parse(data.today) - 6 * 86400000).toISOString().slice(0, 10);
  const table = $("quality");
  table.replaceChildren();
  for (const [event, label] of Object.entries({
    chat_ai: "Chat AI", chat_translate: "翻译", chat_call: "通话接通",
    chat_voice_room: "语音房加入", live_play: "直播首帧", chat_login: "Chat 登录",
    auth_challenge: "身份验证", reward_redeem: "积分兑换",
    swap_quote: "Swap 报价", swap: "Swap 执行",
  })) {
    const rows = data.rows.filter(([day, key]) => key === event && day >= since && day <= data.today);
    const count = sum(rows);
    let rank = Math.ceil(count * 0.95);
    const bucket = count && Object.keys(times).find((key) => {
      rank -= sum(rows.filter((r) => r[3] === key));
      return rank <= 0;
    });
    const row = table.insertRow();
    row.dataset.metric = event;
    for (const value of [label, count ? fmt(count) : "—", rate(rows),
                         count ? fmt(failed(rows)) : "—", times[bucket] ?? "—"])
      row.insertCell().textContent = value;
  }
}
function renderServices() {
  const snapshot = data.services;
  const stamp = snapshot?.checked * 1000;
  const stale = Date.now() - stamp > 600000;
  $("checkTime").textContent = snapshot
    ? (stale ? "结果已过期 · " : "上次检查 · ") +
      new Date(stamp).toLocaleString("zh-CN")
    : snapshot === null ? "首次检查中，请稍后刷新" : "当前环境未启用公网检查";
  $("checks").replaceChildren();
  for (const [id, name, scope] of [
    ["ai", "Chat AI", "匿名请求应返回 401"],
    ["rtc", "音视频发现", "Matrix 发布约定的 LiveKit 地址"],
    ["rtc_auth", "LiveKit 授权", "空请求应返回 400 和 M_BAD_JSON，未测试通话"],
    ["community", "Chat 群积分", "匿名配置查询应返回 401，不触发签到"],
    ["loyalty", "钱包积分", "匿名任务查询应返回 401"],
    ["swap", "Swap 目录", "ETH 代币列表应有有效数据"],
    ["swap_auth", "Swap 登录", "匿名查询订单应返回 401，未发起交易"],
    ["social", "社交认证", "原生 Apple、Facebook 及网页三渠道配置，未测试登录"],
  ]) {
    const result = snapshot?.checks[id];
    const row = $("checks").insertRow();
    row.insertCell().textContent = name;
    const state = row.insertCell();
    state.textContent = !result ? "未检查" : stale ? "已过期" : result.ok ? "符合预期" : "异常";
    if (result && !stale) state.className = result.ok ? "pass" : "issue";
    row.insertCell().textContent = result?.status ?? "—";
    row.insertCell().textContent = scope;
  }
}
setInterval(() => {
  if (page === "services" && !$("app").hidden && !document.hidden)
    renderServices();
}, 30000);
function render() {
  for (const button of nav) {
    if (button.dataset.page === page) {
      button.setAttribute("aria-current", "page");
      $("title").textContent = button.textContent;
    } else button.removeAttribute("aria-current");
  }
  for (const id of ["overview", "audit", "manage", "services"])
    $(id).hidden = id !== page;
  if (page === "services") { renderQuality(); renderServices(); }
  $("analysis").hidden = !["overview", "events"].includes(page);
  if ($("analysis").hidden) return;
  const days = Array.from({ length: Number($("days").value) }, (_, i) =>
    new Date(Date.parse(data.today) - 86400000 * i).toISOString().slice(0, 10),
  ).reverse();
  const search = $("search").value.trim().toLowerCase();
  const items = Object.values(data.catalog).filter(
    (item) =>
      ["scope", "phase", "kind"].every(
        (k) => !$(k).value || item[k] === $(k).value,
      ) &&
      [item.event, item.owner, item.begin, item.end]
        .join(" ")
        .toLowerCase()
        .includes(search),
  );
  const groups = new Map(items.map((item) => [item.event, []]));
  selected = data.rows.filter((r) => r[0] >= days[0] && groups.has(r[1]));
  for (const row of selected) groups.get(row[1]).push(row);
  const observed = items.filter((item) => groups.get(item.event).length);
  const processed = selected.filter((r) => r[3] !== "none");
  const stats = [
    ["可见样本", fmt(sum(selected))],
    ["有样本事件", observed.length + " / " + items.length],
    ["成功占比 · 不含页面", rate(processed)],
    ["失败与超时", fmt(failed(processed))],
  ];
  $("stats").innerHTML = stats
    .map(
      ([k, v]) =>
        '<section class="card"><small>' +
        k +
        "</small><b>" +
        v +
        "</b></section>",
    )
    .join("");
  $("results").innerHTML = bars(processed, 2, labels);
  $("trend").innerHTML = selected.length
    ? trend(days, selected)
    : "<p>当前条件下暂无数据。可查看演示或调整筛选条件。</p>";
  $("count").textContent = items.length + " 项";
  $("csv").disabled = !selected.length;
  items.sort((a, b) => sum(groups.get(b.event)) - sum(groups.get(a.event)));
  // Only catalog constants and validated numeric summaries enter the table.
  $("rows").innerHTML =
    items
      .map(({ event, owner, phase, kind }) => {
        const rows = groups.get(event);
        return (
          '<tr><td><button data-event="' +
          event +
          '">' +
          event +
          "</button></td><td>" +
          owner +
          '</td><td><i class="' +
          phase +
          '">' +
          phase +
          "</i></td><td>" +
          kinds[kind] +
          "</td><td>" +
          (rows.length ? fmt(sum(rows)) : "—") +
          "</td><td>" +
          rate(rows) +
          "</td><td>" +
          (kind === "view" || !rows.length ? "—" : fmt(failed(rows))) +
          "</td></tr>"
        );
      })
      .join("") || "<tr><td>无匹配事件</td></tr>";
}
$("rows").onclick = (e) => {
  const event = e.target.dataset.event;
  if (!event) return;
  const item = data.catalog[event],
    rows = selected.filter((r) => r[1] === event);
  $("info").innerHTML =
    "<h2>" +
    event +
    "</h2><p></p><p></p><h2>" +
    (item.kind === "view" ? "页面" : "结果") +
    "</h2>" +
    bars(rows, 2, labels) +
    (item.kind === "view"
      ? ""
      : "<h2>耗时分桶 · 互斥</h2>" + bars(rows, 3, times));
  $("info").children[1].textContent = "开始 · " + item.begin;
  $("info").children[2].textContent = "结束 · " + item.end;
  $("detail").showModal();
};
$("csv").onclick = () => {
  const link = document.createElement("a");
  const file = [
    "day_utc,event,outcome_or_page,duration_bucket,count",
    ...selected.map((row) => row.join(",")),
  ];
  link.href = URL.createObjectURL(
    new Blob([file.join("\r\n")], { type: "text/csv" }),
  );
  link.download =
    "n42-" + (data.demo ? "demo" : "local") + "-" + data.today + ".csv";
  link.click();
  setTimeout(() => URL.revokeObjectURL(link.href), 1000);
};
function run(task) {
  notice();
  task().catch((error) => notice(error.message));
}
for (const button of nav)
  button.onclick = () => {
    page = button.dataset.page;
    render();
  };
$("analysis").oninput = render;
$("login").onsubmit = (e) => {
  e.preventDefault();
  token = $("token").value.trim();
  $("token").value = "";
  run(() => load());
};
$("logout").onclick = logout;
$("refresh").onclick = () => run(() => load(data.demo));
$("demo").onclick = () => run(() => load(!data.demo));
$("pause").onclick = () =>
  run(async () => {
    await api("collection", JSON.stringify({ enabled: !data.enabled }));
    await load();
  });
$("clear").onclick = () =>
  run(async () => {
    const applying = data.operator && !data.approval;
    if (!confirm(applying ? "申请清空汇总？另一位管理员须在 5 分钟内确认。"
      : "确认永久清空当前数据库所有汇总？旧报告仍会被去重。")) return;
    await api("clear", JSON.stringify({confirm:"CLEAR", request:data.approval?.request}));
    $("receipt").textContent = "";
    await load();
  });
$("upload").onclick = () =>
  run(async () => {
    const files = Array.from($("files").files);
    if (!files.length) return notice("请先选择报告");
    let accepted = 0,
      duplicate = 0,
      invalid = 0;
    $("app").inert = true;
    try {
      for (const file of files) {
        if (file.size > 262144 || !file.size) {
          invalid++;
          continue;
        }
        try {
          const result = await api("import", await file.text());
          if (result.accepted) accepted++;
          else duplicate++;
        } catch (error) {
          if (error.status !== 400) throw error;
          invalid++;
        }
      }
      await load();
    } finally {
      $("receipt").textContent =
        "已导入 " +
        accepted +
        " · 重复 " +
        duplicate +
        " · 无效 " +
        invalid +
        " · 未确认 " +
        (files.length - accepted - duplicate - invalid);
      $("files").value = "";
      $("app").inert = false;
    }
  });
if (location.hash) {
  token = location.hash.slice(1);
  history.replaceState(null, "", "/");
  run(async () => {
    token = (await api("session", "{}")).token;
    await load();
  });
} else if (token) run(() => load());
