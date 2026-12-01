#!/usr/bin/env bash
# Get listing details with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/listing.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/listings-listing-id

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/listings/1510223855" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
