-- source: COP.tq_crm.tqc_web_admins  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WADM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_code')) AS wadm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_name')) AS wadm_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_OTHER_NAMES'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_other_names')) AS wadm_other_names,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_dob')) AS wadm_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_tel')) AS wadm_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_email_addr')) AS wadm_email_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_SMS_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_sms_tel')) AS wadm_sms_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_username')) AS wadm_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_LOGIN_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_LOGIN_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_login_allowed')) AS wadm_login_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PWD_CHANGED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_changed')) AS wadm_pwd_changed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset')) AS wadm_pwd_reset,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_date_created')) AS wadm_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_status')) AS wadm_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WADM_LOGIN_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_login_attempts')) AS wadm_login_attempts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PERSONEL_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_personel_rank')) AS wadm_personel_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_LAST_LOGIN_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_LAST_LOGIN_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_last_login_date')) AS wadm_last_login_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_RESET_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_RESET_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_reset_code')) AS wadm_reset_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_WEB_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_WEB_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_web_pwd')) AS wadm_web_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_RESET_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_RESET_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_reset_expires_at')) AS wadm_reset_expires_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WADM_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wadm_usr_code')) AS wadm_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_TOKEN_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_TOKEN_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_token_expires_at')) AS wadm_token_expires_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_token')) AS wadm_token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET_ALLOWED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset_allowed')) AS wadm_pwd_reset_allowed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_SUPER_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_SUPER_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_super_user')) AS wadm_super_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PWD_RESET_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_pwd_reset_id')) AS wadm_pwd_reset_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_SEND_ACTIVATION_LINK'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_SEND_ACTIVATION_LINK'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_send_activation_link')) AS wadm_send_activation_link,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_ACCOUNT_EXPIRES_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_ACCOUNT_EXPIRES_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_account_expires_on')) AS wadm_account_expires_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WADM_PASSWORD_EXPIRES_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'WADM_PASSWORD_EXPIRES_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'wadm_password_expires_on')) AS wadm_password_expires_on,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_admins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
