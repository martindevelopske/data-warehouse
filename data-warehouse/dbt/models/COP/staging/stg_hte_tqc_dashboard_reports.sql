-- source: COP.tq_crm.hte_tqc_dashboard_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_chrt_rpt_code')) AS drpt_chrt_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_dashboard_code')) AS drpt_dashboard_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_id')) AS drpt_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_length')) AS drpt_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_order')) AS drpt_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DRPT_WIDTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DRPT_WIDTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_width')) AS drpt_width,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_dashboard_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
