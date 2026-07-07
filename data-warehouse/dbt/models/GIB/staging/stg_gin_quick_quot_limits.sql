-- source: GIB.tq_gis.gin_quick_quot_limits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_code') AS qqtl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_qqtn_code') AS qqtl_qqtn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_sect_code') AS qqtl_sect_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_sect_sht_desc') AS qqtl_sect_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_limit_amt') AS qqtl_limit_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_prem_rate') AS qqtl_prem_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_prem_amt') AS qqtl_prem_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_sect_type') AS qqtl_sect_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_min_premium') AS qqtl_min_premium,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_rate_type') AS qqtl_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_rate_desc') AS qqtl_rate_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_rate_div_factor') AS qqtl_rate_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_multiplier_rate') AS qqtl_multiplier_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_multiplier_div_factor') AS qqtl_multiplier_div_factor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_free_limit') AS qqtl_free_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_compute') AS qqtl_compute,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qqtl_si_limit_type') AS qqtl_si_limit_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_si_rate') AS qqtl_si_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_annual_prem') AS qqtl_annual_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_qqtn_no') AS qqtl_qqtn_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qqtl_scl_code') AS qqtl_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quick_quot_limits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
