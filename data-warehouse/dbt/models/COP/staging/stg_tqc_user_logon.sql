-- source: COP.tq_crm.tqc_user_logon  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_SESSION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USL_SESSION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_session_code')) AS usl_session_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_usr_code')) AS usl_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usl_sys_code')) AS usl_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_LOGON_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USL_LOGON_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'usl_logon_dt')) AS usl_logon_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'USL_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'usl_logout_dt')) AS usl_logout_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USL_LOG_OUT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USL_LOG_OUT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usl_log_out_type')) AS usl_log_out_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_user_logon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
