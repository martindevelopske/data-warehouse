-- source: GIB.tq_gis.memo_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'memo_element') AS memo_element,
  JSONExtractString(if(op = 'd', before_data, after_data), 'memo_value') AS memo_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'memo_user') AS memo_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'memo_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
