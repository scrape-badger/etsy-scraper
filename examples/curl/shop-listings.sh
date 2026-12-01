#!/usr/bin/env bash
# Get a shop's listings with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shop-listings.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/shops-shop-name-listings

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/shops/StonehousePotteryOH/listings" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
