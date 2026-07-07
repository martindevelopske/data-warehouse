-- source: GIB.tq_gis.tex_motor_private_schedule  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_id')    AS mps_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_carry_capacity') AS mps_carry_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_chasis_no') AS mps_chasis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_colour') AS mps_colour,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_cover_type') AS mps_cover_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_cubic_capacity') AS mps_cubic_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_make') AS mps_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_model') AS mps_model,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_yr_manft') AS mps_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_yr_reg') AS mps_yr_reg,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_risk_code') AS mps_risk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_motor_private_schedule'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
