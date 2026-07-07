-- source: GIB.tq_gis.api_quot_risk_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrd_code')  AS qrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrd_qr_code') AS qrd_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_make_desc') AS qrd_make_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_model_desc') AS qrd_model_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_bodytype') AS qrd_bodytype,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_engine_no') AS qrd_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_chassisno') AS qrd_chassisno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_log_no') AS qrd_log_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qrd_yom')   AS qrd_yom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_cubic_capacity') AS qrd_cubic_capacity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_fuel_type') AS qrd_fuel_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_colour') AS qrd_colour,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qrd_seat_capapacity') AS qrd_seat_capapacity,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_quot_risk_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
