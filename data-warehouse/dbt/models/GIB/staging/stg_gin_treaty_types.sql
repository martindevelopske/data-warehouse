-- source: GIB.tq_gis.gin_treaty_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trt_code')  AS trt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trt_sht_desc') AS trt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trt_desc') AS trt_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trt_level') AS trt_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
