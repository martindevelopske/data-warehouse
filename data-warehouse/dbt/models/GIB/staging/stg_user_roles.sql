-- source: GIB.tq_gis.user_roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ur_usr_id') AS ur_usr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ur_rol_id') AS ur_rol_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ur_cr_date') AS ur_cr_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ur_usr_rol_status') AS ur_usr_rol_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
