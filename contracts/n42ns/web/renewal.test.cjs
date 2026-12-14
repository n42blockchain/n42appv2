const test = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');

test('reload after an uncertain renewal checks the original hash instead of paying twice', async () => {
  const values = new Map();
  const storage = {
    getItem: key => values.get(key) ?? null,
    setItem: (key, value) => values.set(key, value),
    removeItem: key => values.delete(key),
  };
  let sends = 0;
  let expiry = 123n;
  const seen = [];
  const address = '0x1234';
  async function click() {
    const node = {value: '1', add() {}, replaceChildren() {}, append(b) {this.buttons.push(b)}, buttons: []};
    const context = vm.createContext({
      localStorage: storage, Option: class {}, fetch: async () => ({json: () => []}),
      document: {documentElement: {dir:'ltr'}, getElementById: id => id === 'name' ? {value:'alice'} : node,
        createElement: () => ({}), querySelector: () => node, querySelectorAll: () => []},
      ethers: {JsonRpcProvider: class {}, Interface: class {}, formatEther: () => '4.0'},
    });
    const code = fs.readFileSync(__dirname + '/names.js','utf8');
    vm.runInContext(fs.readFileSync(__dirname + '/languages.js','utf8'), context);
    vm.runInContext("const copy=messages.en, locale='en', years=new Intl.NumberFormat(locale); function setupLocale(){}", context);
    vm.runInContext(code.replace('rates().catch', 'Promise.resolve().catch'), context);
    Object.assign(context, {
      verify: async () => {}, account: async () => address,
      read: async method => ({available:false, quote:4n, leases:[address,expiry], resolve:address})[method],
      send: async () => 'hash' + (++sends),
      confirmed: async hash => {
        seen.push(hash);
        if (seen.length === 1) throw Error('timeout');
        expiry += 31536000n;
      }
    });
    await context.search();
    await node.buttons[0].onclick();
  }
  await click();
  await click();
  assert.equal(sends, 1);
  assert.deepEqual(seen, ['hash1','hash1']);
});
