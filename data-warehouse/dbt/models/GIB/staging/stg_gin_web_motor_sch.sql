-- source: GIB.tq_gis.gin_web_motor_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_ipu_code') AS mps_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_reg_no') AS mps_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_make') AS mps_make,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_cubic_capacity') AS mps_cubic_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_yr_manft') AS mps_yr_manft,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_carry_capacity') AS mps_carry_capacity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_value') AS mps_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_body_type') AS mps_body_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_cover_type') AS mps_cover_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_itemno') AS mps_itemno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_chasis_no') AS mps_chasis_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_engine_no') AS mps_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_color') AS mps_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_logbook') AS mps_logbook,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_acc_limit') AS mps_acc_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_itmno_code') AS mps_itmno_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_waiver_1st_amt') AS mps_waiver_1st_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_car_hire') AS mps_car_hire,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_covt_code') AS mps_covt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_add_edit') AS mps_add_edit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_motor_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
