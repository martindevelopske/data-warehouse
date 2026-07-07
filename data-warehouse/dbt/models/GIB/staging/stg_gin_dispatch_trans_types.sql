-- source: GIB.tq_gis.gin_dispatch_trans_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dtr_code')  AS dtr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dtr_trans_code') AS dtr_trans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dtr_dd_code') AS dtr_dd_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_dispatch_trans_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
