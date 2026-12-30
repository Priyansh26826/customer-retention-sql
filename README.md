# Customer Retention Analysis: Online Cosmetics Shop

**Question:** Why do most first-time buyers not come back, and what should the shop try first?

**Answer:** Only 17.4% of first-time buyers (Nov-Dec) ordered again within 60 days. I recommend testing a bundle offer, because buyers whose first order had 3+ items returned more often at every spending level. This is a link, not proof of cause.

## Key numbers
- 20.7 million events, 110,518 buyers (Oct 2019 - Feb 2020)
- Top 10% of buyers bring in 43% of revenue
- Half of returners are back within 21 days

## Definitions
- **Order:** everything one person bought on one day
- **Repeat buyer:** ordered again on a later day, within 60 days
- **October is left out of conclusions:** many of its "first" buyers are probably older customers

## Also included
A separate A/B test exercise (Cookie Cats mobile game): `sql/09_ab_test.sql`

## How to run
1. Install DuckDB
2. Put the shop CSVs in `data/shop` and `cookie_cats.csv` in `data/ab`
3. Create an empty `output` folder if there isn't one
4. Run `duckdb shop.db -f run_all.sql`

Data: [Cosmetics shop](https://www.kaggle.com/datasets/mkechinov/ecommerce-events-history-in-cosmetics-shop) and [Cookie Cats](https://www.kaggle.com/datasets/mursideyarkin/mobile-games-ab-testing-cookie-cats) on Kaggle

See `docs` for the memo, dashboard and data log.
