-- source: GIB.tq_gis.gin_pool_treaty_arrangements  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pta_code')  AS pta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pta_sht_desc') AS pta_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pta_desc') AS pta_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pool_treaty_arrangements'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
