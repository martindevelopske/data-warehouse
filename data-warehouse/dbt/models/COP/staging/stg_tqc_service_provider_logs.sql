-- source: COP.tq_crm.tqc_service_provider_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_code')) AS sprl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_FIELD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_field')) AS sprl_field,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_OLD_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_old_value')) AS sprl_old_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_NEW_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_new_value')) AS sprl_new_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_action')) AS sprl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_date')) AS sprl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRL_SPR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_spr_code')) AS sprl_spr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_posted_by')) AS sprl_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRL_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_no')) AS sprl_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_BROWSER'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_browser')) AS sprl_browser,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRL_REMOTE_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_remote_addr')) AS sprl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_provider_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
