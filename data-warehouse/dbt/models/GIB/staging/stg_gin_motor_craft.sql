-- source: GIB.tq_gis.gin_motor_craft  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcft_code') AS plcft_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcft_ipu_code') AS plcft_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcft_body_type') AS plcft_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcft_hull') AS plcft_hull,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcft_speed') AS plcft_speed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'plcft_motor') AS plcft_motor,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcft_value') AS plcft_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'plcft_outer_value') AS plcft_outer_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_craft'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
