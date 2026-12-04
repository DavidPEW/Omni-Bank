SELECT COUNT(*) AS event_count_before
FROM transactions;

INSERT INTO transactions (transactions_id, account_id,
tx_type, amount, tx_timestamp, description)
VALUES ('10000000-0000-0000-0000-000000000005',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'
        'WITHDRAWAL', 75, TIMESTAMPTZ '2026-10-01
        10:00:00+00', 'Retiro historico de octubre').
        ('10000000-0000-0000-0000-000000000006',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        'DEPOSIT', 125, TIMESTAMPTZ '2026-10-02
        10:00:00+00', 'Deposito historico de octubre'
ON CONFlicT (transaction_id) Do NOTHING;

SELECT COUNT(*) AS event_count_after_first
_load FROM transactions;

INSERT INTO transactions (transaction_id, account_it,
tx_type, amount, tx_timestamp, description) VALUES
($)
ON CONFlICT (transaction_id) DO NOTHING;

SELECT COUNT(*) AS event_count_after_retry
FROM transactions;

WITH account_volume AS (
  SELECT
    a.account_id,
    a.currency,
    COALESCE(SUM(t.amount), 0) AS gross volume
COUNT(t.transaction_id) AS event_count
FROM accounts AS a
LEFT JOIN transactions AS t
    ON t.account_id = a.account_id
GROUP BY a.account_id, a.currency),
ranked_accounts AS (
  SELECT
    account_id,
    currency,
    gross_volume,
    event_count,
    DENSE_RANK() OVER (
    ORDER BY gross_volume DESC, account_id
    ) AS volume_quartile
  FROM account_volume
)
SELECT account_id,
        currency,
        gross_volume,
        event_count,
        volume_rank
        volume_quartile
FROM ranked_account
ORDER By gross_volume DESC, account_id;

SELECT
  transaction_id,
  account_id,
  tx_timestamp,
  tx_type,
  amount,
LAG(amount) OVER (
  PARTITION BY account_id
  ORDER BY tx_timestamp, transaction_id
  ) AS previous_event_amount
FROM transactions
ORDER BY account_id, tx_timestamp, transaction_id;

SELECT
  (SELECT COUNT(*)FROM accounts) AS
  classified_account_count, SELECT COUNT(*)
  FROM transactions) AS total_event_count;
