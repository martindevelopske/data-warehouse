-- source: COP.tq_crm.tqc_embassy_contacts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_code')) AS accc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCC_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_cou_code')) AS accc_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_name')) AS accc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_other_names')) AS accc_other_names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_dob')) AS accc_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_tel')) AS accc_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_email_addr')) AS accc_email_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_sms_tel')) AS accc_sms_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_username')) AS accc_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd')) AS accc_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_LOGIN_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_LOGIN_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_login_allowed')) AS accc_login_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_changed')) AS accc_pwd_changed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_reset')) AS accc_pwd_reset,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_DT_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_DT_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_dt_created')) AS accc_dt_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_status')) AS accc_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCC_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accc_login_attempts')) AS accc_login_attempts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_personel_rank')) AS accc_personel_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_LAST_LOGIN_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_LAST_LOGIN_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_last_login_date')) AS accc_last_login_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_created_by')) AS accc_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_embassy_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
