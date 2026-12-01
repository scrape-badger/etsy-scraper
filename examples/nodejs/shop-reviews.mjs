// Get shop reviews with the ScrapeBadger Etsy Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/shop-reviews.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/shops-shop-name-reviews

const shopName = 'StonehousePotteryOH';

const response = await fetch(`https://scrapebadger.com/v1/etsy/shops/${encodeURIComponent(shopName)}/reviews`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
