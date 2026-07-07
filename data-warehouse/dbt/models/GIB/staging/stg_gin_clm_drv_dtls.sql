-- source: GIB.tq_gis.gin_clm_drv_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_code')  AS cdr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_name') AS cdr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_gender') AS cdr_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_dob')  AS cdr_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_ddl')  AS cdr_ddl,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_cmb_claim_no') AS cdr_cmb_claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_cmb_pol_batch_no') AS cdr_cmb_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_rship') AS cdr_rship,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_ipu_code') AS cdr_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_pin')  AS cdr_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_id_no') AS cdr_id_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_passport_no') AS cdr_passport_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_driving_license_no') AS cdr_driving_license_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_tel')   AS cdr_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_occupation') AS cdr_occupation,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_driver_experience') AS cdr_driver_experience,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_third_party_self') AS cdr_third_party_self,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_clmp_code') AS cdr_clmp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_email_addrs') AS cdr_email_addrs,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_sms_tel') AS cdr_sms_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdr_dr_code') AS cdr_dr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_module') AS cdr_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdr_insured_driver') AS cdr_insured_driver,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_drv_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
