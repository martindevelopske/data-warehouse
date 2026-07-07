-- source: GIB.tq_gis.gin_motor_body_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbt_code')  AS mbt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbt_body_type') AS mbt_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbt_body_type_desc') AS mbt_body_type_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_body_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
