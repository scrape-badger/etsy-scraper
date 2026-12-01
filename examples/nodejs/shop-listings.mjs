// Get a shop's listings with the ScrapeBadger Etsy Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/shop-listings.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/shops-shop-name-listings

const shopName = 'StonehousePotteryOH';

const response = await fetch(`https://scrapebadger.com/v1/etsy/shops/${encodeURIComponent(shopName)}/listings`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
