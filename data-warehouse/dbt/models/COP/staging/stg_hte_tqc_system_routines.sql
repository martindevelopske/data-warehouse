-- source: COP.tq_crm.hte_tqc_system_routines  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_code')) AS tsr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsr_sys_code')) AS tsr_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_DESCRIPTIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_DESCRIPTIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_descriptions')) AS tsr_descriptions,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_FUNCTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_FUNCTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_function')) AS tsr_function,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsr_sht_desc')) AS tsr_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_system_routines'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
