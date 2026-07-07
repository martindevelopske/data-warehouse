-- source: GIB.tq_gis.gin_clm_drv_dtls_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_code') AS cdrt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_name') AS cdrt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_gender') AS cdrt_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_dob') AS cdrt_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_ddl') AS cdrt_ddl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_cmb_claim_no') AS cdrt_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_cmb_pol_batch_no') AS cdrt_cmb_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_rship') AS cdrt_rship,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_ipu_code') AS cdrt_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_pin') AS cdrt_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_id_no') AS cdrt_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_passport_no') AS cdrt_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_driving_license_no') AS cdrt_driving_license_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_tel') AS cdrt_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_occupation') AS cdrt_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_driver_experience') AS cdrt_driver_experience,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_third_party_self') AS cdrt_third_party_self,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_clmp_code') AS cdrt_clmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_module') AS cdrt_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_insured_driver') AS cdrt_insured_driver,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdrt_drt_code') AS cdrt_drt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_email_addrs') AS cdrt_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdrt_sms_tel') AS cdrt_sms_tel,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_drv_dtls_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
