-- source: CRM.tq_crm.tqc_sys_role_audit  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_code') AS srlsl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_field') AS srlsl_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_old_value') AS srlsl_old_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_new_value') AS srlsl_new_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_action') AS srlsl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_date') AS srlsl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_srls_code') AS srlsl_srls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_posted_by') AS srlsl_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_no')  AS srlsl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_remote_addr') AS srlsl_remote_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_browser') AS srlsl_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_role_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
