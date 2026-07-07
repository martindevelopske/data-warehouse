-- source: GIB.tq_gis.api_user_roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'role_id')   AS role_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'role_name') AS role_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
