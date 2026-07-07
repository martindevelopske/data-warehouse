-- source: GIB.tq_gis.gin_motor_trade_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_code')  AS mts_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_ipu_code') AS mts_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_vehicle_covered') AS mts_vehicle_covered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_reg_no') AS mts_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_make') AS mts_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_cubic_capacity') AS mts_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_value') AS mts_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_body_type') AS mts_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_cover_type') AS mts_cover_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_itemno') AS mts_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_color') AS mts_color,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_qr_code') AS mts_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_qsr_code') AS mts_qsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mts_acc_limit') AS mts_acc_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_carry_capacity') AS mts_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mts_yr_manft') AS mts_yr_manft,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_trade_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
