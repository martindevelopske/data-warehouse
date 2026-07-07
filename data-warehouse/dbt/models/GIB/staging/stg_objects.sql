-- source: GIB.tq_gis.objects  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_id')   AS obj_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_type') AS obj_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_help') AS obj_help,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_label') AS obj_label,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'objects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
