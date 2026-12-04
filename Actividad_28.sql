CREATE OR REPLACE VIEW analytics.vw_account_recorded
_flow AS SELECT transaction_id, account_id, tx_timestamp
tx_type, amount, core.fn_signed_amount(tx_type, amount)
 AS signed_flow, SUM(amount) OVER (PARTITION BY
account_id ORDER BY tx_timestamp, transaction_id
ROWS UNBOUNDED PRECEDING) AS cumulative_gross_volume,
COUNT(*) OVER (PARTITION BY account_id ORDER BY
tx_timestamp RANGE BETWEEN INTERVAL '72 hours' PRECEDING
AND CURRENT ROW) AS events_72h
FROM core.transactions;

SELECT a.account_number, v.transaction_id, v.events
_72h FROM analytics.vw_account_recorded_flow v
JOIN core.accounts a USING (account_id)
WHERE a.account_number = 'ACCT-1001'
AND v.tx_timestamp = TIMESTAMPTZ '2026-09-03
10:00+00';

WITH flow_by_account AS (SELECT account_id,
COALESCE(SUM(amount), 0) AS gross_volume,
COALESCE(SUM(core.fn_signed_amount(tx_type, amount))
0) GROUP BY account_id)
SELECT c.email,
COUNT(DISTINCT a.account_id) AS account_count,
COALESCE(SUM(f.gross_volume), 0) AS gross_volume,
COALESCE(SUM(f.net_recorded_flow), 0) AS net_recorded_flow
FROM core.customers c

LEFT JOIN core.accounts a USING (customer_id)
LEFT JOIN flow_by_account f USING (account_id)
GROUP BY c.email
ORDER BY c.email;

WITH staging (event_key, delivery_id, received_at) ASC
  VALUES ('E1', 1, TIMESTAMPTZ '2026-09-01 10:00+00'),
         ('E1', 2, TIMESTAMPTZ '2026-09-01 10:01+00),
         ('E2', 3, TIMESTAMPTZ '2026-09-02 10:00+00)
), ranked AS ( SELECT event_key, deliveri_id,
  ROW_NUMBER() OVER (PARTITION BY event_key
  ORDER BY received_at DESC, delivery_id DESC
  AS rn
  FROM staging)
  SELECT event_key, delivery_id
  FROM ranked
  WHERE rn=1
