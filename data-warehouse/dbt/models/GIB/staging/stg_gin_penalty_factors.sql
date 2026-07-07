-- source: GIB.tq_gis.gin_penalty_factors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pf_code')   AS pf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pf_sht_desc') AS pf_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pf_desc')  AS pf_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_penalty_factors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
