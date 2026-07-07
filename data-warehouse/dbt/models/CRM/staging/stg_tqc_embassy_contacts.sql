-- source: CRM.tq_crm.tqc_embassy_contacts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_code') AS accc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_cou_code') AS accc_cou_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_name') AS accc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_other_names') AS accc_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_dob') AS accc_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_tel') AS accc_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_email_addr') AS accc_email_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_sms_tel') AS accc_sms_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_username') AS accc_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd') AS accc_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_login_allowed') AS accc_login_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_changed') AS accc_pwd_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_reset') AS accc_pwd_reset,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_dt_created') AS accc_dt_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_status') AS accc_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_login_attempts') AS accc_login_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_personel_rank') AS accc_personel_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_last_login_date') AS accc_last_login_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'accc_created_by') AS accc_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_embassy_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
