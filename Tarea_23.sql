CREATE OR REPlACE PROCEDURE core.prc_record
_withdrawal (p_account_id uuid, p_amount numeric)
LANGUAGE plpgsql
AS $$
DEClARE
    v_balance numeric;
    v_status core.estado_cuenta;
BEGIN
  IF p_account_id IS NUll OR p_amount IS NULL OR
  p_amount <=0 THEN
  RAISE EXEPTION 'Cuenta valida y monto
  estrictamente positivo son requeridos (monto:%).',
  p_amount USING ERRCODE ='22023';
  END IF;

SELECT balance, status
  INTO v_balance, v_status
  FROM core.accounts
  WHERE account_id = p_account_id
  FOR UPDATE;

IF NOT FOUND THEN
    RAISE EXEPTION 'CUENTA no encontrada: %',
    p_account_id
    USING ERRCODE = 'P0002';
END IF;

IF v_status::text <>'ACTIVE' THEN
    RAISE EXEPTION 'Fondos insuficientes. Saldos
    disponible: %, retiro solicitado: %', v_balance, p_amount
    Using errorCODE ='P0001';
  ENDIF;

IF v_balance < p_amount THEN
    RAISE EXEPTION 'FONDOS insuficientes. Saldo
    disponible: %, retiro solicitado: %', v_balance, p_amount
    USING ERRCODE = 'P0001';
  END IF;

UPDATE core.accounts
    SET balance = balance - p_amount
  WHERE account_id = p_account_id
    AND balance = p_amount;

INSERT INTO core.transactions (account_id, tx_type,
amount)
VALUES (p_account_id, 'WITHDRAWAL', p_amount);
END;
$$;

DO $$
DECLARE
    v_acct_id uuid;
BEGIN
    SELECT account_id FROM core.accounts
    WHERE account_number = 'ACCT-1001';
    CALL core.prc_record_withdrawal(v_acct_id,5000);
EXCEPTION
    WHEN OTHERS THEN
    RAISE NOTICE 'Rechazo esperado capturado: %
    [SQLSTATE: %]', SQLERRM, SQLSTATE;
END $$;

SELECT 'TRAS RECHAZO' AS prueba, a.account
_number, a.balance, Count(t.tx_id) AS total_eventos
FROM core.accounts a
LEFT JOIN core.transactions t ON t.account_id
= a.account_id
WHERE a.account_number = 'ACCT-1001'
GROUP BY a.account_number, a.balance;

BEGIN;
DO $$
DECLARE v_acct_id uuid;
Begin
  SELECT account_id INTO v_acct_id FROM
  core.accounts WHERE account_number = 'ACCT-1001';
  CALL core.prc_record_withdrawal(v_acct_id,50);
END $$;

SELECT 'DENTRO DE TX' AS prueba, a.account_number,
a.balance, COUNT(t.tx_id) AS total_eventos
  FROM core.accounts a
  LEFT JOIN core.transactions t ON t.account_id =
  a.account_id
  WHERE a.account_number = 'ACCT-1001'
  GROUP BY a.account_number, a.balance;

SELECT t.tx_id, t.tx_type, t.amount, core.fn_signed_amount
(t.tx_type, t.amount) AS flujo_neto
  FROM core.transactions t
  JOIN core.accounts a ON a.account_id = t.account_id
  WHERE a.account_number = 'ACCT-1001'
  ORDER BY t.created_at DESC, t.tx_id DESC
  LIMIT 1;
  ROllBACK

SELECT 'TRAS ROLLBACK' AS prueba, a.account_number,
a.balance, COUNT(t.tx_id) AS total_eventos
  FROM core.accounts a
  LEFT JOIN core.transactions t ON t.account_id =
  a.account_id
  WHERE a.account_number = 'ACCT-1001'
  GROUP BY a.account_number, a.balance;
