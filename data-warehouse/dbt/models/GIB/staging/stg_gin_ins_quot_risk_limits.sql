-- source: GIB.tq_gis.gin_ins_quot_risk_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_code') AS insqrl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_insqr_code') AS insqrl_insqr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_qrl_code') AS insqrl_qrl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_quot_code') AS insqrl_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_sect_code') AS insqrl_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqrl_sect_sht_desc') AS insqrl_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_prem_rate') AS insqrl_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_prem_amt') AS insqrl_prem_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_min_premium') AS insqrl_min_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqrl_rate_type') AS insqrl_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqrl_rate_desc') AS insqrl_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_rate_div_factor') AS insqrl_rate_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_multiplier_rate') AS insqrl_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_multiplier_div_factor') AS insqrl_multiplier_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'insqrl_free_limit') AS insqrl_free_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'insqrl_remarks') AS insqrl_remarks,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ins_quot_risk_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
