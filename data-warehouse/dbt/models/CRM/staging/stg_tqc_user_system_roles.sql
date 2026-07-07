-- source: CRM.tq_crm.tqc_user_system_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_usr_code') AS usrl_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_srl_code') AS usrl_srl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_grant_date') AS usrl_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_revoke_date') AS usrl_revoke_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_grant_by_usr_code') AS usrl_grant_by_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_revoke_by_usr_code') AS usrl_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_system_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
