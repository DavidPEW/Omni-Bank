Select
  account_id, transaction_id, tx_timestamp, amount,
  SUM(amount) OVER (
  PARTITION BY account_id
  ORDER BY tx_timestamp ASC, transaction_id ASC
  ROWS BETWEN UNBOUNDED PRECEDING AND
  CURRENT ROW) As cumulative_rows,
  SUM(amount) OVER (
  Partition By tx_timestamp ASC
  RANGE BETWEN UNBOUNDED PRECEDING AND
  CURRENT ROW) AS cumulative_range
  From core.transactions
  ORDER BY
  account_id, tx_timestamp, transaction_id;
