-- source: COP.tq_crm.tqc_user_web_system_auth_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USAR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_usr_code')) AS usar_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_SAR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USAR_SAR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_sar_code')) AS usar_sar_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USAR_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usar_grant_date')) AS usar_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USAR_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usar_revoke_date')) AS usar_revoke_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USAR_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_grant_by_usr_code')) AS usar_grant_by_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USAR_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USAR_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_revoke_by_usr_code')) AS usar_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_web_system_auth_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
