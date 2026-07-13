-- source: COP.tq_crm.tqc_sys_role_audit  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLSL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_code')) AS srlsl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_field')) AS srlsl_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_old_value')) AS srlsl_old_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_new_value')) AS srlsl_new_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_action')) AS srlsl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_date')) AS srlsl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLSL_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_srls_code')) AS srlsl_srls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_posted_by')) AS srlsl_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLSL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srlsl_no')) AS srlsl_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_remote_addr')) AS srlsl_remote_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLSL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLSL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'srlsl_browser')) AS srlsl_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_role_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
