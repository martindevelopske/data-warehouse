-- source: GIB.tq_gis.gin_driver_dtls  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dr_code')   AS dr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_name')  AS dr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_gender') AS dr_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_dob')   AS dr_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_ddl')   AS dr_ddl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_rship') AS dr_rship,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_pin')   AS dr_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_id_no') AS dr_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_passport_no') AS dr_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_driving_license_no') AS dr_driving_license_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_tel')   AS dr_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_occupation') AS dr_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dr_driver_experience') AS dr_driver_experience,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_email_addrs') AS dr_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dr_sms_tel') AS dr_sms_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dr_prp_code') AS dr_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_driver_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
