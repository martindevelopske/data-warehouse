-- source: COP.tq_crm.tqc_user_system_roles_logs  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRLL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_usr_code')) AS usrll_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRLL_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_srl_code')) AS usrll_srl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRLL_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrll_grant_date')) AS usrll_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRLL_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrll_revoke_date')) AS usrll_revoke_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRLL_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_grant_by_usr_code')) AS usrll_grant_by_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRLL_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRLL_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_revoke_by_usr_code')) AS usrll_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'tqc_user_system_roles_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
