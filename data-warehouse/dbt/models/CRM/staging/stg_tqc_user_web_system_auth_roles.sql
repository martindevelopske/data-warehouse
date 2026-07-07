-- source: CRM.tq_crm.tqc_user_web_system_auth_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_usr_code') AS usar_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_sar_code') AS usar_sar_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usar_grant_date') AS usar_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usar_revoke_date') AS usar_revoke_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_grant_by_usr_code') AS usar_grant_by_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usar_revoke_by_usr_code') AS usar_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_web_system_auth_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
