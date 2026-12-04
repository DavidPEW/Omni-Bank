CREATE OR REPlACE FUNCTION core.fn_account_tx
_count(p_account_id uuid)
RETURNS bigint
LANGUAGE plpgsql
STABlE
AS $$
DECLARE v_count bigint;
BEGIN
  SELECT COUNT(*) INTO v_count FROM core.
  transactions t WHERE t.account_id = p_account_id;
  RETURN COALESCE(v_count,0);
  END;
  $$;

SELECT a.account_number, core.fn_account_tx_count
(a.account_id)
FROM core.accounts a WHERE a.account_number IN
('ACCT-3002', 'ACCT-1001');

SELECT core.fn_account_tx_count('00000000-0000-
0000-0000-000000000000'::uuid);

SELECT a.account_number, core.fn_account_tx_count
(a.account_id), (SELECT COUNT COUNT(*) FROM core
.transactions t WHERE t.account_id = a.account_id)
FROM core.accounts a WHERE a.account_number
IN ('ACCT-3002', 'ACCT-1001');
