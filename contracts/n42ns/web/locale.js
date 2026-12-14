'use strict';

function resolveLocale(input) {
  const tag = input.toLowerCase().replaceAll('_', '-');
  const base = tag.split('-')[0];
  return Object.hasOwn(messages, tag) ? tag : Object.hasOwn(messages, base) ? base : 'en';
}

function initialLocale() {
  const query = new URLSearchParams(location.search).get('lang');
  let saved;
  try { saved = localStorage.getItem('n42-locale'); } catch { /* private browsing */ }
  return resolveLocale(query || saved || navigator.language || 'en');
}

let copy, locale, years;
function translate(code) {
  copy = messages[code];
  locale = code === 'pt' ? 'pt-PT' : code;
  document.documentElement.lang = Intl.getCanonicalLocales(locale)[0];
  document.documentElement.dir = ['ar', 'ur'].includes(code) ? 'rtl' : 'ltr';
  document.title = copy.title + ' · N42 Names';
  for (const element of document.querySelectorAll('[data-copy]')) {
    element.textContent = copy[element.dataset.copy];
  }
  $('language').value = code;
  $('language').setAttribute('aria-label', copy.language);
  const oldTerm = $('term').value || '1';
  years = new Intl.NumberFormat(locale, { style:'unit', unit:'year', unitDisplay:'long' });
  $('term').replaceChildren();
  for (let i = 1; i <= 10; i++) $('term').add(new Option(years.format(i), i));
  $('term').value = oldTerm;
  $('term').setAttribute('aria-label', copy.yearly);
}

function setupLocale() {
  for (const [code, item] of Object.entries(messages)) {
    $('language').add(new Option(item.native, code));
  }
  translate(initialLocale());
  $('language').onchange = () => {
    const code = $('language').value;
    // Chinese is supported by this page only. Keep the main site's preference intact.
    try { if (code !== 'zh') localStorage.setItem('n42-locale', code); } catch { /* URL still works */ }
    const url = new URL(location.href);
    url.searchParams.set('lang', code);
    history.replaceState(null, '', url);
    const refresh = Boolean($('result').textContent);
    clear();
    translate(code);
    loadRates();
    if (refresh) run(search);
  };
}
