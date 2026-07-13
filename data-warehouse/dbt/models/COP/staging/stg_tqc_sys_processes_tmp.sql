-- source: COP.tq_crm.tqc_sys_processes_tmp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_code')) AS sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_sys_code')) AS sprc_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_PROCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRC_PROCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_process')) AS sprc_process,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_BPM_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRC_BPM_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprc_bpm_id')) AS sprc_bpm_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_sht_desc')) AS sprc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_JPDL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRC_JPDL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_jpdl_desc')) AS sprc_jpdl_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRC_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRC_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprc_visible')) AS sprc_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_processes_tmp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
