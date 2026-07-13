-- source: COP.tq_crm.tqc_user_v6_auth_updates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UVAU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uvau_code')) AS uvau_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_email')) AS uvau_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_PWD_ENCYPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_PWD_ENCYPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_pwd_encypt')) AS uvau_pwd_encypt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_ENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_ENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_entity_type')) AS uvau_entity_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_user_name')) AS uvau_user_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_pwd')) AS uvau_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_status')) AS uvau_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_TEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_tel')) AS uvau_tel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UVAU_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uvau_usr_code')) AS uvau_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UVAU_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'UVAU_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_username')) AS uvau_username,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_v6_auth_updates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
