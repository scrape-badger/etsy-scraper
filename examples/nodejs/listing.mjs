// Get listing details with the ScrapeBadger Etsy Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/listing.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/listings-listing-id

const listingId = '1510223855';

const response = await fetch(`https://scrapebadger.com/v1/etsy/listings/${encodeURIComponent(listingId)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
