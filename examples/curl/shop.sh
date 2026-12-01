#!/usr/bin/env bash
# Get a shop profile with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shop.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/shops-shop-name

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/shops/StonehousePotteryOH" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
