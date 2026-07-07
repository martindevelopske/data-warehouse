-- source: GIB.tq_gis.gin_pending_web_payments_44  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_code') AS gpw_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gpw_trans_amt') AS gpw_trans_amt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pending_web_payments_44'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
