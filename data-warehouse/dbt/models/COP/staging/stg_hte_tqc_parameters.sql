-- source: COP.tq_crm.hte_tqc_parameters  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARAM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_code')) AS param_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_created_date')) AS param_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_modified_date')) AS param_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PARAM_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_org_code')) AS param_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_created_by')) AS param_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_desc')) AS param_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_ERROR_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_ERROR_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_error_message')) AS param_error_message,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_modified_by')) AS param_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_name')) AS param_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_status')) AS param_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PARAM_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PARAM_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'param_value')) AS param_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_parameters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
