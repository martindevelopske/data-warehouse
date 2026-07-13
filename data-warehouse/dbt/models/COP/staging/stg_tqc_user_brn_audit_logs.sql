-- source: COP.tq_crm.tqc_user_brn_audit_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UBAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_code')) AS ubal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'UBAL_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_usr_username')) AS ubal_usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_USR_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'UBAL_USR_BRANCH'), JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_usr_branch')) AS ubal_usr_branch,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'UBAL_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_changed_by')) AS ubal_changed_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'UBAL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_action')) AS ubal_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'UBAL_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_changed_on')) AS ubal_changed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_USR_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UBAL_USR_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_usr_brn_code')) AS ubal_usr_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UBAL_USR_USERCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UBAL_USR_USERCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_usr_usercode')) AS ubal_usr_usercode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_brn_audit_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
