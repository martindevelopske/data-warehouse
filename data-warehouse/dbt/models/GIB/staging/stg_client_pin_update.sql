-- source: GIB.tq_gis.client_pin_update  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'correct_pin') AS correct_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'current_pin') AS current_pin,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'client_pin_update'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
