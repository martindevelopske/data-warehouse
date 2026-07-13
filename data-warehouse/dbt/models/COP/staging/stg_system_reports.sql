-- source: COP.tq_crm.system_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')) AS rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description')) AS rpt_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'system_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
