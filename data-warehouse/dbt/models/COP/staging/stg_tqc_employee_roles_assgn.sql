-- source: COP.tq_crm.tqc_employee_roles_assgn  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_code')) AS rosa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROSA_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_staff_id')) AS rosa_staff_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROSA_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rosa_srls_code')) AS rosa_srls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_SYS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_SYS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_sys_code')) AS rosa_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_done_by')) AS rosa_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_done_date')) AS rosa_done_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_AUTH_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_AUTH_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_auth_by')) AS rosa_auth_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_AUTH_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_AUTH_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_auth_date')) AS rosa_auth_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROSA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROSA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'rosa_status')) AS rosa_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_employee_roles_assgn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
