-- source: GIB.tq_gis.gin_short_period_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prd_not_exceeding') AS spr_prd_not_exceeding,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_annual_prem_rate') AS spr_annual_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_rate_div_factor') AS spr_rate_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prd_from') AS spr_prd_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wef')  AS spr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wet')  AS spr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_code')  AS spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_approx_days') AS spr_approx_days,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_annual_period') AS spr_annual_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_covt_code') AS spr_covt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_short_period_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
