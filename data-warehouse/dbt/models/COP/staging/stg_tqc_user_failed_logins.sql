-- source: COP.tq_crm.tqc_user_failed_logins  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UFL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_code')) AS ufl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_username')) AS ufl_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_BRANCH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UFL_BRANCH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_branch')) AS ufl_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_SYSTEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UFL_SYSTEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_system_code')) AS ufl_system_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_host')) AS ufl_host,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_LOGIN_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_LOGIN_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_login_time')) AS ufl_login_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_from')) AS ufl_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_ACCOUNT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_ACCOUNT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_account_status')) AS ufl_account_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UFL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_usr_code')) AS ufl_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UFL_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'UFL_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_ip')) AS ufl_ip,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_failed_logins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
