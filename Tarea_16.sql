WITH monthly_volume AS(
  SELECT
    account_id,
  DATE_trunc('month', tx_timestamp)::date AS
  month_start SUM(amount) AS monthly_volume,
  COUNT(*) AS event_count
FROM transactions
GROUP BY account_id, DATE_TRUNC('month',
tx_timestamp)::date),
monthly_comparison AS (
  SELECT
    account_id,
    month_start,
    monthly_volume,
    event_count,
    LAG(month_start) OVER(
    PARTITION BY account_id
    ORDER BY month_start
    ) AS previos_observed_month_volume
    FROM monthly_volume
    )
  SELECT
    account_id,
    month_start,
    monthly_volume,
    event_count,
    previous_observed_month,
    previous_observed_month_volume
  FROM monthly_comparison
  ORder BY account_id, month_start;

WITH direct_monthly_aggregate AS(
  SELECT
    account_id
  DATE_TRUNC('month', tx_timestamp)::date AS month
  _start, SUM(amount) AS monthly_volume
  FROM transactions
  Group By account_id, DATE_TRUNC('month', tx_timestamp
  )::date
)
  SELECT
    month_start,
    COUNT(*) AS account_month_group_count
  FROM direct_monthly_aggregate
  Group By month_start
  ORDER BY month_start;
