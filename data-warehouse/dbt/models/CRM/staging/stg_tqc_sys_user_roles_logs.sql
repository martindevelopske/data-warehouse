-- source: CRM.tq_crm.tqc_sys_user_roles_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_usr_codel') AS usrr_usr_codel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_srls_codel') AS usrr_srls_codel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_grant_datel') AS usrr_grant_datel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_revoke_datel') AS usrr_revoke_datel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_grant_by_usr_codel') AS usrr_grant_by_usr_codel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrr_revoke_by_usr_codel') AS usrr_revoke_by_usr_codel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_change_typel') AS usrr_change_typel,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrr_change_datel') AS usrr_change_datel,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_user_roles_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
