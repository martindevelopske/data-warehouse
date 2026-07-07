-- source: CRM.tq_crm.hte_tqc_chart_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_chrt_rpt_code') AS chart_chrt_rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_code') AS chart_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_color_scheme_id') AS chart_color_scheme_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_dashboard_id') AS chart_dashboard_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_length') AS chart_length,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_order') AS chart_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chart_width') AS chart_width,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_background_color') AS chart_background_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_border_color') AS chart_border_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_color_scheme') AS chart_color_scheme,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_criteria') AS chart_criteria,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_description') AS chart_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_even_color') AS chart_even_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_even_odd_applies_to') AS chart_even_odd_applies_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_folder_id') AS chart_folder_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_name') AS chart_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_odd_color') AS chart_odd_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_type') AS chart_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chart_user_code') AS chart_user_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_chart_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
