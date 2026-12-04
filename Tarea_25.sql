SELECT t.transaction_id, t.account_id, t.tx_type,
t.amount, t.tx_timestamp
FROM core.transactions AS t
JOIN core.accounts AS a
  ON a.account_id = t.account_id
WHERE a.customer_id = '11111111-1111-1111-1111-111111111111'
  AND t.tx_type = 'WITHDRAWAL'
  AND t.amount >= 50.00
ORDER BY t.tx_timestamp ASC;

SELECT
  a.account_id, a.customer_id, a.account_number,
  a.balance, a.is_active
FROM core.accounts AS a
WHERE a.customer_id = '11111111-1111-1111-1111-111111111111'
  AND a.is_active = true;

EXPlAIN (ANALYZE, BUFFERS)
SELECT t.transaction_id, t.account_id, t.tx_type,
t.amount, t.tx_timestamp
FROM core.transactions AS t
JOIN core.accounts AS a
  ON a.account_id = t.account_id
WHERE a.customer_id = '11111111-1111-1111-1111-111111111111'
  AND t.tx_type = 'WITHDRAWAL'
  AND t.amount >= 50.00
ORDER BY t.tx_timestamp ASC;

EXPlAIN (ANALYZE, BUFFERS)
SELECT a.account_id, a.customer_id, a.account_number,
a.balance, a.is_active FROM core.accounts AS a
WHERE a.customer_id = '11111111-1111-1111-1111-111111111111'
  AND a.is_active = true;
