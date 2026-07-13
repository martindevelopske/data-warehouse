-- source: COP.tq_crm.tqc_agent_logon  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_SESSION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_SESSION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_session_code')) AS agnl_session_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_code')) AS agnl_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_accc_code')) AS agnl_accc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_sys_code')) AS agnl_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_LOGON_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_LOGON_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_logon_dt')) AS agnl_logon_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_LOGOUT_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_logout_dt')) AS agnl_logout_dt,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agent_logon'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
