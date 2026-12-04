CREATE OR REPLACE FUCTION audit.fn_guard_
immutable_transaction()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  RAISE EXCEPTION 'REGLA DE HISTORIAL
  INMUTABLE: no se permite % sobre movimientos
  existentes en core.transactions (transaction_id=%)',
  TG_OP,
  COALESCE(OLD.transaction_id::text, 'desconocido')
  USING ERRCODE = 'P0001';
  END;
  $$;

  DROP TRIGGER IF EXISTS trg_guard_immutable
  _transactions ON core.transactions;

  CREATE TRIGGER trg_guard_immutable_transactions
  BEFORE UPDATE OR DELETE ON core.transactions
  FOR EACH ROW
  EXECUTE FUCTION audit.fn_guard_immutable
  _transactions();

  SELECT *
  FROM core.transactions
  WHERE transactions_id = '10000000-0000-0000-000
  -000000000001';

  DO $$
    BEGIN
      UPDATE core.transactions
        SET amount = 999
      WHERE transaction_id = '10000000-0000-0000
      -0000-000000000001';
EXCEPTION
  WHEN raise_exception THEN
    RAISE NOTICE 'Excepción UPDATE capturada
    -> SQLSTATE: %, Mensaje: %', SQLSTATE: %, Mensaje: %',
    SQLSTATE, SQLERRM;
    END;
    $$;

    SELECT
      transaction_id, account_id, amount, tx_type
    FROM core.transactions
    WHERE transaction_id = '10000000-0000-0000-0000-000000000002';
