SELECT CASE WHEN order_value < 20 THEN '1. under 20'
    WHEN order_value < 50 THEN '2. 20 to 50'
    ELSE '3. 50 and over' END AS value_band,
  CASE WHEN items >= 3 THEN '3 or more items'
    ELSE '1 or 2 items' END AS basket,
  COUNT(*) AS buyers,
  ROUND(100.0 * AVG(repeat_60d::INT), 1) AS repeat_60d_pct
FROM first_orders WHERE order_date >= DATE '2019-11-01'
GROUP BY value_band, basket ORDER BY value_band, basket;