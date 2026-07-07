-- source: GIB.tq_gis.gin_xol_arrgm_csl_dedctble  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_code') AS xolcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_xas_code') AS xolcd_xas_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_xolor_code') AS xolcd_xolor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_xolcg_code') AS xolcd_xolcg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_xols_code') AS xolcd_xols_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_deductible_limit') AS xolcd_deductible_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xolcd_max_claim_limit') AS xolcd_max_claim_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_arrgm_csl_dedctble'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
