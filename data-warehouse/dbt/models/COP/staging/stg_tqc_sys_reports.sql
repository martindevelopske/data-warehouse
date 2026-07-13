-- source: COP.tq_crm.tqc_sys_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')) AS rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code')) AS rpt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name')) AS rpt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description')) AS rpt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level')) AS rpt_applctn_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active')) AS rpt_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_SYS_REPORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_SYS_REPORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_sys_report')) AS rpt_sys_report,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
