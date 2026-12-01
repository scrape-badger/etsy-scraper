#!/usr/bin/env bash
# Search Etsy listings with the ScrapeBadger Etsy Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/etsy/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=ceramic mug'
