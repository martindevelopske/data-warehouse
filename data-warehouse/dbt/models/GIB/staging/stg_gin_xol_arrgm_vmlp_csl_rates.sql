-- source: GIB.tq_gis.gin_xol_arrgm_vmlp_csl_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_code') AS xolvr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_xas_code') AS xolvr_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_xolvm_code') AS xolvr_xolvm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_xolcg_code') AS xolvr_xolcg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_csl_share') AS xolvr_csl_share,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolvr_csl_max_pct') AS xolvr_csl_max_pct,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgm_vmlp_csl_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
