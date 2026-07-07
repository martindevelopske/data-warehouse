-- source: GIB.tq_gis.gin_web_motor_comp_values  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wmvc_code') AS wmvc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wmvc_quot_code') AS wmvc_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wmcv_qp_code') AS wmcv_qp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wmcv_qr_code') AS wmcv_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wmcv_input_val') AS wmcv_input_val,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_motor_comp_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
