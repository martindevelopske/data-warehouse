-- source: GIB.tq_gis.gin_court_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ct_code')   AS ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_name')  AS ct_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ct_shrt_desc') AS ct_shrt_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
