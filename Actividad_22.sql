CREATE OR REPlACE FUNCTION core.fn_
  customer_gross(p_customer_id uuid)
RETURNS numeric
LANGUAGE plpgsql
STABlE AS $$
DEClARE v_sum numeric;
BEGIN SELECT COALESCE(SUM(t.amount),0) INTO
v_sum FROM core.accounts a JOIN core.transaction t
ON t.account_id = a.account_id
WHERE a.customer_id = p_customer_id;
RETURN COALESCE(v_sum,0);
END;
$$;

SELECT c.full_name, core.fn_customer_gross(c.customer_id)
FROM core.customers c WHERE c.full_name ILIKE
'John%' OR c.full_name ILIKE 'Humberto%';

SELECT core.fn_customer_gross('00000000-0000-000
-0000-000000000000'::uuid);

SELECT c.full_name, core.fn_customer_gross(c.customer_id),
COALESCE(SUM(t.amount,0)
FROM core.customers c
LEFT JOIN core.accounts a ON a.customer_id
  = c.customer_id
LEFT JOIN core.transactions t ON t.account_id =
a.account_id
WHERE c.full_name ILIKE 'John%' OR c.full_name
ILIKE 'Humberto%'
GROUP BY c.customer_id, c.full_name;
