-- source: COP.tq_crm.tqc_user_session_logins  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uss_code')) AS uss_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_user')) AS uss_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_HOST_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_HOST_IP'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_host_ip')) AS uss_host_ip,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_TIME_LOGGED_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_TIME_LOGGED_IN'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_time_logged_in')) AS uss_time_logged_in,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_TIME_LOGGED_OUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_TIME_LOGGED_OUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_time_logged_out')) AS uss_time_logged_out,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_status')) AS uss_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uss_sys_code')) AS uss_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USS_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'USS_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'uss_browser')) AS uss_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_user_session_logins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
