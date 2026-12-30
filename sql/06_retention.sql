CREATE OR REPLACE TABLE first_orders AS
WITH nxt AS (
  SELECT *, LEAD(order_date) OVER (
      PARTITION BY user_id ORDER BY order_no) AS next_date
  FROM orders)
SELECT user_id, order_date, items, order_value,
  COALESCE(next_date <= order_date + 60, false) AS repeat_60d
FROM nxt
WHERE order_no = 1
  AND order_date + 60 <= (SELECT MAX(order_date) FROM orders);

SELECT date_trunc('month', order_date) AS cohort, COUNT(*) AS buyers,
  ROUND(100.0 * AVG(repeat_60d::INT), 1) AS repeat_60d_pct
FROM first_orders GROUP BY cohort ORDER BY cohort;
SELECT median(date_diff('day', a.order_date, b.order_date)) AS median_days
FROM orders a
JOIN orders b ON b.user_id = a.user_id AND b.order_no = 2
JOIN first_orders f ON f.user_id = a.user_id
WHERE a.order_no = 1 AND f.repeat_60d;

SELECT
  ROUND(100.0 * COUNT(*) FILTER (
    WHERE date_diff('day', a.order_date, b.order_date) <= 7)
    / COUNT(*), 1) AS within_7,
  ROUND(100.0 * COUNT(*) FILTER(
    WHERE date_diff('day', a.order_date, b.order_date) <= 14)
    / COUNT(*), 1) AS within_14,
  ROUND(100.0 * COUNT(*) FILTER (
    WHERE date_diff('day', a.order_date, b.order_date) <= 30)
    / COUNT(*), 1) AS within_30
FROM orders a
JOIN orders b ON b.user_id = a.user_id AND b.order_no = 2
JOIN first_orders f ON f.user_id = a.user_id
WHERE a.order_no = 1 AND f.repeat_60d;

WITH buyer_months AS (
  SELECT DISTINCT user_id, date_trunc('month', order_date) AS m
  FROM orders),
firsts AS (
  SELECT user_id, MIN(m) AS cohort FROM buyer_months GROUP BY user_id),
sizes AS (
  SELECT cohort, COUNT(*) AS cohort_size FROM firsts GROUP BY cohort)
SELECT f.cohort, date_diff('month', f.cohort, b.m) AS month_no,
  s.cohort_size, COUNT(*) AS buyers,
  ROUND(100.0 * COUNT(*) / s.cohort_size, 1) AS retention_pct
FROM buyer_months b
JOIN firsts f ON f.user_id = b.user_id
JOIN sizes s ON s.cohort = f.cohort
GROUP BY f.cohort, month_no, s.cohort_size
ORDER BY f.cohort, month_no;

-- Headline: 60-day repeat rate, Nov-Dec first-time buyers
SELECT COUNT(*) AS buyers,
  ROUND(100.0 * AVG(repeat_60d::INT), 1) AS repeat_60d_pct
FROM first_orders
WHERE order_date >= DATE '2019-11-01';
