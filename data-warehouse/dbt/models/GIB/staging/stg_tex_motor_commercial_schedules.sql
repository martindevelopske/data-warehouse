-- source: GIB.tq_gis.tex_motor_commercial_schedules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_code') AS tmcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_carry_capacity') AS tmcs_carry_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmcs_chasis_no') AS tmcs_chasis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmcs_colour') AS tmcs_colour,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmcs_cover_type') AS tmcs_cover_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_cubic_capacity') AS tmcs_cubic_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmcs_make') AS tmcs_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmcs_model') AS tmcs_model,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_yr_manft') AS tmcs_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_yr_reg') AS tmcs_yr_reg,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmcs_risk_code') AS tmcs_risk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_motor_commercial_schedules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
