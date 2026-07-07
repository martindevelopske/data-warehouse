-- source: CRM.tq_crm.tqc_user_logon  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_session_code') AS usl_session_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_usr_code') AS usl_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_sys_code') AS usl_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usl_logon_dt') AS usl_logon_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usl_logout_dt') AS usl_logout_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usl_log_out_type') AS usl_log_out_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_user_logon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
