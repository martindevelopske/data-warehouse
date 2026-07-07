-- source: GIB.tq_gis.gin_clm_recovery_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crt_code')  AS crt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_sht_desc') AS crt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_name') AS crt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_desc') AS crt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crt_third_party') AS crt_third_party,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_recovery_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
