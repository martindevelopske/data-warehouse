-- source: GIB.tq_gis.gin_ri_pool_subcl_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_code') AS rpscp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_scl_code') AS rpscp_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_sspr_code') AS rpscp_sspr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_per_code') AS rpscp_per_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_pta_code') AS rpscp_pta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_claims_rate') AS rpscp_claims_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpscp_covt_code') AS rpscp_covt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ri_pool_subcl_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
