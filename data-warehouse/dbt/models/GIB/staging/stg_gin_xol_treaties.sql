-- source: GIB.tq_gis.gin_xol_treaties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xol_code')  AS xol_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xol_desc') AS xol_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xol_type') AS xol_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_treaties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
