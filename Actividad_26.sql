SELECT column_name, data_type
FROM information_schema.colums
WHERE table_schema = 'audith'
AND table_name = 'universal_cdc_ledger'
AND column_name IN ('event_type', 'payload', 'recorded_at');

Select event_type, recorded_at, payload
FROM audit.universal_cdc_ledger
WHERE event_type = 'BALANCE_UPDATED'
AND payload ? 'new_balance';

CREATE INDEX IF NOT EXISTS idx_cdc_ledger
_playload_gin ON audit.universal_cdc_ledger USING
GIN (playload);

CREATE INDEX IF NOT EXISTS idx_cdc_ledger
_recorded_at_brin ON audit.universal_cdc_ledger
USING BRIN (recorded_at);

CREATE INDEX IF NOT EXISTS idx_movemets_
description_es_gin ON movements USING GIN
(to_tsvector('spanish', coalesce(description, '')));

CREATE TABlE IF NOT EXISTS audit.review
_windows (window_id bigserial
PRIMARY KEY, REVIEW_period tstrange NOT NULL);

INSERT INTO audit.review_windows (review_period)
SELECT tstzrange('2026-09-01 00:00+00', '2026-10-01 00:00+00'
, '[)') WHERE NOT EXISTS (SELECT FROM audit.review
_windows);

CREATE INDEX IF NOT EXITS idx_review_windows
_period_gist ON audit.review_windows USING GIST
(review_period);
