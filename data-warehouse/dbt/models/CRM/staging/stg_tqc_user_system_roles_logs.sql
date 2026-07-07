-- source: CRM.tq_crm.tqc_user_system_roles_logs  topic: CRM_tq_crm_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_usr_code') AS usrll_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_srl_code') AS usrll_srl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrll_grant_date') AS usrll_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrll_revoke_date') AS usrll_revoke_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_grant_by_usr_code') AS usrll_grant_by_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrll_revoke_by_usr_code') AS usrll_revoke_by_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_low
WHERE source_table = 'tqc_user_system_roles_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
