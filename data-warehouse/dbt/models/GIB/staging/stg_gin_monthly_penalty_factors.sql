-- source: GIB.tq_gis.gin_monthly_penalty_factors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpf_pf_code') AS mpf_pf_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpf_pf_sht_desc') AS mpf_pf_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpf_period') AS mpf_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpf_rate')  AS mpf_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpf_agnt_code') AS mpf_agnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_monthly_penalty_factors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
