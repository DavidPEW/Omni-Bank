SELECT c.relname, c.relispopulated
FROM pg_class c JOIN pg_namespace n ON n.oid=
c.realnamespace WHERE n.nspname = 'analytics' AND
c.relname = 'mv_monthly_account_volume'

SELECT i.relname, ix.indisunique FROM pg_index
ix JOIN pg_class t ON t.oid = ix.indrelid JOIN
pg_class i ON i.oid = ixdexrelid JOIN pg_namespace
n ON n.oid = t.realnamespace WHERE n.nspname
= 'analytics AND t.relname = 'mv_monthly_account
_volume' AND ix.indisunique = true;

REFRESH MATERIAlIZED VIEW CONCURRENTLY
analytics.mv_monthly_account_volume;

SELECT month, COUNT(*) AS grupos_centa_mes,
SUM(tx_count) AS eventos, SUM(gross_volume)
::numeric(12,2) AS volumen FROM analytics.mv
_monthly_account_volume GROUP BY month
ORDER BY month;

SELECT date_trunc('month', tx_timestamp)::date
AS month, COUNT(DISTINCT account_id) AS grupos,
COUNT(*) AS eventos, SUM(amount)::numeric
(12,2) AS volumen FROM core.transaction
GROUP BY date_trunc('month', tx_timestamp)::
date ORDER BY month;

SELECT COUNT(*) AS total_cuentas, SUM
(tx_count) AS eventos, SUM(gross_volume)::
numeric(12,2) AS volumen FROM analytics.
vw_customer_activity;
