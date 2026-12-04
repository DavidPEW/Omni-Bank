EXPLAIN (ANALYZE, BUFFERS)
SELECT tx_timestamp, account_id FROM core.transactions
WHERE tx_timestamp >= '2026-09-01 00:00:00' AND
account_id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaa-aaaaaaaa'
ORDER BY account_id, tx_timestamp DESC;

EXPlAIN (ANALYSE, BUFFERS)
SELECT customer_id, is_active FROM core.
customers
WHERE customer_id '11111111-1111-1111-1111-111111111111'
AND is_active = 'active'
ORDER BY customer_id

CREATE INDEX BTree
ON core.transactions(account_id, tx_timestamp DESC)
INClUDE(    );
ANALYZE core.transactions;
EXPlAIN (ANALYZE, BUFFERS)
SELECT tx_timestamp, account_id FROM core.
transactions
WHERE tx_timestamp >= '2026-09-01 00:00:00' AND
account_id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'
ORDERBY account_id, tx_timestamp DESC;

EXPLAIN (ANALYZE, BUFFERS)
SELECT tx_timestamp, account_id FROM core.transaction
WHERE tx_timestamp >= '2026-09-01 00:00:00' AND
account_id = 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'
ORDER BY account_id, tx_timestamp DESC;
