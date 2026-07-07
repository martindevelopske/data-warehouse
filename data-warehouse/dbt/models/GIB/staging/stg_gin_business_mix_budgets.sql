-- source: GIB.tq_gis.gin_business_mix_budgets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_code')  AS bmb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_motor_percentage') AS bmb_motor_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_non_motor_percentage') AS bmb_non_motor_percentage,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_motor_amount') AS bmb_motor_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_non_motor_amount') AS bmb_non_motor_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_brn_code') AS bmb_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bmb_gby_code') AS bmb_gby_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_business_mix_budgets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
