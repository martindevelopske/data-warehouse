-- source: COP.tq_crm.hte_tqc_chart_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_code')) AS chrt_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHRT_RPT_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_created_by')) AS chrt_rpt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_created_date')) AS chrt_rpt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHRT_RPT_DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_dashboard_code')) AS chrt_rpt_dashboard_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_description')) AS chrt_rpt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_DIMENSIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_DIMENSIONS'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_dimensions')) AS chrt_rpt_dimensions,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_FILTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_FILTER'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_filter')) AS chrt_rpt_filter,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_FOLDER_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_FOLDER_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_folder_id')) AS chrt_rpt_folder_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_MEASURES'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_MEASURES'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_measures')) AS chrt_rpt_measures,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_name')) AS chrt_rpt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRT_RPT_SORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRT_RPT_SORT'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_sort')) AS chrt_rpt_sort,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_chart_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
