-- source: COP.tq_crm.tqc_sys_report_modules  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_code')) AS srm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'srm_name')) AS srm_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'srm_desc')) AS srm_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_sys_code')) AS srm_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_report_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
