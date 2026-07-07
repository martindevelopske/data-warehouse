-- source: GIB.tq_gis.gin_sec_short_period_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_prd_not_exceeding') AS secspr_prd_not_exceeding,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_annual_prem_rate') AS secspr_annual_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_rate_div_factor') AS secspr_rate_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_prd_from') AS secspr_prd_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'secspr_wef') AS secspr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'secspr_wet') AS secspr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_code') AS secspr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_sec_sect_code') AS secspr_sec_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secspr_sec_scl_code') AS secspr_sec_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sec_short_period_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
