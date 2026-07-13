-- source: COP.tq_crm.tqc_emp_resourcestatus_map  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resm_code')) AS resm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_RES_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESM_RES_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'resm_res_code')) AS resm_res_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_REST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESM_REST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resm_rest_code')) AS resm_rest_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_REST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESM_REST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'resm_rest_desc')) AS resm_rest_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESM_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'resm_done_by')) AS resm_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESM_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESM_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'resm_done_date')) AS resm_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_emp_resourcestatus_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
