-- source: COP.tq_crm.tqc_client_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_code')) AS clntl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_field')) AS clntl_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_old_value')) AS clntl_old_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_new_value')) AS clntl_new_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_action')) AS clntl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_date')) AS clntl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_clnt_code')) AS clntl_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_posted_by')) AS clntl_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_no')) AS clntl_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_browser')) AS clntl_browser,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_remote_addr')) AS clntl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
