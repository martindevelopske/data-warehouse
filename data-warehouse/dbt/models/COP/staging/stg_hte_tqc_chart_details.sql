-- source: COP.tq_crm.hte_tqc_chart_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_CHRT_RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_chrt_rpt_code')) AS chart_chrt_rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_code')) AS chart_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_COLOR_SCHEME_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_COLOR_SCHEME_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_color_scheme_id')) AS chart_color_scheme_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_DASHBOARD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_DASHBOARD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_dashboard_id')) AS chart_dashboard_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_LENGTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_length')) AS chart_length,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_order')) AS chart_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_WIDTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHART_WIDTH'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_width')) AS chart_width,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_BACKGROUND_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_BACKGROUND_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_background_color')) AS chart_background_color,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_BORDER_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_BORDER_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_border_color')) AS chart_border_color,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_COLOR_SCHEME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_COLOR_SCHEME'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_color_scheme')) AS chart_color_scheme,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_CRITERIA'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_CRITERIA'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_criteria')) AS chart_criteria,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_description')) AS chart_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_EVEN_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_EVEN_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_even_color')) AS chart_even_color,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_EVEN_ODD_APPLIES_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_EVEN_ODD_APPLIES_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_even_odd_applies_to')) AS chart_even_odd_applies_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_FOLDER_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_FOLDER_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_folder_id')) AS chart_folder_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_name')) AS chart_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_ODD_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_ODD_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_odd_color')) AS chart_odd_color,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_type')) AS chart_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHART_USER_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHART_USER_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'chart_user_code')) AS chart_user_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_chart_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
