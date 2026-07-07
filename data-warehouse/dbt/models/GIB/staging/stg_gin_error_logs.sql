-- source: GIB.tq_gis.gin_error_logs  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'el_code')   AS el_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'el_error_code') AS el_error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'el_error_message') AS el_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'el_user')  AS el_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'el_error_date') AS el_error_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'el_pwl_code') AS el_pwl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_error_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
