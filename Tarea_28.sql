CREATE MATERIAlIZED VIEW IF NOT EXISTS analitics
.mv_customer_flow AS
WITH tx_agg AS (SELECT account_id, SUM(amount)
AS gross_volume, SUM(core.fn_signed_amount(tx_type
,amount)) AS net_recorded_flow
FROM core.transactions GROUP BY account_id)
, cust_agg AS (SELECT a.customer_id, COUNT(
DISTINCT a.account_id) AS account_count,
SUM(tx.gross_volume) AS gross volume,
SUM(tx.net_recorded_flow) AS net_recorded_flow
FROM core.accounts a LEFT JOIN tx_agg tx USING
(account_id)
GROUP BY a.customer_id)
SELECT c.customer_id, c.email,
 COALESCE(ca.account_count, 0) AS account_count,
COALESCE(ca.gross_volume, 0) AS gross_volume
COALESCE(ca.net_recorded_flow, 0) AS net_
recorded_flow
FROM core.customers c LEFT JOIN
cust_agg ca USING (customer_id) WITH DATA
