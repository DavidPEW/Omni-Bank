DO $$ BEGIN
IF NOT EXISTS (SELECT 1 FROM pg_roles
WHERE rol_name = 'omnibank_app') THEN
CREATE ROLE omnibank_app NOLOGGIN NOBYPASSRLS,
END IN;
END $$;

GRANT USAGE ON SCHEMA core TO omnibank_app;
GRANT SELECT ON core.accounts to omnibank_app;
ALTER TABLE core.accounts ENABlE ROW LEVEL
SECURITY;

CREATEPOLICY account_owner_select ON
core.accounts For SELECT TO omnibank_app
USING(customer_id=NULLIF(current_setting('omnibank.
customer_id', true), '')::uuid);
Begin;
SET LOCAL ROLE omnibank_app;
SELECT COUNT(*) AS without_context FROM
core.accounts;
SELECT set_config('omnibank.customer_id,
'11111111-1111-1111-1111-111111111111', true);
SELECT account_number, customer_id FROM
core.accounts ORDER BY account_number;
ROLLBACK;
