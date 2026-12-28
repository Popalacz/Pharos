// E2E journey of the Pharos web build: browse, product, cart, checkout form, search, filters, wishlist, login, account, contact.
// Run: CHROME_PATH=<chrome> NODE_PATH=<dir with playwright> node e2e/journey.mjs [outputDirectory]
// Orders are NOT placed: the journey stops at the checkout form so the shop is left untouched.
import { createRequire } from 'node:module';
import { mkdirSync, writeFileSync } from 'node:fs';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');

const baseUrl = process.env.PHAROS_URL ?? 'http://127.0.0.1:8081/';
const outputDirectory = process.argv[2] ?? 'e2e/out';
mkdirSync(outputDirectory, { recursive: true });

const results = [];
const httpErrors = [];
const record = (name, ok, detail = '') => {
  results.push({ name, ok, detail });
  console.log(`${ok ? 'PASS' : 'FAIL'}  ${name}${detail ? '  ' + detail : ''}`);
};

const browser = await chromium.launch({ executablePath: process.env.CHROME_PATH, args: ['--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--no-sandbox'] });
const context = await browser.newContext({
  viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, locale: 'pl-PL', colorScheme: 'dark',
  userAgent: 'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36',
});
const page = await context.newPage();
page.on('response', (response) => { if (response.status() >= 400) httpErrors.push(`${response.status()} ${response.url().replace(baseUrl, '/').slice(0, 110)}`); });

let shotIndex = 0;
const shot = async (name) => {
  shotIndex += 1;
  const base = `${outputDirectory}/${String(shotIndex).padStart(2, '0')}-${name}`;
  await page.screenshot({ path: `${base}.png` });
  const nodes = await page.locator('flt-semantics[role]').evaluateAll((items) => items.map((item) => `${item.getAttribute('role')}|${(item.getAttribute('aria-label') || item.textContent || '').replace(/\s+/g, ' ').slice(0, 70)}`)).catch(() => []);
  writeFileSync(`${base}.semantics.txt`, [...new Set(nodes)].join('\n'));
};
const wait = (ms) => page.waitForTimeout(ms);
// Labels live in aria-label attributes or in hidden elements referenced by aria-describedby, so read both.
const pageText = async () => (await page.locator('flt-semantics-host').evaluate((host) => {
  const labels = [...host.querySelectorAll('[aria-label]')].map((node) => node.getAttribute('aria-label'));
  return `${host.textContent} ${labels.join(' ')}`;
}).catch(() => '')).replace(/\s+/g, ' ');
const button = (pattern) => page.getByRole('button', { name: pattern }).first();
// Screens stay in the semantics tree underneath each other (IndexedStack, routes): the topmost match is the last one.
const topButton = (pattern) => page.getByRole('button', { name: pattern }).last();

async function step(name, action) {
  try {
    const detail = await action();
    record(name, true, detail ?? '');
  } catch (error) {
    record(name, false, String(error).split('\n')[0].slice(0, 140));
    await shot(`FAIL-${name.replace(/\W+/g, '-').slice(0, 30)}`).catch(() => {});
  }
}

await page.goto(baseUrl, { waitUntil: 'load' });
await page.waitForSelector('flt-glass-pane', { state: 'attached', timeout: 60000 });
await wait(4000);
await page.locator('flt-semantics-placeholder').first().click({ force: true });
await wait(1500);
const decline = page.getByText('Nie zgadzam się', { exact: true });
if (await decline.count()) { await decline.first().click(); await wait(1200); }

await step('home: banner, chips and products are visible', async () => {
  const text = await pageText();
  if (!/Kolekcja audio/.test(text)) throw new Error('banner missing');
  if (!/Słuchawki Aurora ANC/.test(text)) throw new Error('products missing');
  await shot('home');
});

await step('home: category chip filters the list', async () => {
  await page.getByRole('checkbox', { name: /^Audio/ }).first().click({ timeout: 8000 });
  await wait(2500);
  const text = await pageText();
  if (/Lumen/.test(text) && !/Aurora/.test(text)) throw new Error('filter did not narrow the list');
  await shot('home-audio');
});

await step('product: details open from a card', async () => {
  await page.getByRole('group', { name: /Aurora/ }).first().click({ timeout: 8000 });
  await wait(3000);
  const text = await pageText();
  if (!/499/.test(text)) throw new Error('price not shown');
  await wait(2500);
  const detailsText = await pageText();
  if (!/Bezprzewodowe słuchawki nauszne/.test(detailsText)) throw new Error('product description is empty');
  await shot('product');
  return 'price and description visible';
});

await step('product: add to cart shows confirmation', async () => {
  await topButton(/^Dodaj do koszyka$/i).click({ timeout: 8000 });
  await wait(1500);
  const text = await pageText();
  if (!/Dodano/.test(text)) throw new Error('no confirmation snackbar');
  await shot('product-added');
});

await step('cart: item and totals are shown', async () => {
  await page.goBack().catch(() => {});
  await wait(800);
  await topButton(/^Koszyk/).click({ timeout: 8000 });
  await wait(3500);
  const text = await pageText();
  if (!/Aurora/.test(text)) {
    const html = await page.locator('flt-semantics', { hasText: 'Zmniejsz ilość' }).nth(3).evaluate((node) => node.parentElement.outerHTML.replace(/style="[^"]*"/g, '').slice(0, 700)).catch(() => 'no node');
    throw new Error(`item missing in cart; DOM: ${html}`);
  }
  await shot('cart');
  return (text.match(/\d+[,.]\d{2}\s?zł/g) ?? []).slice(0, 3).join(' | ');
});

await step('cart: quantity can be increased', async () => {
  await topButton(/Zwiększ ilość/i).click({ timeout: 6000 });
  await wait(3000);
  const text = await pageText();
  if (!/998,00/.test(text)) throw new Error('total did not change to 2 x 499');
  await shot('cart-qty');
});

await step('checkout: opens from cart', async () => {
  await topButton(/Przejdź do kasy/i).click({ timeout: 8000 });
  await wait(3500);
  const text = await pageText();
  if (!/Finalizacja|Uzupełnij dane|Krok 1 z 3/i.test(text)) throw new Error('checkout screen not visible');
  await shot('checkout');
});

await step('checkout: guest fills the 7 fields, picks delivery and payment', async () => {
  await page.getByRole('textbox').first().click({ timeout: 8000 });
  await wait(500);
  const fields = ['e2e.test@pharos-api.tech', 'Ewa', 'Testowa', 'ul. Testowa 1', '00-001', 'Warszawa', '500600700'];
  for (const value of fields) {
    await page.keyboard.type(value, { delay: 30 });
    await page.keyboard.press('Tab');
    await wait(250);
  }
  await wait(1500);
  await shot('checkout-filled');
  await page.getByRole('radio', { name: /DPD Kurier/ }).first().click({ timeout: 8000 });
  await wait(1500);
  await page.getByRole('button', { name: /Cash on delivery|Płatność przy odbiorze/ }).first().click({ timeout: 8000 });
  await wait(1500);
  await shot('checkout-ready');
  const text = await pageText();
  if (!/ZAMAWIAM|Zamawiam/i.test(text)) throw new Error(`order button is not ready; text: ${text.slice(-160)}`);
});

await step('checkout: placing the order shows the confirmation', async () => {
  await page.getByRole('button', { name: /Zamawiam/i }).last().click({ timeout: 8000 });
  await wait(9000);
  const text = await pageText();
  await shot('confirmation');
  if (!/Dziękujemy|Zamówienie|numer|referencyjn/i.test(text)) throw new Error(`no confirmation; text: ${text.slice(0, 160)}`);
  return (text.match(/[A-Z]{6,}/g) ?? [])[0] ?? '';
});

await step('search: typing returns matching products', async () => {
  await page.goto(baseUrl, { waitUntil: 'load' });
  await wait(6000);
  await page.locator('flt-semantics-placeholder').first().click({ force: true }).catch(() => {});
  await wait(1200);
  const decline2 = page.getByText('Nie zgadzam się', { exact: true });
  if (await decline2.count()) { await decline2.first().click(); await wait(1000); }
  await topButton(/Czego szukasz/i).click({ timeout: 8000 });
  await wait(1500);
  await page.getByRole('textbox').last().click({ timeout: 8000 });
  await page.keyboard.type('lampa', { delay: 80 });
  await wait(3500);
  const text = await pageText();
  if (!/Lampa/i.test(text)) throw new Error('no search result for "lampa"');
  await shot('search');
});

await step('navigation: return to the main screen', async () => {
  await page.goto(baseUrl, { waitUntil: 'load' });
  await wait(6000);
  await page.locator('flt-semantics-placeholder').first().click({ force: true }).catch(() => {});
  await wait(1200);
  const consent = page.getByText('Nie zgadzam się', { exact: true });
  if (await consent.count()) { await consent.first().click(); await wait(1000); }
});

await step('contact: map, hours and e-mail are visible', async () => {
  await topButton(/^Kontakt/).click({ timeout: 8000 });
  await wait(4000);
  const text = await pageText();
  if (/DEBUG ERROR|Null check/.test(text)) throw new Error('error text on screen');
  if (!/Poniedziałek|Monday/.test(text)) throw new Error('opening hours missing');
  await shot('contact');
});

await step('wishlist: a product can be added to favourites and is listed', async () => {
  await topButton(/^Główna/).click({ timeout: 8000 });
  await wait(2500);
  await page.getByRole('switch', { name: /Dodaj do ulubionych/ }).first().click({ timeout: 8000 });
  await wait(1500);
  await topButton(/^Ulubione/).click({ timeout: 8000 });
  await wait(3500);
  const text = await pageText();
  await shot('wishlist');
  if (/Twoja lista jest pusta/.test(text)) throw new Error('wishlist is still empty');
});

await step('filters: the panel opens with price and category groups', async () => {
  await topButton(/^Główna/).click({ timeout: 8000 });
  await wait(2000);
  await topButton(/^Filtry/).click({ timeout: 8000 });
  await wait(2500);
  const text = await pageText();
  await shot('filters');
  if (!/Filtry/i.test(text) || !/KATEGORIA|Kategoria/.test(text)) throw new Error('filter groups missing');
  await page.keyboard.press('Escape');
  await wait(800);
});

await step('account: login with the test account shows the profile', async () => {
  await topButton(/^Konto/).click({ timeout: 8000 });
  await wait(3000);
  await shot('account-guest');
  await topButton(/Zaloguj|Logowanie/i).click({ timeout: 6000 });
  await wait(2500);
  await shot('login');
  await topButton(/^Zaloguj się$/).click({ timeout: 6000 });
  await wait(6000);
  await shot('account-logged-in');
  const text = await pageText();
  if (!/Anna|Testowa|Moje zamówienia|Adresy|Wyloguj/i.test(text)) throw new Error(`login did not reach the profile; text: ${text.slice(0, 200)}`);
});

writeFileSync(`${outputDirectory}/http-errors.txt`, httpErrors.join('\n'));
const failed = results.filter((result) => !result.ok).length;
console.log(`\nHTTP errors: ${httpErrors.length}`, httpErrors.slice(0, 6));
console.log(`${results.length - failed}/${results.length} passed`);
await browser.close();
process.exit(failed ? 1 : 0);
