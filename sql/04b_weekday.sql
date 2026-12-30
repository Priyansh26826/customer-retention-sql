SELECT dayname(started) AS day,
  COUNT(*) AS visits,
  ROUND(100.0 * COUNT(first_buy) / COUNT(*), 1) AS bought_pct
FROM sessions
GROUP BY day
ORDER BY bought_pct DESC;