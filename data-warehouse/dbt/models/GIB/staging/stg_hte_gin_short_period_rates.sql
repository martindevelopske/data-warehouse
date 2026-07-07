-- source: GIB.tq_gis.hte_gin_short_period_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_code')  AS spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_organization_code') AS spr_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prd_from') AS spr_prd_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prd_not_exceeding') AS spr_prd_not_exceeding,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_rate_div_factor') AS spr_rate_div_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wef')  AS spr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wet')  AS spr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_annual_prem_rate') AS spr_annual_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_version') AS spr_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_short_period_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
