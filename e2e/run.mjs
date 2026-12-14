// E2E smoke test of the Pharos web build served by tool/live-proxy.py (http://127.0.0.1:8081).
// Run: NODE_PATH=<dir with playwright> node e2e/run.mjs [outputDirectory]
import { createRequire } from 'node:module';
import { mkdirSync } from 'node:fs';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');

const baseUrl = process.env.PHAROS_URL ?? 'http://127.0.0.1:8081/';
const outputDirectory = process.argv[2] ?? 'e2e/out';
mkdirSync(outputDirectory, { recursive: true });

const results = [];
const record = (name, ok, detail = '') => {
  results.push({ name, ok, detail });
  console.log(`${ok ? 'PASS' : 'FAIL'}  ${name}${detail ? '  ' + detail : ''}`);
};

const browser = await chromium.launch({ executablePath: process.env.CHROME_PATH, args: ['--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--no-sandbox'] });
const context = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2, locale: 'pl-PL', colorScheme: process.env.COLOR_SCHEME ?? 'dark',
  userAgent: 'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36' });
const page = await context.newPage();

const consoleErrors = [];
const failedRequests = [];
page.on('console', (message) => { if (message.type() === 'error') consoleErrors.push(message.text()); });
page.on('response', (response) => { if (response.status() >= 400) failedRequests.push(`${response.status()} ${response.url().replace(baseUrl, '/')}`); });

const shot = (name) => page.screenshot({ path: `${outputDirectory}/${name}.png` });
const bodyText = async () => (await page.locator('flt-semantics-host').innerText().catch(() => '')) ?? '';

await page.goto(baseUrl, { waitUntil: 'load' });
await page.waitForSelector('flt-glass-pane', { state: 'attached', timeout: 60000 });
await page.waitForTimeout(4000);

// Flutter web draws on a canvas; switching on accessibility exposes a DOM tree we can click.
const placeholder = page.locator('flt-semantics-placeholder');
if (await placeholder.count()) {
  await placeholder.first().click({ force: true });
  await page.waitForTimeout(1500);
}
record('app loads and accessibility tree is available', (await page.locator('flt-semantics').count()) > 0);

// The analytics consent dialog appears on first launch; decline it like a cautious user.
const decline = page.getByText('Nie zgadzam się', { exact: true });
if (await decline.count()) {
  await decline.first().click();
  await page.waitForTimeout(1500);
}
await shot('01-home');
require('node:fs').writeFileSync(`${outputDirectory}/semantics.txt`, (await page.locator('flt-semantics[aria-label], flt-semantics[role]').evaluateAll((nodes) => nodes.map((node) => `${node.getAttribute('role')}|${node.getAttribute('aria-label')}`))).join('\n'));

const tabs = ['Główna', 'Ulubione', 'Koszyk', 'Kontakt', 'Konto'];
for (const [index, label] of tabs.entries()) {
  const tab = page.getByRole('button', { name: new RegExp(`^${label}`, 'i') }).or(page.getByRole('tab', { name: new RegExp(label, 'i') })).or(page.getByText(label, { exact: true })).first();
  try {
    await tab.click({ timeout: 8000 });
    await page.waitForTimeout(2500);
    const text = await bodyText();
    const broken = /DEBUG ERROR|Exception|Null check/i.test(text);
    record(`tab ${label} opens without errors`, !broken, broken ? text.slice(0, 120) : '');
    await shot(`02-tab-${index + 1}-${label}`);
  } catch (error) {
    record(`tab ${label} opens without errors`, false, String(error).slice(0, 120));
  }
}

console.log('\nHTTP errors seen:', failedRequests.length ? failedRequests.slice(0, 10) : 'none');
console.log('Console errors seen:', consoleErrors.length ? consoleErrors.slice(0, 5).map((text) => text.slice(0, 140)) : 'none');
const failed = results.filter((result) => !result.ok).length;
console.log(`\n${results.length - failed}/${results.length} passed`);
await browser.close();
process.exit(failed ? 1 : 0);
