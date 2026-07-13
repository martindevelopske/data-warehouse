-- source: COP.tq_crm.tqc_user_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_code')) AS usrl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_field')) AS usrl_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_old_value')) AS usrl_old_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_new_value')) AS usrl_new_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_action')) AS usrl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_date')) AS usrl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_usr_code')) AS usrl_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_posted_by')) AS usrl_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USRL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_no')) AS usrl_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_remote_addr')) AS usrl_remote_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USRL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'USRL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_browser')) AS usrl_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
