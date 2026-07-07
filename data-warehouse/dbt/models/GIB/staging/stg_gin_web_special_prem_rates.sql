-- source: GIB.tq_gis.gin_web_special_prem_rates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_code')  AS spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_scl_code') AS spr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_rate')  AS spr_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wef')  AS spr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_wet')  AS spr_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_bind_code') AS spr_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_alb_from') AS spr_alb_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_alb_to') AS spr_alb_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_division_factor') AS spr_division_factor,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_rate_type') AS spr_rate_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_sect_code') AS spr_sect_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_pcp_code') AS spr_pcp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_rate_desc') AS spr_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prem_minimum_amt') AS spr_prem_minimum_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_prorated_full') AS spr_prorated_full,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_prem_endos_minimum_amt') AS spr_prem_endos_minimum_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_ncd_level') AS spr_ncd_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_multiplier_rate') AS spr_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_multplier_div_fact') AS spr_multplier_div_fact,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spr_section_type') AS spr_section_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_section_min_limit') AS spr_section_min_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spr_cur_code') AS spr_cur_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_special_prem_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
