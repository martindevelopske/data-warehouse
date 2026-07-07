-- source: CRM.tq_crm.tqc_user_session_logins  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uss_code')  AS uss_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_user') AS uss_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_host_ip') AS uss_host_ip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_time_logged_in') AS uss_time_logged_in,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_time_logged_out') AS uss_time_logged_out,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_status') AS uss_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uss_sys_code') AS uss_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uss_browser') AS uss_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_user_session_logins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
