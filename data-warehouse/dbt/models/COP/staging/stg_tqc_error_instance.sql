-- source: COP.tq_crm.tqc_error_instance  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRI_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_id')) AS erri_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_ERR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRI_ERR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_err_id')) AS erri_err_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_ERROR_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_ERROR_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_error_stack')) AS erri_error_stack,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_CALL_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_CALL_STACK'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_call_stack')) AS erri_call_stack,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_message')) AS erri_message,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_SYSTEM_ERROR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRI_SYSTEM_ERROR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_system_error_code')) AS erri_system_error_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_SYSTEM_ERROR_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_SYSTEM_ERROR_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_system_error_message')) AS erri_system_error_message,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_ENVIRONMENT_INFO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_ENVIRONMENT_INFO'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_environment_info')) AS erri_environment_info,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_created_on')) AS erri_created_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_created_by')) AS erri_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_changed_on')) AS erri_changed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRI_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRI_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'erri_changed_by')) AS erri_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_error_instance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
