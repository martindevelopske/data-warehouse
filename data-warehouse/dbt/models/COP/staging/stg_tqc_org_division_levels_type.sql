-- source: COP.tq_crm.tqc_org_division_levels_type  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_sys_code')) AS dlt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DLT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_desc')) AS dlt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_act_code')) AS dlt_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_CODE_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_CODE_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_code_val')) AS dlt_code_val,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DLT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_type')) AS dlt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_code')) AS dlt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_HEAD_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_HEAD_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_head_act_code')) AS dlt_head_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_INT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DLT_INT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dlt_int_code')) AS dlt_int_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DLT_PAY_INTERMEDIARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DLT_PAY_INTERMEDIARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'dlt_pay_intermediary')) AS dlt_pay_intermediary,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_org_division_levels_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
