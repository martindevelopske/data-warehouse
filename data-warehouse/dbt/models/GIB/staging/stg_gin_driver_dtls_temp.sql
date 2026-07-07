-- source: GIB.tq_gis.gin_driver_dtls_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drt_code')  AS drt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_name') AS drt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_gender') AS drt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_dob')  AS drt_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_ddl')  AS drt_ddl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_rship') AS drt_rship,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_pin')  AS drt_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_id_no') AS drt_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_passport_no') AS drt_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_driving_license_no') AS drt_driving_license_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_tel')  AS drt_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_occupation') AS drt_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drt_driver_experience') AS drt_driver_experience,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_email_addrs') AS drt_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'drt_sms_tel') AS drt_sms_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drt_prp_code') AS drt_prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drt_dr_code') AS drt_dr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_driver_dtls_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
