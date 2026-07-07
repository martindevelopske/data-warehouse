-- source: GIB.tq_gis.hte_gin_tax_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_amount') AS taxr_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_code') AS taxr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_division_factor') AS taxr_division_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_min_amt') AS taxr_min_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_organization_code') AS taxr_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_range_from') AS taxr_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_range_to') AS taxr_range_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_round_nxt') AS taxr_round_nxt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_scl_code') AS taxr_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_wef') AS taxr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_wet') AS taxr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'taxr_rate') AS taxr_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_application_lvl') AS taxr_application_lvl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_cal_mode') AS taxr_cal_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_multiplier_applicable') AS taxr_multiplier_applicable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_rate_desc') AS taxr_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_rate_type') AS taxr_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_risk_pol_level') AS taxr_risk_pol_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_tax_type') AS taxr_tax_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_tl_lvl_code') AS taxr_tl_lvl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taxr_trnt_code') AS taxr_trnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_tax_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
