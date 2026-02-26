"""
Data pipeline with 3 intentional bugs.
Ask Copilot to find and fix them!
"""

import asyncio
import random
from datetime import datetime

# Simulated API data — 50 items, 10 per page, pages 1-5
ITEMS = [{"id": i, "product_name": f"Product {i}", "cost": round(random.uniform(10, 500), 2)} for i in range(1, 51)]
PER_PAGE = 10
TOTAL_PAGES = 5


async def fetch_page(page: int) -> dict:
    await asyncio.sleep(random.uniform(0.05, 0.2))
    if random.random() < 0.15:
        raise ConnectionError(f"Timeout on page {page}")
    start = (page - 1) * PER_PAGE
    return {"page": page, "items": ITEMS[start:start + PER_PAGE]}


# ── BUG 1: Race condition ──────────────────────────────────
# asyncio.gather without return_exceptions — one failure kills all

async def fetch_all_concurrent() -> list:
    tasks = [fetch_page(p) for p in range(1, TOTAL_PAGES + 1)]
    responses = await asyncio.gather(*tasks)  # BUG: no return_exceptions=True
    results = []
    for r in responses:
        results.extend(r["items"])
    return results


# ── BUG 2: Off-by-one pagination ──────────────────────────
# Starts at page 0 but API is 1-indexed, uses < instead of <=

async def fetch_all_sequential() -> list:
    results = []
    page = 0  # BUG: should be 1
    while page < TOTAL_PAGES:  # BUG: should be <=
        try:
            r = await fetch_page(page)
            results.extend(r["items"])
        except ConnectionError:
            pass
        page += 1
    return results


# ── BUG 3: Silent exception swallowing ────────────────────
# Field is "cost" but code reads "price" — bare except hides KeyError

def process(raw_items: list) -> list:
    processed = []
    for item in raw_items:
        try:
            processed.append({
                "id": item["id"],
                "name": item["product_name"],
                "price": item["price"],  # BUG: field is "cost" not "price"
                "fetched_at": datetime.now().isoformat(),
            })
        except:  # BUG: bare except hides the KeyError
            pass
    return processed


async def main():
    print(f"Expected: {len(ITEMS)} items\n")

    print("Fetching (concurrent)...")
    try:
        raw = await fetch_all_concurrent()
    except Exception as e:
        print(f"  Failed: {e} — falling back to sequential\n")
        raw = await fetch_all_sequential()

    print(f"  Fetched: {len(raw)} items")

    print("Processing...")
    result = process(raw)
    print(f"  Processed: {len(result)} items")   # will be 0!

    if len(result) < len(raw):
        print(f"\n  WARNING: {len(raw) - len(result)} items lost during processing!")


if __name__ == "__main__":
    asyncio.run(main())
