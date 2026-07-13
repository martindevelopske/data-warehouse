-- source: COP.tq_crm.tqc_agent_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code')) AS agnl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_field')) AS agnl_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_old_value')) AS agnl_old_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_new_value')) AS agnl_new_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_action')) AS agnl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_date')) AS agnl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_code')) AS agnl_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_posted_by')) AS agnl_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_no')) AS agnl_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_browser')) AS agnl_browser,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_remote_addr')) AS agnl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agent_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
