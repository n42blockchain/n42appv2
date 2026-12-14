'use strict';
const registry = '0x54aFbbb54af01d7F3BbFB8Ed893B6cC651877d28';
const runtime = '0x35ce32fbff5e77572794f76ce7b6300bea43fb5918fd5f82ba4b1c9f3f520e85';
const $ = id => document.getElementById(id);
const show = text => { $('status').textContent = text; };
const rpc = new ethers.JsonRpcProvider('https://rpc.n42.world', 94, {batchMaxCount: 1, cacheTimeout: -1});
const abi = fetch('registry.json').then(r => r.json()).then(data => new ethers.Interface(data));
const wait = ms => new Promise(resolve => setTimeout(resolve, ms));
// Isolate addresses, names and exact on-chain amounts in right-to-left text.
const ltr = value => document.documentElement.dir === 'rtl' ? '\u2066' + value + '\u2069' : value;
const coin = amount => ethers.formatEther(amount).replace(/\.0$/, '') + ' N';
class DisplayError extends Error {}
const date = seconds => new Date(Number(seconds) * 1000).toLocaleString(locale);
const request = (method, params = []) => window.ethereum.request({method, params});
$('contract').textContent = registry;
setupLocale();

async function verify() {
  if (window.self !== window.top || BigInt(await rpc.send('eth_chainId', [])) !== 94n ||
      ethers.keccak256(await rpc.getCode(registry)) !== runtime) {
    throw new DisplayError(copy.verify);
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
  $('rates').textContent = ['5+ · ' + coin(base), '4 · ' + coin(base * 32n), '3 · ' + coin(base * 128n)].map(ltr).join('   /   ');
}
function loadRates() {
  rates().catch(() => { $('rates').textContent = copy.verify; });
}
loadRates();

async function account() {
  if (!window.ethereum) throw new DisplayError(copy.wallet);
  const [from] = await request('eth_requestAccounts');
  if (BigInt(await request('eth_chainId')) !== 94n) throw new DisplayError(copy.network);
  return ethers.getAddress(from);
}
async function send(from, method, args, value = 0n) {
  await verify();
  const data = (await abi).encodeFunctionData(method, args);
  if (BigInt(await request('eth_chainId')) !== 94n ||
      ethers.getAddress((await request('eth_accounts'))[0]) !== from) throw new DisplayError(copy.changed);
  return request('eth_sendTransaction', [{from, to:registry, chainId:'0x5e', data, value:ethers.toQuantity(value)}]);
}
async function confirmed(hash, onFailure) {
  show(copy.waiting + ' · ' + ltr(hash));
  for (let i = 0; i < 40; i++) {
    const receipt = await rpc.getTransactionReceipt(hash);
    if (receipt) {
      if (receipt.status !== 1) {
        onFailure?.();
        throw new DisplayError(copy.failed + ' ' + ltr(hash));
      }
      return receipt;
    }
    await wait(3000);
  }
  throw new DisplayError(copy.pending + ' ' + ltr(hash));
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
  show(copy.loading);
  try { await fn(); }
  catch (e) {
    show(e.code === 4001 ? copy.cancelled : e instanceof DisplayError ? e.message : fn === search ? copy.verify : copy.pending);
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
  if (/[^a-zA-Z0-9.-]/.test(raw)) throw new DisplayError(copy.rules);
  const label = raw.toLowerCase().replace(/\.n42$/, '');
  if (!/^[a-z0-9][a-z0-9-]{1,30}[a-z0-9]$/.test(label) || label.includes('--')) throw new DisplayError(copy.rules);
  $('name').value = label;
  const term = Number($('term').value);
  await verify();
  const [price, free, [owner, end], recipient] = await Promise.all([
    read('quote',label,term), read('available',label), read('leases',label), read('resolve',label)
  ]);
  const active = recipient !== ethers.ZeroAddress;
  const title = label + '.n42';
  $('result').textContent = ltr(title) + ' · ' + (free ? copy.available : active ? copy.taken : copy.grace) +
    (free ? '' : '\n' + copy.owner + ' ' + ltr(owner) + '\n' + copy.until + ' ' + date(end)) +
    '\n' + years.format(term) + ' · ' + ltr(coin(price) + ' + Gas');
  if (!free) {
    action(copy.renew + ' ' + ltr(coin(price)), async () => {
      const from = await account();
      if (from !== owner) throw new DisplayError(copy.ownerOnly);
      const [holder, expiry] = await read('leases',label);
      if (holder !== from || expiry !== end) throw new DisplayError(copy.changed);
      // A renewal can succeed more than once. Bind retries to the original expiry,
      // including after a page reload or a change to the requested term.
      const key = [registry,from,label,'renew',end].join(':');
      let hash = localStorage.getItem(key);
      if (hash === 'pending') {
        if (!window.confirm(copy.unlock)) return;
        localStorage.removeItem(key);
        throw new DisplayError(copy.changed);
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
      if (newHolder !== from || newExpiry <= end) throw new DisplayError(copy.changed);
      localStorage.removeItem(key);
      await search();
      show(copy.renewed);
    });
    if (active) action(copy.primary, async () => {
      const from = await account();
      if (from !== owner) throw new DisplayError(copy.ownerOnly);
      await confirmed(await send(from,'setPrimary',[label]));
      if (await read('primary',from) !== label) throw new DisplayError(copy.changed);
      show(copy.primaryDone + ' · ' + ltr(title));
    });
    return;
  }
  action(copy.start, async () => {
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
      throw new DisplayError(copy.pending);
    }
    const receipt = await confirmed(record.hash, () => localStorage.removeItem(key));
    const ready = (await rpc.getBlock(receipt.blockNumber)).timestamp + 60;
    const now = (await rpc.getBlock('latest')).timestamp;
    if (now >= ready + 86400) {
      localStorage.removeItem(key);
      throw new DisplayError(copy.expired);
    }
    if (now < ready) {
      show(copy.ready + ' · ' + date(ready));
      return;
    }
    if (!await read('available',label) || await read('quote',label,term) !== price) throw new DisplayError(copy.changed);
    $('actions').replaceChildren();
    show(copy.deadline + ' · ' + date(ready + 86400));
    action(copy.register + ' ' + ltr(title) + ' · ' + ltr(coin(price)), async () => {
      if (!record.registration) {
        record.registration = await send(from,'register',[label,record.salt,term],price);
        localStorage.setItem(key,JSON.stringify(record));
      }
      await confirmed(record.registration, () => {
        delete record.registration;
        localStorage.setItem(key,JSON.stringify(record));
      });
      if (await read('resolve',label) !== from) throw new DisplayError(copy.changed);
      localStorage.removeItem(key);
      await search();
      show(copy.success + ' · ' + ltr(title));
    });
  });
}
document.querySelector('form').onsubmit = event => { event.preventDefault(); run(search); };
