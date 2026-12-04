SELECT account_id, transaction_id, tx_timestamp,
amount, SUM(amount) OVER (PARTITION BY
account_id
ROWS BETWEEN 1 PRECEDING AND CURRENT
ROW), 2) AS rows_total
FROM curso.transactions ORDER BY tx_timestamp,
transaction_id
