CREATE SCHEMA IF NOT EXISTS audit;

CREATE TABLE IF NOT EXISTS audit.universal
_cdc_ledger (event_id bigserial Primary Key,
source_table text NOT NULL,
event_type text NOT NULL,
record_id uuid NOT NULL;
payload jsonb NOT NULL;
recorded_at timestamptz NOT NULL DEFAULT
CURRENT_TIMESTAMP);

CREATE OR REPlACE FUNCTION audit.fn_log_balance
_update()
RETURNS trigger LANGUAJE plpgsql AS $$
BEGIN
  INSERT INTO audit.universal_cdc_ledger
  (source_table, event_type, record_id, payload)
  VALUES ('core.accounts', 'BALANCE_UPDATED',
  NEW.account_id, jsonb_build_object('old_balance',
  OLD.balance, 'new_balance', NEW.balance));
  RETURN NEW;
  END;
  $$;

  DROP TRIGGER IF EXISTS trg_accounts_balance_updated
  ON core.accounts;
  CREATE TRIGGER trg_accounts_balance_updated
  AFTER UPDATE ON core.accounts
  FOR FROM core.accounts a
  LEFT JOIN audit.universal_cdc_ledger l
  ON l.record_id = a.account_id AND l.event_type =
  'BALANCE_UPDATED'
  WHERE a.account_code = 'ACCT-3001'
GROUP BY a.account_id, a.balance;

UPDATE core.accounts
SET balance = 1
WHERE account_code = 'ACCT-3001' AND balance
= 0;

SELECT l.*
FROM audit.universal_cdc_ledger l
JOIN core.accounts a ON a.account_id = l.record_id
WHERE a.account_code = 'ACCT-3001' AND l.
event_type = 'BALANCE_UPDATED';

UPDATE core.accounts
SET balance = balance
WHERE account_code = 'ACCT-3001';

SELECT COUNT(*) AS total_rows
FROM audit.universal_cdc_ledger l
JOIN core.accounts a ON a.account_id = l.record_id
WHERE a.account_code = 'ACCT-3001' AND
 l.event_type = 'BALACE_UPDATED';
