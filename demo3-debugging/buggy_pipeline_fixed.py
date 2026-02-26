"""
Fixed version — all 3 bugs resolved. Compare with buggy_pipeline.py.
"""

import asyncio
import logging
import random
from datetime import datetime

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(message)s")
log = logging.getLogger(__name__)

ITEMS = [{"id": i, "product_name": f"Product {i}", "cost": round(random.uniform(10, 500), 2)} for i in range(1, 51)]
PER_PAGE = 10
TOTAL_PAGES = 5


async def fetch_page(page: int) -> dict:
    await asyncio.sleep(random.uniform(0.05, 0.2))
    if random.random() < 0.15:
        raise ConnectionError(f"Timeout on page {page}")
    start = (page - 1) * PER_PAGE
    return {"page": page, "items": ITEMS[start:start + PER_PAGE]}


# FIX 1: return_exceptions=True, handle errors per-response
async def fetch_all_concurrent() -> list:
    tasks = [fetch_page(p) for p in range(1, TOTAL_PAGES + 1)]
    responses = await asyncio.gather(*tasks, return_exceptions=True)
    results = []
    for i, r in enumerate(responses, 1):
        if isinstance(r, Exception):
            log.warning(f"Page {i} failed: {r}")
            continue
        results.extend(r["items"])
    return results


# FIX 2: Start at page 1, use <=
async def fetch_all_sequential() -> list:
    results = []
    page = 1
    while page <= TOTAL_PAGES:
        try:
            r = await fetch_page(page)
            results.extend(r["items"])
        except ConnectionError as e:
            log.warning(f"Page {page} failed: {e}")
        page += 1
    return results


# FIX 3: Correct field name "cost", log errors properly
def process(raw_items: list) -> list:
    processed = []
    for item in raw_items:
        try:
            processed.append({
                "id": item["id"],
                "name": item["product_name"],
                "price": item["cost"],  # FIX: correct field name
                "fetched_at": datetime.now().isoformat(),
            })
        except KeyError as e:
            log.error(f"Missing field {e} in item {item.get('id', '?')}")
    return processed


async def main():
    print(f"Expected: {len(ITEMS)} items\n")

    raw = await fetch_all_concurrent()
    if len(raw) < len(ITEMS) * 0.8:
        log.warning("Too few results, retrying sequentially...")
        raw = await fetch_all_sequential()

    print(f"  Fetched: {len(raw)} items")

    result = process(raw)
    print(f"  Processed: {len(result)} items")


if __name__ == "__main__":
    asyncio.run(main())
