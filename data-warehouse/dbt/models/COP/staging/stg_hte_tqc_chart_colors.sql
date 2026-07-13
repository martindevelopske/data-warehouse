-- source: COP.tq_crm.hte_tqc_chart_colors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRTC_CHART_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHRTC_CHART_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrtc_chart_code')) AS chrtc_chart_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRTC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHRTC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrtc_code')) AS chrtc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHRTC_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHRTC_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'chrtc_color')) AS chrtc_color,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_chart_colors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
