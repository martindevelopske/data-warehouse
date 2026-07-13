-- source: COP.tq_crm.tqc_account_passwords  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PWD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PWD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pwd_code')) AS pwd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PWD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PWD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_value')) AS pwd_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PWD_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PWD_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'pwd_user_code')) AS pwd_user_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PWD_USER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PWD_USER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_user_type')) AS pwd_user_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PWD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PWD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_created_date')) AS pwd_created_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_account_passwords'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
