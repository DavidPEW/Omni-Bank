CREATE SCHEMA IF NOT EXISTS analytics;

CREATE OR REPLACE VIEW analytics.vw_customer
_activity AS SELECT
a.account_id, a.customer_id, a.account_type, a.status,
COUNT(t.tx_id) AS tx_count,
COALESCE(SUM(t.amount), 0)::numeric(12,2) AS gross_volume,
MIN(t.tx_timestamp) AS first_tx_at,
MAX(t.tx_timestamp) AS last_tx_at
FROM core.accounts a
LEFT JOIN core.transactions t
  ON a.accounts_id = t.account_id
GROUP BY
  a.account_id, a.customer_id, a.account_type, a.status

CREATE MATERIALIZED VIEW IF NOT EXISTS
analystics.mv_monthly_account_volume AS SELECT
account_id, date_trunc('month', tx_timestamp)::date AS
month, COUNT(*) AS tx_count, SUM(amount)::numeric
(12,2) AS gross_volume
FROM core.transactions
GROUP BY account_id, date_trunc('month', tx_timestamp)::date
WITH DATA;

CREATE UNIQUE INDEX IF NOT EXISTS uq_analytics
_mv_monthly_account_volume ON analytics.mv_monthly
_account_volume (account_id, month);

REFRESH MATERIALIZED VIEW CONCURRENTLY
analytics.mv_monthly_account_volume;

SELECT account_id, customer_id, status, tx_count,
gross_volume, first_tx_at, last_tx_at
FROM analytics.vw_customer_activity
ORDER By account_id;

SELECT account_id, month, tx_count, gross_volume
FROM analytics.mv_monthly_account_volume
ORDER BY month, account_id;

SELECT
  COUNT(*) AS total_grupos_cuenta_mes,
  COUNT(*) FIlTER (WHERE EXTRACT(MONTH FROM
  month)=9) AS grupos_septiembre, COUNT(*) FIlTER
  (WHERE EXTRACT(MONTH FROM month)=10) AS
  grupos_octubre, SUM(tx_count) AS total_tx_count,
  SUM(gross_volume) AS total_gross_volume
  FROM analytics.mv_monthly_account_volume;
