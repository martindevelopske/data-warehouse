-- source: COP.tq_crm.tqc_sys_err_modules  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serrm_code')) AS serrm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERRM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERRM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serrm_sys_code')) AS serrm_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERRM_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERRM_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'serrm_module')) AS serrm_module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_err_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
