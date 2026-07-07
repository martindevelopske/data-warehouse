-- source: GIB.tq_gis.roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rol_id')   AS rol_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rol_name') AS rol_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rol_crt_date') AS rol_crt_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
