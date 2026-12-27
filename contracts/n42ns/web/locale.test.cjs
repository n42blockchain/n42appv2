const test = require('node:test');
const assert = require('node:assert/strict');
const vm = require('node:vm');
const fs = require('node:fs');
const load = name => fs.readFileSync(__dirname + '/' + name, 'utf8');

test('site languages have complete registrar messages and correct fallback', () => {
  const {messages, resolveLocale} = vm.runInNewContext(load('languages.js') + '\n' +
    load('locale.js') + '\n({messages, resolveLocale})');
  assert.equal(Object.keys(messages).join(' '),
    'ar bn cs de en es fr hi id it ja ko mr pl pt pt-br ru sw ta te tr uk ur vi zh');
  for (const [code, copy] of Object.entries(messages)) {
    assert.deepEqual(Object.keys(copy), Object.keys(messages.en));
    assert(Object.values(copy).every(value => value.trim()));
    assert(copy.instructions.includes('60') && copy.instructions.includes('24'));
    assert(copy.expiry.includes('90'));
    assert.equal(resolveLocale(code.toUpperCase()), code);
  }
  assert.equal(resolveLocale('pt-BR'), 'pt-br');
  assert.equal(resolveLocale('pt-PT'), 'pt');
  assert.equal(resolveLocale('ar_EG'), 'ar');
  assert.equal(resolveLocale('unknown'), 'en');
  assert.equal(resolveLocale('constructor'), 'en');
});

test('search and annual fees have English text before scripts run', () => {
  const en = vm.runInNewContext(load('languages.js') + '\nmessages.en');
  const html = load('index.html');
  assert.equal(html.match(/<button id="search" data-copy="search">([^<]*)<\/button>/)?.[1], en.search);
  assert.equal(html.match(/<h2 data-copy="yearly">([^<]*)<\/h2>/)?.[1], en.yearly);
});
