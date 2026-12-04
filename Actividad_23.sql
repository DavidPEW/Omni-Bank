CREATE OR REPLACE FUNCTION core.fn_signed_amount(
 p_type core.tipo_transaccion, p_amount numeric)
RETURNS numeric LANGUAGE plpgsql
INMUTABLE
STRICT
AS $$
BEGIN
  IF p_amount <= 0 THEN
    RAISE EXEPTION 'El monto debe ser estrictamente
    positivo. Valor recibido: %', p_amount
     USING ERRCODE = '22023;
  END IF;

  CASE p_type
    WHEN 'DEPOSIT' THEN
       RETURN p_amount;
    WHEN 'WITHDRAWAL','TRASFER' THEN
       RETURN -p_amount;
    ELSE
       RAISE EXCEPTION 'tipo de transaccion
       no soportado: %', p_type
       USING ERRCODE = '22023';
    END CASE;
  END;
  $$;

SELECT core.fn_signed_amount('DEPOSIT',25)
AS flujo_deposito, core.fn_signed_amount('WITHDRAW'
,5) AS flujo_retiro, core.fn_signed_amount
('tranFER', 100) AS flujo_transferencia;

CREATE OR REPLACE PROCEDURE core.prc_
record_deposit(p_account_id uuid, p_amount numeric)
LANGUAJE plpgsql
AS $$
DECLARE
   v_status core.estado_cuenta;
  BEGIN
     IF p_account_id IS NULL THEN
        RAISE EXEPTION 'EL Identificador de
        cuenta (p_account_id) no puede ser nulo.'
        USING ERRCODE = '22004'; --null_value_notallowed
    ENDIF;

    IF p_amount IS NULL OR p_amount <=0 THEN
    RAISE EXEPTION 'EL monto del deposito
    debe ser mayor a cero. MONTO RECIBIDO %'
    ,amount USING ERRCODE '22023'; --invalid
    _parameter_value
    END IF;

SELECT status
    INTO v_status
    FROM core.accounts
    WHERE account_id = p_account_id
      FOR UPDATE;

IF NOT FOUND THEN
    RAISE EXEPTION 'NO existe la cuenta
    con ID: %, p_account_id
     USING ERRCODE = P0002; -- no_data_found
ENDIF;

IF v_status::text <> 'Active' THEN
  RAISE EXEPTION 'La cuenta % no esta
  activa (estado actual: %). No se permiten
  depositos.', p_account_id, v_status
    USING ERRCODE = 'P0001'; --raise_exeption
  END IF;

UPDATE core.accounts SET balance = balance +
  p_amount
WHERE account_id = p_account_id;

INSERT INTO core.transactions (account_id,
  tx_type, amount) VALUES(p_account_id,
  'DEPOSIT', p_amount);

  INSERT INTO core.transactions (account_id,
  tx_type, amount) VALUES (p_account_id,
  'DEPOSIT', p_amout);
  END;
  $$;

SELECT '1.ANTES' AS etapa, a.balance, COUNT(t.tx_id)
AS eventos FROM core.accounts a LEFT JOIN
core.transactions t USING (account_id)
WHERE a.account_number = 'ACCT-1001'
GROUP BY a.balance;

BEGEN;
  CALL core.prc_record_deposit(
    (SELECT account_id FROM core.accounts
    WHERE account_number = 'ACCT-1001'),
    25);

SELECT '2.DENTRO' AS etapa, a.balance,
COUNT(t.tx_id) AS eventos
  FROM core.accounts a
  LEFT JOIN core.transactions t using (account_id)
WHERE a.account_number = 'ACCT-1001'
GROUP BY a.balance;

SELECT t.tx_type, t.amount, core.fn_signed_amount
(t.tx_type, t.amount) AS flujo
  FROM core.transactions t
  JOIN core.accounts a USING (account_id)
  WHERE a.account_number = 'ACCT-1001'
  ORDER BY t.created_at DESC, t.tx_id DESC
  LIMIT 1;

  ROLLBACK;

SELECT '3.DESPUES' AS etapa, a.balance, COUNT
(t.tx_id) AS eventos
  FROM core.accounts a
  LEFT JOIN core.transactions t USING (account_id)
WHERE a.account_number = 'ACCT-1001';
GROUP By a.balance;
