-- source: GIB.tq_gis.gin_cert_cancel_reason_270125  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rccr_code') AS rccr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rccr_reason') AS rccr_reason,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_cancel_reason_270125'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
