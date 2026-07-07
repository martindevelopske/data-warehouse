-- source: GIB.tq_gis.gin_risk_profile_master  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofm_code') AS rprofm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofm_scl_code') AS rprofm_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_prd_from') AS rprofm_prd_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_prd_to') AS rprofm_prd_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_gross_net') AS rprofm_gross_net,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofm_cla_code') AS rprofm_cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_date') AS rprofm_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_range_type') AS rprofm_range_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofd_rng_prof_id') AS rprofd_rng_prof_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_profile_type') AS rprofm_profile_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofm_rei_code') AS rprofm_rei_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofm_covt_code') AS rprofm_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_date_type') AS rprofm_date_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofm_exclude_fronting') AS rprofm_exclude_fronting,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_profile_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
