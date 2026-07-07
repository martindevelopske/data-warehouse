-- source: GIB.tq_gis.gin_motor_accessories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mba_code')  AS mba_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mba_item') AS mba_item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mba_item_desc') AS mba_item_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_accessories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
