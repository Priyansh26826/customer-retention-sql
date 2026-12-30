CREATE OR REPLACE TABLE orders AS
WITH o AS (
  SELECT user_id, CAST(event_time AS DATE) AS order_date,
    COUNT(*) AS items, SUM(price) AS order_value
  FROM events WHERE event_type = 'purchase'
  GROUP BY user_id, order_date)
SELECT *, ROW_NUMBER() OVER (
    PARTITION BY user_id ORDER BY order_date) AS order_no
FROM o;

SELECT COUNT(*) AS orders,
  COUNT(*) FILTER (WHERE order_no = 1) AS buyers,
  SUM(order_value) AS revenue
FROM orders;