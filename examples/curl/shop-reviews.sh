#!/usr/bin/env bash
# Get shop reviews with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/shop-reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/shops-shop-name-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/shops/StonehousePotteryOH/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
