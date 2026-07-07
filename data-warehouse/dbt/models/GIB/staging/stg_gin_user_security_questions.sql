-- source: GIB.tq_gis.gin_user_security_questions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'useq_code') AS useq_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'useq_useq_code') AS useq_useq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'useq_answer') AS useq_answer,
  JSONExtractString(if(op = 'd', before_data, after_data), 'useq_date_updated') AS useq_date_updated,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'useq_clnt_code') AS useq_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_user_security_questions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
