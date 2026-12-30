WITH spend AS (
  SELECT user_id, SUM(order_value) AS total
  FROM orders GROUP BY user_id),
ranked AS (
  SELECT total,
    NTILE(10) OVER (ORDER BY total DESC, user_id) AS decile
  FROM spend)
SELECT decile, COUNT(*) AS buyers,
  ROUND(SUM(total)) AS revenue,
  ROUND(100.0 * SUM(total) / SUM(SUM(total)) OVER (), 1) AS revenue_pct
FROM ranked GROUP BY decile ORDER BY decile;

WITH spend AS (
  SELECT user_id, SUM(order_value) AS total, COUNT(*) AS n_orders
  FROM orders GROUP BY user_id)
SELECT CASE WHEN n_orders = 1 THEN '1 order'
    WHEN n_orders = 2 THEN '2 orders'
    ELSE '3 or more' END AS segment,
  COUNT(*) AS buyers,
  ROUND(100.0 * SUM(total) / SUM(SUM(total)) OVER (), 1) AS revenue_pct
FROM spend GROUP BY segment ORDER BY segment;