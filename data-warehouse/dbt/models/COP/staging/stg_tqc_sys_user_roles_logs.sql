-- source: COP.tq_crm.tqc_sys_user_roles_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_usr_codel')) AS usrr_usr_codel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_SRLS_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_SRLS_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_srls_codel')) AS usrr_srls_codel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_GRANT_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_GRANT_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_grant_datel')) AS usrr_grant_datel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_REVOKE_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_datel')) AS usrr_revoke_datel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_GRANT_BY_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_GRANT_BY_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_grant_by_usr_codel')) AS usrr_grant_by_usr_codel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRR_REVOKE_BY_USR_CODEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_codel')) AS usrr_revoke_by_usr_codel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_CHANGE_TYPEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_CHANGE_TYPEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_change_typel')) AS usrr_change_typel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRR_CHANGE_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRR_CHANGE_DATEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_change_datel')) AS usrr_change_datel,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_user_roles_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
