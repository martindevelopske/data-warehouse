-- source: COP.tq_crm.tqc_bpm_task_points  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBTP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TBTP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_code')) AS tbtp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TBTP_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TBTP_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tbtp_sprc_code')) AS tbtp_sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPTP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPTP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_desc')) AS tptp_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPTP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPTP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tptp_sht_desc')) AS tptp_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPTP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPTP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tptp_sys_code')) AS tptp_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_bpm_task_points'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
