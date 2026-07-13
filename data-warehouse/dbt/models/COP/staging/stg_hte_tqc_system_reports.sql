-- source: COP.tq_crm.hte_tqc_system_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')) AS rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code')) AS rpt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file')) AS rpt_data_file,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name')) AS rpt_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_system_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
