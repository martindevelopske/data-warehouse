-- source: GIB.tq_gis.gin_clm_payment_modes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_code')  AS cpm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_sht_desc') AS cpm_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_desc') AS cpm_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_min_amt') AS cpm_min_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpm_max_amt') AS cpm_max_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpm_default') AS cpm_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_payment_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
