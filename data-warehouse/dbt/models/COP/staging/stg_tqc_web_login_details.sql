-- source: COP.tq_crm.tqc_web_login_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ld_code')) AS ld_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_SYS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_SYS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_sys_name')) AS ld_sys_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_SYS_USER_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_SYS_USER_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_sys_user_branch')) AS ld_sys_user_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_USR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_USR_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_type')) AS ld_usr_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_username')) AS ld_usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_USR_LOGIN_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_USR_LOGIN_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_login_dt')) AS ld_usr_login_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_USR_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_USR_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_logout_dt')) AS ld_usr_logout_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_HOST_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_HOST_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_host_ip')) AS ld_host_ip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_browser')) AS ld_browser,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_OS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_OS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_os')) AS ld_os,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_status')) AS ld_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_LOGIN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LD_LOGIN_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ld_login_type')) AS ld_login_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LD_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ld_usr_code')) AS ld_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_login_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
