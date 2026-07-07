-- source: CRM.tq_crm.hte_tqc_chart_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_code') AS chrt_rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_created_by') AS chrt_rpt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_created_date') AS chrt_rpt_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chrt_rpt_dashboard_code') AS chrt_rpt_dashboard_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_description') AS chrt_rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_dimensions') AS chrt_rpt_dimensions,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_filter') AS chrt_rpt_filter,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_folder_id') AS chrt_rpt_folder_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_measures') AS chrt_rpt_measures,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_name') AS chrt_rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'chrt_rpt_sort') AS chrt_rpt_sort,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_chart_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
