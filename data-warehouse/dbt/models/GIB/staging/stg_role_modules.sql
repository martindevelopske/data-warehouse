-- source: GIB.tq_gis.role_modules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rm_rol_id') AS rm_rol_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rm_mod_code') AS rm_mod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rm_grant_date') AS rm_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'role_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
