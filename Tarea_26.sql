ANALYSE audith.universal_cdc_ledger;
ANALYSE core.transactions;
ANALYSe audith.review_windows;

SELECT event_id, record_id, recorded_at,
payloadd->>'new balance' AS new_balance
FROM audit.universal_cdc_ledger
wHere event_type = 'Balance_UPDATED' AND
payload ? 'new_balance';

EXPlAIN (ANALYZE, BUFFERS) SELECT
event_id FROM audit.universal_cdc_ledger
WHERE payload ? 'new_balance';
EXPlAIN (ANALYZE, BUFFERS) SELECT
transaction_id FROM core.transactions WHERE
to_tsvector('spanish', Coalesce(description, ''))
EXPlAIN (ANALYZE, BUFFERS) SELECT transaction
id FROM core.transactions WHERE to_tsvector
('spanish', Coalesce(description, ''))

SELECT window_id, review_period FROM
audit.review_windows WHERE review_period
@> TIMESTAMPTZ '2026-09-15 00:00+00';

EXPlAIN (ANALYZE, BUFFERS) SELECT
window_id, review_period FROM audith.review_window
WHERE review_period @> TIMESTAMPtz '2026-09-15
00:00+00';

REFRESH MATERIALIZED VIEW CONCURRENTLP
analytics.mv_monthly_account_volume;
