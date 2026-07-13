-- source: COP.tq_crm.temp_bpm_screens  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrn_code')) AS scrn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCRN_TASK_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCRN_TASK_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'scrn_task_desc')) AS scrn_task_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'scrn_name')) AS scrn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCRN_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCRN_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrn_sys_code')) AS scrn_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'temp_bpm_screens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
