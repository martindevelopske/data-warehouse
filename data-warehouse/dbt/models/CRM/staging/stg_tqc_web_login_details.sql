-- source: CRM.tq_crm.tqc_web_login_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ld_code')   AS ld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_sys_name') AS ld_sys_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_sys_user_branch') AS ld_sys_user_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_type') AS ld_usr_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_username') AS ld_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_login_dt') AS ld_usr_login_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_usr_logout_dt') AS ld_usr_logout_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_host_ip') AS ld_host_ip,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_browser') AS ld_browser,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_os')    AS ld_os,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_status') AS ld_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ld_login_type') AS ld_login_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ld_usr_code') AS ld_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_login_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
