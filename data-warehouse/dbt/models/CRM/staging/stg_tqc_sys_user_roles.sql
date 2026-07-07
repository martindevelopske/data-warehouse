-- source: CRM.tq_crm.tqc_sys_user_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_usr_code') AS usrr_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_srls_code') AS usrr_srls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_grant_date') AS usrr_grant_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_date') AS usrr_revoke_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_grant_by_usr_code') AS usrr_grant_by_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_code') AS usrr_revoke_by_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_name') AS usrr_revoke_by_usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_created_by') AS usrr_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_created_date') AS usrr_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_modified_by') AS usrr_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_modified_date') AS usrr_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_test') AS usrr_revoke_test,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
