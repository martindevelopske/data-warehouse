-- source: GIB.tq_gis.gin_web_motor_certs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_no')   AS cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_pol_no') AS cer_pol_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_clnt_name') AS cert_clnt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_insured_name') AS cert_insured_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_address') AS cert_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_tel_no') AS cert_tel_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_email') AS cert_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_cover_type') AS cert_cover_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_wef') AS cert_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_wet') AS cert_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_si')   AS cert_si,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_car_reg_no') AS cert_car_reg_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_car_make_type') AS cert_car_make_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_car_engine_no') AS cert_car_engine_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_car_chasis_no') AS cert_car_chasis_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_car_yr_manu') AS cert_car_yr_manu,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_car_color') AS cert_car_color,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_printed_count') AS cert_printed_count,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cert_qr_code') AS cert_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cert_printed_date') AS cert_printed_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_motor_certs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
