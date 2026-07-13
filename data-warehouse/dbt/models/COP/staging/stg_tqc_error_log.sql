-- source: COP.tq_crm.tqc_error_log  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'errl_id')) AS errl_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CONTEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CONTEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_context')) AS errl_context,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_text')) AS errl_text,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CALL_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CALL_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_call_stack')) AS errl_call_stack,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_created_on')) AS errl_created_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_created_by')) AS errl_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_changed_on')) AS errl_changed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRL_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRL_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'errl_changed_by')) AS errl_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_error_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
