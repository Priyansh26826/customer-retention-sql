SELECT COUNT(*) AS n_rows,
  COUNT(*) - COUNT(user_session) AS missing_session,
  ROUND(100.0 * (COUNT(*) - COUNT(brand)) / COUNT(*), 1) AS pct_no_brand,
  COUNT(*) FILTER (WHERE price <= 0) AS bad_price
FROM raw_events;
CREATE OR REPLACE TABLE events AS
SELECT DISTINCT event_time, event_type, product_id, category_id,
  brand, price, user_id, user_session
FROM raw_events
WHERE price > 0 AND user_session IS NOT NULL;

SELECT (SELECT COUNT(*) FROM raw_events) AS rows_before,
  (SELECT COUNT(*) FROM events) AS rows_after,
  (SELECT SUM(price) FROM raw_events
   WHERE event_type = 'purchase') AS revenue_before,
  (SELECT SUM(price) FROM events
   WHERE event_type = 'purchase') AS revenue_after;