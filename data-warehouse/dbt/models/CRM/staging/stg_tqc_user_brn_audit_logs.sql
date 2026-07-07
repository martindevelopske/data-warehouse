-- source: CRM.tq_crm.tqc_user_brn_audit_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_code') AS ubal_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_usr_username') AS ubal_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_usr_branch') AS ubal_usr_branch,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_changed_by') AS ubal_changed_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_action') AS ubal_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ubal_changed_on') AS ubal_changed_on,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_usr_brn_code') AS ubal_usr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ubal_usr_usercode') AS ubal_usr_usercode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_brn_audit_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
