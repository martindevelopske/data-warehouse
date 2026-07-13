-- source: COP.tq_crm.tqc_sys_rpt_sub_modules  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsm_code')) AS rsm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RSM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RSM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rsm_name')) AS rsm_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RSM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RSM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rsm_desc')) AS rsm_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RSM_SRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RSM_SRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsm_srm_code')) AS rsm_srm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_rpt_sub_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
