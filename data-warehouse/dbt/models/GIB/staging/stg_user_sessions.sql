-- source: GIB.tq_gis.user_sessions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'session_id') AS session_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_code') AS user_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_login') AS last_login,
  JSONExtractString(if(op = 'd', before_data, after_data), 'login_date') AS login_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'expires_at') AS expires_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'user_sessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
