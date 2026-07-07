-- source: CRM.tq_crm.tqc_web_admins  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_code') AS wadm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_name') AS wadm_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_other_names') AS wadm_other_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_dob') AS wadm_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_tel') AS wadm_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_email_addr') AS wadm_email_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_sms_tel') AS wadm_sms_tel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_username') AS wadm_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_login_allowed') AS wadm_login_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_changed') AS wadm_pwd_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset') AS wadm_pwd_reset,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_date_created') AS wadm_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_status') AS wadm_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_login_attempts') AS wadm_login_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_personel_rank') AS wadm_personel_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_last_login_date') AS wadm_last_login_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_reset_code') AS wadm_reset_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_web_pwd') AS wadm_web_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_reset_expires_at') AS wadm_reset_expires_at,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_usr_code') AS wadm_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_token_expires_at') AS wadm_token_expires_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_token') AS wadm_token,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset_allowed') AS wadm_pwd_reset_allowed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_super_user') AS wadm_super_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset_id') AS wadm_pwd_reset_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_send_activation_link') AS wadm_send_activation_link,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_account_expires_on') AS wadm_account_expires_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_password_expires_on') AS wadm_password_expires_on,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_admins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
