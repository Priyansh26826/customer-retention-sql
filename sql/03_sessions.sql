CREATE OR REPLACE TABLE sessions AS
SELECT user_id, user_session,
  MIN(event_time) AS started,
  MIN(event_time) FILTER (WHERE event_type = 'view') AS first_view,
  MIN(event_time) FILTER (WHERE event_type = 'cart') AS first_cart,
  MIN(event_time) FILTER (WHERE event_type = 'purchase') AS first_buy,
  COALESCE(SUM(price) FILTER (WHERE event_type = 'purchase'), 0)
    AS revenue
FROM events GROUP BY user_id, user_session;

SELECT COUNT(*) AS visits, COUNT(first_view) AS with_view,
  COUNT(first_cart) AS with_cart, COUNT(first_buy) AS with_buy
FROM sessions;