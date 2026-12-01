#!/usr/bin/env bash
# Get listing reviews with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/listing-reviews.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/listings-listing-id-reviews

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/listings/1510223855/reviews" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
