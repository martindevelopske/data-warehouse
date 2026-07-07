-- source: GIB.tq_gis.gin_premium_factors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prf_code')  AS prf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prf_sht_desc') AS prf_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'prf_desc') AS prf_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_premium_factors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
