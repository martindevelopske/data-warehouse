-- source: COP.tq_crm.tqc_system_modules  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsm_code')) AS tsm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSM_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsm_sht_desc')) AS tsm_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsm_desc')) AS tsm_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSM_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsm_sys_code')) AS tsm_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
