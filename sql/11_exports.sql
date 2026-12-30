COPY (SELECT COUNT(first_view) AS viewed,
    COUNT(*) FILTER (WHERE first_cart >= first_view) AS carted,
    COUNT(*) FILTER (WHERE first_cart >= first_view
      AND first_buy >= first_cart) AS bought
  FROM sessions) TO 'output/funnel.csv' (HEADER);

COPY (WITH bm AS (
    SELECT DISTINCT user_id, date_trunc('month', order_date) AS m
    FROM orders),
  f AS (SELECT user_id, MIN(m) AS cohort FROM bm GROUP BY user_id)
  SELECT strftime(cohort, '%Y-%m') AS cohort,
    date_diff('month', cohort, m) AS month_no, COUNT(*) AS buyers
  FROM bm JOIN f USING (user_id)
  GROUP BY ALL ORDER BY ALL) TO 'output/cohorts.csv' (HEADER);

COPY (SELECT CASE WHEN order_value < 20 THEN '1. under 20'
      WHEN order_value < 50 THEN '2. 20 to 50'
      ELSE '3. 50 and over' END AS value_band,
    CASE WHEN items >= 3 THEN '3 or more items'
      ELSE '1 or 2 items' END AS basket,
    ROUND(100.0 * AVG(repeat_60d::INT), 1) AS repeat_60d_pct
  FROM first_orders WHERE order_date >= DATE '2019-11-01'
  GROUP BY ALL ORDER BY ALL) TO 'output/basket.csv' (HEADER);