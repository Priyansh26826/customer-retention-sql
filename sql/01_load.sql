CREATE OR REPLACE TABLE raw_events AS
SELECT strptime(event_time, '%Y-%m-%d %H:%M:%S UTC') AS event_time,
  event_type, product_id, category_id, category_code,
  brand, price, user_id, user_session, filename
FROM read_csv('data/shop/*.csv', header = true, filename = true,
  types = {'event_time': 'VARCHAR', 'price': 'DOUBLE',
           'product_id': 'BIGINT', 'user_id': 'BIGINT',
           'category_id': 'BIGINT', 'category_code': 'VARCHAR'});

SELECT filename, COUNT(*) AS n_rows,
  MIN(event_time) AS first_event, MAX(event_time) AS last_event
FROM raw_events GROUP BY filename ORDER BY first_event;