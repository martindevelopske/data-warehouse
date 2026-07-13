-- source: COP.tq_crm.tmp_sys_rpt_parameters  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPTP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_code')) AS rptp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPTP_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_rpt_code')) AS rptp_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_name')) AS rptp_param_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_desc')) AS rptp_param_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_prompt')) AS rptp_param_prompt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_type')) AS rptp_param_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPTP_PARENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_parent_code')) AS rptp_parent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_QUERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_QUERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_query')) AS rptp_query,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_CLAUSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_CLAUSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_clause')) AS rptp_param_clause,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_USER_REQUIRED'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_USER_REQUIRED'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_user_required')) AS rptp_user_required,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_CHILD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPTP_CHILD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_child_code')) AS rptp_child_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPTP_PARAM_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPTP_PARAM_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_active')) AS rptp_param_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tmp_sys_rpt_parameters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
