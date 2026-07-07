-- source: GIB.tq_gis.gin_subcl_cover_ri_pool_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_code') AS scrpr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_scl_code') AS scrpr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_sclcovt_code') AS scrpr_sclcovt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_rein_rate') AS scrpr_rein_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_comm_rate') AS scrpr_comm_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_comm_vat_rate') AS scrpr_comm_vat_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scrpr_wef') AS scrpr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scrpr_wet') AS scrpr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_covt_code') AS scrpr_covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_pta_code') AS scrpr_pta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_rps_code') AS scrpr_rps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_max_limit') AS scrpr_max_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_division_factor') AS scrpr_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scrpr_rate_type') AS scrpr_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrpr_pool_rate_divisor') AS scrpr_pool_rate_divisor,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_subcl_cover_ri_pool_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
