-- source: GIB.tq_gis.gin_web_report_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpty_code') AS prpty_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prpty_scl_code') AS prpty_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpty_name') AS prpty_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prpty_type') AS prpty_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_report_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
