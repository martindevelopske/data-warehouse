-- source: CRM.tq_crm.tqc_user_failed_logins  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_code')  AS ufl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_username') AS ufl_username,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_branch') AS ufl_branch,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_system_code') AS ufl_system_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_host') AS ufl_host,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_login_time') AS ufl_login_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_from') AS ufl_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_account_status') AS ufl_account_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ufl_usr_code') AS ufl_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ufl_ip')   AS ufl_ip,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_failed_logins'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
