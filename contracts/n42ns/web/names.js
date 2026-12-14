'use strict';
const registry = '0x54aFbbb54af01d7F3BbFB8Ed893B6cC651877d28';
const runtime = '0x35ce32fbff5e77572794f76ce7b6300bea43fb5918fd5f82ba4b1c9f3f520e85';
const $ = id => document.getElementById(id);
const show = text => { $('status').textContent = text; };
const rpc = new ethers.JsonRpcProvider('https://rpc.n42.world', 94, {batchMaxCount: 1, cacheTimeout: -1});
const abi = fetch('registry.json').then(r => r.json()).then(data => new ethers.Interface(data));
const wait = ms => new Promise(resolve => setTimeout(resolve, ms));
const coin = amount => ethers.formatEther(amount).replace(/\.0$/, '') + ' N';
const date = seconds => new Date(Number(seconds) * 1000).toLocaleString();
const request = (method, params = []) => window.ethereum.request({method, params});
$('contract').textContent = registry;
for (let i = 1; i <= 10; i++) $('term').add(new Option(i + ' 年', i));

async function verify() {
  if (window.self !== window.top || BigInt(await rpc.send('eth_chainId', [])) !== 94n ||
      ethers.keccak256(await rpc.getCode(registry)) !== runtime) {
    throw Error('无法核实主网注册表，请停止操作。');
  }
}
async function read(method, ...args) {
  const codec = await abi;
  const data = codec.encodeFunctionData(method, args);
  const result = await rpc.call({to: registry, data});
  const decoded = codec.decodeFunctionResult(method, result);
  return decoded.length === 1 ? decoded[0] : decoded;
}
async function rates() {
  await verify();
  const base = await read('baseFee');
  $('rates').textContent = '每年 · 5 位及以上 ' + coin(base) + ' / 4 位 ' + coin(base * 32n) + ' / 3 位 ' + coin(base * 128n) + '。注册与续费同价，Gas 另计。';
}
rates().catch(() => { $('rates').textContent = '暂时无法读取主网年费，请刷新。'; });

async function account() {
  if (!window.ethereum) throw Error('请在支持 N42 的钱包浏览器中打开此页面。');
  const [from] = await request('eth_requestAccounts');
  if (BigInt(await request('eth_chainId')) !== 94n) throw Error('请先切换到 N42 主网（94）。');
  return ethers.getAddress(from);
}
async function send(from, method, args, value = 0n) {
  await verify();
  const data = (await abi).encodeFunctionData(method, args);
  if (BigInt(await request('eth_chainId')) !== 94n ||
      ethers.getAddress((await request('eth_accounts'))[0]) !== from) throw Error('网络或账户已切换，请重新查询。');
  return request('eth_sendTransaction', [{from, to:registry, chainId:'0x5e', data, value:ethers.toQuantity(value)}]);
}
async function confirmed(hash, onFailure) {
  show('等待主网确认 · ' + hash);
  for (let i = 0; i < 40; i++) {
    const receipt = await rpc.getTransactionReceipt(hash);
    if (receipt) {
      if (receipt.status !== 1) {
        onFailure?.();
        throw Error('交易失败，请重新查询。' + hash);
      }
      return receipt;
    }
    await wait(3000);
  }
  throw Error('交易状态待确认，请先在钱包核对，勿重复提交。' + hash);
}

function clear() {
  $('actions').replaceChildren();
  $('result').textContent = '';
  show('');
}
$('name').oninput = $('term').onchange = clear;
function busy(locked) {
  document.querySelectorAll('button,select,input').forEach(el => { el.disabled = locked; });
}
async function run(fn) {
  busy(true);
  show('正在核对主网…');
  try { await fn(); }
  catch (e) {
    show(e.code === 4001 ? '已取消签名。' : e.code ? '请求未完成，如已签名请先核对钱包交易记录。' : e.message);
  } finally { busy(false); }
}
function action(text, fn) {
  const button = document.createElement('button');
  button.textContent = text;
  button.onclick = () => run(fn);
  $('actions').append(button);
}
async function search() {
  clear();
  const raw = $('name').value.trim();
  if (/[^a-zA-Z0-9.-]/.test(raw)) throw Error('仅支持英文字母、数字和连字符。');
  const label = raw.toLowerCase().replace(/\.n42$/, '');
  if (!/^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]$/.test(label) || label.includes('--')) throw Error('请检查域名格式。');
  $('name').value = label;
  const term = Number($('term').value);
  await verify();
  const [price, free, [owner, end], recipient] = await Promise.all([
    read('quote',label,term), read('available',label), read('leases',label), read('resolve',label)
  ]);
  const active = recipient !== ethers.ZeroAddress;
  const title = label + '.n42';
  $('result').textContent = title + (free ? ' · 可注册' : active ? ' · 已注册' : ' · 续费保护期') +
    (free ? '' : '\n持有人 ' + owner + '\n到期时间 ' + date(end)) +
    '\n' + term + ' 年 · ' + coin(price) + ' + Gas';
  if (!free) {
    action('续费 ' + coin(price), async () => {
      const from = await account();
      if (from !== owner) throw Error('请使用当前持有人账户续费。');
      const [holder, expiry] = await read('leases',label);
      if (holder !== from || expiry !== end) throw Error('到期时间已更新，请重新查询。');
      // A renewal can succeed more than once. Bind retries to the original expiry,
      // including after a page reload or a change to the requested term.
      const key = [registry,from,label,'renew',end].join(':');
      let hash = localStorage.getItem(key);
      if (hash === 'pending') {
        if (!window.confirm('上次续费未返回交易编号。请先核对钱包，确认没有待处理或成功交易后再解除锁定。')) return;
        localStorage.removeItem(key);
        throw Error('已解除锁定，请重新查询到期时间。');
      }
      if (!hash) {
        localStorage.setItem(key, 'pending');
        try {
          hash = await send(from,'renew',[label,term],price);
          localStorage.setItem(key, hash);
        } catch (e) {
          if (e.code === 4001) localStorage.removeItem(key);
          throw e;
        }
      }
      await confirmed(hash, () => localStorage.removeItem(key));
      const [newHolder, newExpiry] = await read('leases',label);
      if (newHolder !== from || newExpiry <= end) throw Error('请核对链上持有人和到期时间。');
      localStorage.removeItem(key);
      await search();
      show('续费已确认。');
    });
    if (active) action('设置为我的主域名', async () => {
      const from = await account();
      if (from !== owner) throw Error('只有持有人可以设置主域名。');
      await confirmed(await send(from,'setPrimary',[label]));
      if (await read('primary',from) !== label) throw Error('请重新查询主域名。');
      show('已设置主域名 · ' + title);
    });
    return;
  }
  action('开始或继续注册', async () => {
    const from = await account();
    const key = [registry,from,label].join(':');
    let record = JSON.parse(localStorage.getItem(key));
    if (!record) {
      const salt = ethers.hexlify(ethers.randomBytes(32));
      const digest = ethers.keccak256(ethers.AbiCoder.defaultAbiCoder().encode(
        ['uint256','address','string','address','bytes32'],[94,registry,label,from,salt]));
      localStorage.setItem(key,JSON.stringify({salt}));
      record = {salt};
      try {
        record.hash = await send(from,'commit',[digest]);
        localStorage.setItem(key,JSON.stringify(record));
      } catch (e) {
        localStorage.removeItem(key);
        throw e;
      }
    }
    if (!record.hash) {
      localStorage.removeItem(key);
      throw Error('之前的承诺缺少交易记录，请核对钱包后重新提交。');
    }
    const receipt = await confirmed(record.hash, () => localStorage.removeItem(key));
    const ready = (await rpc.getBlock(receipt.blockNumber)).timestamp + 60;
    const now = (await rpc.getBlock('latest')).timestamp;
    if (now >= ready + 86400) {
      localStorage.removeItem(key);
      throw Error('承诺已过期，请重新开始。');
    }
    if (now < ready) {
      show('承诺已确认。请在 ' + date(ready) + ' 后再次点击继续注册。');
      return;
    }
    if (!await read('available',label) || await read('quote',label,term) !== price) throw Error('域名状态或价格已变化，请重新查询。');
    $('actions').replaceChildren();
    show('请核对域名、账户和费用。注册截止 ' + date(ready + 86400));
    action('注册 ' + title + ' · ' + coin(price), async () => {
      if (!record.registration) {
        record.registration = await send(from,'register',[label,record.salt,term],price);
        localStorage.setItem(key,JSON.stringify(record));
      }
      await confirmed(record.registration, () => {
        delete record.registration;
        localStorage.setItem(key,JSON.stringify(record));
      });
      if (await read('resolve',label) !== from) throw Error('请重新核对持有人。');
      localStorage.removeItem(key);
      await search();
      show('注册成功 · ' + title);
    });
  });
}
document.querySelector('form').onsubmit = event => { event.preventDefault(); run(search); };
