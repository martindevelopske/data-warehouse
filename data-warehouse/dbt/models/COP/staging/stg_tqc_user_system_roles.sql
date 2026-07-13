-- source: COP.tq_crm.tqc_user_system_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_usr_code')) AS usrl_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_srl_code')) AS usrl_srl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_grant_date')) AS usrl_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_revoke_date')) AS usrl_revoke_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_grant_by_usr_code')) AS usrl_grant_by_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_revoke_by_usr_code')) AS usrl_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_system_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
