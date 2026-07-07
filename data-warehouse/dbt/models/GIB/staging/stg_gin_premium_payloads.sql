-- source: GIB.tq_gis.gin_premium_payloads  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'code')     AS code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'payload')  AS payload,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_code') AS quot_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_premium_payloads'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
