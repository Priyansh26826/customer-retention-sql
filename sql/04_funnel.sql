SELECT date_trunc('month', started) AS month,
  COUNT(first_view) AS viewed,
  COUNT(*) FILTER (WHERE first_cart >= first_view) AS then_carted,
  COUNT(*) FILTER (WHERE first_cart >= first_view
    AND first_buy >= first_cart) AS then_bought,
  ROUND(100.0 * then_carted / viewed, 1) AS view_to_cart_pct,
  ROUND(100.0 * then_bought / then_carted, 1) AS cart_to_buy_pct
FROM sessions GROUP BY month ORDER BY month;
WITH tagged AS (
  SELECT *, COUNT(first_buy) OVER (
      PARTITION BY user_id ORDER BY started, user_session
      ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS past_buys
  FROM sessions)
SELECT CASE WHEN past_buys > 0 THEN 'returning buyer'
    ELSE 'no earlier purchase seen' END AS shopper,
  COUNT(*) AS n_sessions,
  ROUND(100.0 * COUNT(first_buy) / COUNT(*), 1) AS bought_pct
FROM tagged GROUP BY shopper;