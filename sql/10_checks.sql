SELECT
  (SELECT SUM(price) FROM events
   WHERE event_type = 'purchase') AS from_events,
  (SELECT SUM(revenue) FROM sessions) AS from_sessions,
  (SELECT SUM(order_value) FROM orders) AS from_orders,
  (SELECT COUNT(DISTINCT user_id) FROM orders) AS buyers_a,
  (SELECT COUNT(*) FROM orders WHERE order_no = 1) AS buyers_b;

  CREATE OR REPLACE TEMP TABLE pick AS
SELECT user_id FROM orders
GROUP BY user_id HAVING COUNT(*) = 3
ORDER BY user_id LIMIT 1;

COPY (SELECT event_time, price FROM events
      WHERE event_type = 'purchase'
        AND user_id = (SELECT user_id FROM pick)
      ORDER BY event_time)
TO 'output/check_user.csv' (HEADER);

SELECT * FROM orders
WHERE user_id = (SELECT user_id FROM pick) ORDER BY order_no;