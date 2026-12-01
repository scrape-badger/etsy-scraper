"""Get listing reviews with the ScrapeBadger Etsy Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/listing-reviews.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/etsy/listings-listing-id-reviews
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

listing_id = "1510223855"

response = requests.get(
    f"https://scrapebadger.com/v1/etsy/listings/{listing_id}/reviews",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
