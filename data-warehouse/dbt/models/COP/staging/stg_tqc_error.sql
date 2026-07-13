-- source: COP.tq_crm.tqc_error  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_id')) AS err_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_ERROR_CATEGORY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_ERROR_CATEGORY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_error_category_name')) AS err_error_category_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_code')) AS err_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_name')) AS err_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_description')) AS err_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_SUBSTITUTE_STRING'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_SUBSTITUTE_STRING'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_substitute_string')) AS err_substitute_string,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_RECOMMENDATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_RECOMMENDATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_recommendation')) AS err_recommendation,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_created_on')) AS err_created_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_created_by')) AS err_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_changed_on')) AS err_changed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERR_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'err_changed_by')) AS err_changed_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_sys_code')) AS err_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERR_SERRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERR_SERRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_serrm_code')) AS err_serrm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_error'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
