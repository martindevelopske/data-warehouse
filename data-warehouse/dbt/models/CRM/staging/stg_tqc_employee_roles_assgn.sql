-- source: CRM.tq_crm.tqc_employee_roles_assgn  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_code') AS rosa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_staff_id') AS rosa_staff_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_srls_code') AS rosa_srls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_sys_code') AS rosa_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_done_by') AS rosa_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_done_date') AS rosa_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_auth_by') AS rosa_auth_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_auth_date') AS rosa_auth_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_status') AS rosa_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_employee_roles_assgn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
