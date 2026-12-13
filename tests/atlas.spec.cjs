const { test, expect } = require('@playwright/test');
test('offline map, examples, search and persistence', async ({page}) => {
 const errors=[]; page.on('pageerror', e=>errors.push(e.message));
 await page.route('https://**/*', r=>r.abort());
 await page.goto('http://127.0.0.1:8080/?offline=1');
 await expect(page.locator('#offlineMap')).toBeVisible();
 await expect(page.locator('#statRecords')).toHaveText('5');
 await page.locator('#search').fill('Gümülcine');
 await expect(page.locator('#visibleCount')).toHaveText('1 / 5 görünür');
 await page.locator('#search').clear();
 await page.locator('#oldName').fill('Test kaydı');
 await page.locator('#form button[type=submit]').click();
 await expect(page.locator('#statRecords')).toHaveText('6');
 await page.reload();
 await expect(page.locator('#statRecords')).toHaveText('6');
 await page.locator('#demoBtn').click();
 await expect(page.locator('#statRecords')).toHaveText('6');
 expect(errors).toEqual([]);
});
