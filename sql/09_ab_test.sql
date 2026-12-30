CREATE OR REPLACE TABLE ab AS
SELECT * FROM read_csv('data/ab/cookie_cats.csv', header = true);

SELECT version,
  COUNT(*) AS players,
  ROUND(100.0 * AVG(retention_7::INT), 2) AS retention_7_pct
FROM ab GROUP BY version ORDER BY version;

WITH g AS (
  SELECT COUNT(*) FILTER (WHERE version = 'gate_30') AS n30,
    COUNT(*) FILTER (WHERE version = 'gate_40') AS n40,
    AVG(retention_7::INT) FILTER (WHERE version = 'gate_30') AS p30,
    AVG(retention_7::INT) FILTER (WHERE version = 'gate_40') AS p40,
    AVG(retention_7::INT) AS p
  FROM ab)
SELECT ROUND(100 * (p40 - p30), 2) AS gap_points,
  ROUND((p40 - p30) / sqrt(p * (1 - p) * (1.0/n30 + 1.0/n40)), 2) AS z,
  ROUND(100 * ((p40 - p30) - 1.96 *
    sqrt(p30*(1-p30)/n30 + p40*(1-p40)/n40)), 2) AS ci_low,
  ROUND(100 * ((p40 - p30) + 1.96 *
    sqrt(p30*(1-p30)/n30 + p40*(1-p40)/n40)), 2) AS ci_high
FROM g;

WITH g AS (
  SELECT COUNT(*) FILTER (WHERE version = 'gate_30') AS n30,
    COUNT(*) FILTER (WHERE version = 'gate_40') AS n40,
    AVG(retention_1::INT) FILTER (WHERE version = 'gate_30') AS p30,
    AVG(retention_1::INT) FILTER (WHERE version = 'gate_40') AS p40,
    AVG(retention_1::INT) AS p
  FROM ab)
SELECT ROUND(100 * (p40 - p30), 2) AS gap_points,
  ROUND((p40 - p30) / sqrt(p * (1 - p) * (1.0/n30 + 1.0/n40)), 2) AS z,
  ROUND(100 * ((p40 - p30) - 1.96 *
    sqrt(p30*(1-p30)/n30 + p40*(1-p40)/n40)), 2) AS ci_low,
  ROUND(100 * ((p40 - p30) + 1.96 *
    sqrt(p30*(1-p30)/n30 + p40*(1-p40)/n40)), 2) AS ci_high
FROM g;

SELECT ROUND((COUNT(*) FILTER (WHERE version = 'gate_40')
  - COUNT(*) FILTER (WHERE version = 'gate_30'))
  / sqrt(COUNT(*)), 2) AS split_z
FROM ab;
