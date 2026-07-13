-- source: COP.tq_crm.tqc_sys_user_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_usr_code')) AS usrr_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_srls_code')) AS usrr_srls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_grant_date')) AS usrr_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_REVOKE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_date')) AS usrr_revoke_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_GRANT_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_grant_by_usr_code')) AS usrr_grant_by_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_code')) AS usrr_revoke_by_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_name')) AS usrr_revoke_by_usr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_created_by')) AS usrr_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_created_date')) AS usrr_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_modified_by')) AS usrr_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_modified_date')) AS usrr_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_TEST'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_REVOKE_TEST'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_test')) AS usrr_revoke_test,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
