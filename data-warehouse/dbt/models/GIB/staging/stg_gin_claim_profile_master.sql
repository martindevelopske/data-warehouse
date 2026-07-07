-- source: GIB.tq_gis.gin_claim_profile_master  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofm_code') AS cprofm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofm_scl_code') AS cprofm_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprofm_prd_from') AS cprofm_prd_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprofm_prd_to') AS cprofm_prd_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cprofm_cla_code') AS cprofm_cla_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cprofm_gross_net') AS cprofm_gross_net,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_claim_profile_master'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
