// @ts-check
const { test, expect } = require('@playwright/test');

async function boot(page) {
  const pageErrors = [];
  const consoleErrors = [];
  page.on('pageerror', (e) => pageErrors.push(String(e)));
  page.on('console', (msg) => {
    if (msg.type() === 'error') consoleErrors.push(msg.text());
  });
  const res = await page.goto('/common', { waitUntil: 'domcontentloaded' });
  expect(res?.status()).toBe(200);
  // Flutter bootstrap
  await page.waitForSelector('flutter-view, flt-glass-pane, canvas', {
    timeout: 60000,
    state: 'attached',
  });
  await page.waitForTimeout(2500);
  return { pageErrors, consoleErrors };
}

function filterNoise(errors) {
  return errors.filter((e) => {
    const s = String(e).toLowerCase();
    return !(
      s.includes('favicon') ||
      s.includes('deprecated') && s.includes('dart') ||
      s.includes('net::err') ||
      s.includes('wasm') ||
      s.includes('serviceworker') && s.includes('404')
    );
  });
}

test.describe('SotongCar browser smoke', () => {
  test('로드·콘솔·핵심 자산', async ({ page }) => {
    const { pageErrors, consoleErrors } = await boot(page);
    expect(filterNoise(pageErrors), pageErrors.join('\n')).toEqual([]);
    expect(filterNoise(consoleErrors), consoleErrors.join('\n')).toEqual([]);

    const title = await page.title();
    expect(title).toContain('SotongCar');

    const manifest = await page.request.get('/manifest.json');
    expect(manifest.ok()).toBeTruthy();
    const mj = await manifest.json();
    expect(mj.short_name).toBe('SotongCar');
    expect(mj.icons.some((i) => i.src.includes('sotong-car'))).toBeTruthy();

    expect((await page.request.get('/sotong-car-favicon.png')).ok()).toBeTruthy();
    expect((await page.request.get('/icons/sotong-car-192.png')).ok()).toBeTruthy();
    expect((await page.request.get('/icons/sotong-car-512.png')).ok()).toBeTruthy();
    expect(
      (await page.request.get('/icons/sotong-car-maskable-192.png')).ok(),
    ).toBeTruthy();

    // Flutter default icons must not exist as real PNG
    const legacy = await page.request.get('/icons/Icon-192.png');
    const legacyBody = await legacy.body();
    const isHtml = legacyBody.toString('utf8', 0, 20).includes('<!DOCTYPE') ||
      legacyBody.toString('utf8', 0, 20).includes('<html');
    expect(isHtml || legacy.status() === 404).toBeTruthy();
  });

  test('하위 URL 직접 접근·새로고침', async ({ page }) => {
    const paths = [
      '/common',
      '/common/history',
      '/common/howMachinesWork',
      '/common/entry/history-automobile',
      '/common/trail/trail-beginner-car',
      '/vehicle/engine',
      '/farm/tractor',
    ];
    for (const path of paths) {
      const res = await page.goto(path, { waitUntil: 'domcontentloaded' });
      expect(res?.status(), path).toBe(200);
      await page.waitForSelector('flutter-view, flt-glass-pane, canvas', {
        timeout: 60000,
        state: 'attached',
      });
      await page.reload({ waitUntil: 'domcontentloaded' });
      expect(page.url()).toContain(path.split('/')[1]);
      await page.waitForSelector('flutter-view, flt-glass-pane, canvas', {
        timeout: 60000,
        state: 'attached',
      });
    }
  });

  test('서비스워커 파일·등록 시도', async ({ page }) => {
    await boot(page);
    const swRes = await page.request.get('/flutter_service_worker.js');
    expect(swRes.status()).toBe(200);
    await page.waitForTimeout(4000);
    const info = await page.evaluate(async () => {
      if (!('serviceWorker' in navigator)) return { ok: false };
      const regs = await navigator.serviceWorker.getRegistrations();
      return { ok: true, regs: regs.length };
    });
    expect(info.ok).toBeTruthy();
  });

  test('뷰포트 overflow 스모크(레이아웃 측정)', async ({ page }) => {
    await boot(page);
    const overflow = await page.evaluate(() => {
      const doc = document.documentElement;
      return {
        scrollWidth: doc.scrollWidth,
        clientWidth: doc.clientWidth,
        overflowX: doc.scrollWidth > doc.clientWidth + 2,
      };
    });
    // Flutter canvas apps may slightly differ; flag only large overflow
    expect(overflow.scrollWidth).toBeLessThanOrEqual(overflow.clientWidth + 24);
  });
});
