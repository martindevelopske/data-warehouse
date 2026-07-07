-- source: GIB.tq_gis.gin_xol_prem_error_logs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trans_no')  AS trans_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batch_no')  AS batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prrd_code') AS prrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_code')  AS ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'year')      AS year,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_prem_error_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
