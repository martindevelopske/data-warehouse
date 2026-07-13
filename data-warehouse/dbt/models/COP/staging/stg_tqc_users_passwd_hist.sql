-- source: COP.tq_crm.tqc_users_passwd_hist  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrph_code')) AS usrph_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPH_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRPH_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrph_usr_code')) AS usrph_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRPH_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRPH_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrph_usr_username')) AS usrph_usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd')) AS usr_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_change_dt')) AS usr_pwd_change_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_pwd_change_by')) AS usr_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'tqc_users_passwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
