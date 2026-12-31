const { chromium } = require("playwright");
const { spawn } = require("child_process"),
  crypto = require("crypto"),
  assert = require("assert");
const key = () => crypto.randomBytes(32).toString("hex"),
  a = key(),
  v = key(),
  dir = process.env.N42_SCREENSHOTS;
const fs = require("node:fs");
const tmp = fs.mkdtempSync(require("node:os").tmpdir() + "/n42-web-");
const proc = spawn(
  "python3",
  [
    "-B",
    "backend/analytics/server.py",
    "--port",
    "0",
    "--db",
    tmp + "/test.sqlite",
  ],
  {
    env: {
      ...process.env,
      N42_ANALYTICS_ADMIN_TOKEN: a,
      N42_ANALYTICS_VIEW_TOKEN: v,
    },
  },
);
proc.stderr.pipe(process.stderr);
proc.once("exit", (code) => {
  fs.rmSync(tmp, { recursive: true, force: true });
  if (code) process.exitCode = 1;
});
proc.stdout.once("data", async (line) => {
  let browser;
  try {
    browser = await chromium.launch({ headless: true });
    const p = await browser.newPage({ viewport: { width: 1400, height: 940 } }),
      errors = [];
    p.setDefaultTimeout(5000);
    p.on("pageerror", (e) => errors.push(e.message));
    p.on("response", (r) => {
      if (!r.ok() && !(r.status() === 400 && r.url().endsWith("/api/import")))
        errors.push(r.status());
    });
    const login = async (t) => {
      await p.fill("#token", t);
      await p.click("#login button");
      await p.waitForSelector("#app");
    };
    await p.goto(String(line).trim());
    await login(a);
    await p.click("[data-page=services]");
    await p.waitForSelector('#checkTime:has-text("未启用")');
    let age = 0;
    await p.route("**/api/dashboard", async (route) => {
      const response = await route.fetch();
      const json = await response.json();
      const past = new Date(Date.parse(json.today) - 7 * 86400000).toISOString().slice(0,10);
      json.rows = [
        [json.today, "chat_call", "success", "lt1s", 18],
        [json.today, "chat_call", "timeout", "longer", 2],
        [past, "chat_call", "failed", "lt3s", 20],
      ];
      json.services = {
        checked: Math.floor(Date.now() / 1000) - age,
        checks: {
          ai: { status: 401, ok: true },
          rtc: { status: 200, ok: true },
          rtc_auth: { status: 400, ok: true },
          community: { status: 401, ok: true },
          swap_auth: { status: 401, ok: true },
          social: { status: 200, ok: true },
          swap: { status: 404, ok: false },
          loyalty: { status: "TimeoutError", ok: false },
        },
      };
      await route.fulfill({ response, json });
    });
    await p.click("#refresh");
    await p.waitForSelector('#checks:has-text("TimeoutError")');
    assert.equal(await p.locator("#checks tr").count(), 8);
    assert.equal(await p.locator("#checks .issue").count(), 2);
    assert.equal(await p.locator("#checks .pass").count(), 6);
    assert.equal(await p.locator("#quality tr").count(), 10);
    const call = await p.locator("#quality [data-metric=chat_call] td").allTextContents();
    assert.deepEqual(call.slice(1), ["20", "90.0%", "2", "≥30s"]);
    assert.equal(await p.locator("#quality [data-metric=chat_ai] td").last().textContent(), "—");
    age = 601;
    await p.click("#refresh");
    await p.waitForSelector('#checkTime:has-text("结果已过期")');
    assert.equal(await p.locator("#checks .pass").count(), 0);
    await p.unroute("**/api/dashboard");
    await p.click("#demo");
    await p.waitForSelector("#source.demo");
    assert(!(await p.locator("[data-page=services]").isVisible()));
    if (dir) await p.screenshot({ path: dir + "/desktop.png" });
    assert.equal(await p.locator("#rows tr").count(), 83);
    await p.selectOption("#scope", "chat");
    assert.equal(await p.locator("#rows tr").count(), 29);
    await p.fill("#search", "chat_sync");
    await p.click("#rows button");
    await p.waitForSelector("#detail");
    await p.keyboard.press("Escape");
    const dl = p.waitForEvent("download");
    await p.click("#csv");
    assert.match((await dl).suggestedFilename(), /demo/);
    await p.fill("#search", "");
    await p.selectOption("#scope", "");
    await p.setViewportSize({ width: 390, height: 844 });
    if (dir) await p.screenshot({ path: dir + "/mobile.png" });
    assert(await p.evaluate(() => document.documentElement.scrollWidth <= 390));
    await p.click("#demo");
    await p.click("[data-page=manage]");
    const report = {
      schema: 1,
      id: key().slice(0, 32),
      day: new Date().toISOString().slice(0, 10),
      scope: "wallet",
      rows: [
        ["tx_submit", "pending", "lt250ms", 1],
        ["surface_view", "market", "none", 1],
      ],
    };
    const file = (r) => ({
      name: "report.json",
      mimeType: "application/json",
      buffer: Buffer.from(JSON.stringify(r)),
    });
    await p.setInputFiles("#files", [
      file(report),
      file(report),
      file({ ...report, extra: 1 }),
    ]);
    await p.click("#upload");
    await p.waitForSelector('#receipt:has-text("已导入 1 · 重复 1 · 无效 1")');
    await p.click("#pause");
    await p.waitForSelector("#upload:disabled");
    await p.click("#pause");
    await p.waitForSelector("#upload:enabled");
    await p.click("[data-page=audit]");
    assert.equal(await p.locator("#log tr").count(), 3);
    await p.click("[data-page=manage]");
    p.on("dialog", (d) => d.accept());
    await p.click("#clear");
    await p.waitForSelector('#log:has-text("清空汇总")', { state: "attached" });
    await p.click("#logout");
    await login(v);
    assert(!(await p.locator("[data-page=manage]").isVisible()));
    await p.click("[data-page=services]");
    await p.waitForSelector("#checks");
    assert(await p.evaluate(() => document.documentElement.scrollWidth <= 390));
    assert.deepEqual(errors, []);
    console.log("Browser tests passed");
  } catch (e) {
    console.error(e);
    process.exitCode = 1;
  } finally {
    if (browser) await browser.close();
    proc.kill();
  }
});
