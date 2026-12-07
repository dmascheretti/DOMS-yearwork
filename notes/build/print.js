// Print the KaTeX-rendered HTML to an A4 PDF with page numbers (headless Chromium via Playwright).
const { chromium } = require('playwright');
(async () => {
  const [html, pdf] = process.argv.slice(2);
  const browser = await chromium.launch();
  const page = await browser.newPage();
  await page.goto('file://' + html, { waitUntil: 'load' });
  await page.waitForSelector('body[data-math-done="1"]');
  await page.evaluate(() => document.fonts.ready);
  const errors = await page.$$eval('.katex-error', els => els.map(e => e.getAttribute('title') || e.textContent));
  if (errors.length) console.log('KaTeX errors:', errors.length, JSON.stringify(errors.slice(0, 10)));
  // Report display formulas wider than the printable width (A4 minus margins ~ 690 px)
  await page.setViewportSize({ width: 690, height: 1000 });
  await page.emulateMedia({ media: 'print' });
  // available width = width of the formula's own block (smaller inside lists and boxes)
  const wide = await page.$$eval('span.math.display', els => els
    .map(e => {
      const k = e.querySelector('.katex-display > .katex');
      const box = e.querySelector('.katex-display');
      return { w: k ? k.scrollWidth : 0, avail: box ? Math.min(box.clientWidth, 690) : 690, tex: e.getAttribute('data-tex') || '' };
    })
    .filter(o => o.w > o.avail).map(o => o.w + '/' + o.avail + 'px: ' + o.tex.slice(0, 70)));
  if (wide.length) console.log('Too wide (' + wide.length + '):\n' + wide.join('\n'));
  await page.pdf({
    path: pdf, format: 'A4', printBackground: true, displayHeaderFooter: true,
    headerTemplate: '<span></span>',
    footerTemplate: '<div style="font-size:8px;width:100%;text-align:center;color:#666"><span class="pageNumber"></span> / <span class="totalPages"></span></div>',
    margin: { top: '15mm', bottom: '15mm', left: '14mm', right: '14mm' }
  });
  await browser.close();
})();
