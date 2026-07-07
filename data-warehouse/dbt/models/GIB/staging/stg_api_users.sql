-- source: GIB.tq_gis.api_users  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'user_id')   AS user_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_username') AS user_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_password') AS user_password,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'user_role_id') AS user_role_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
