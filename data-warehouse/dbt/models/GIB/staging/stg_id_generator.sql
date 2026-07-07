-- source: GIB.tq_gis.id_generator  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gen_name') AS gen_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gen_value') AS gen_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'id_generator'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
