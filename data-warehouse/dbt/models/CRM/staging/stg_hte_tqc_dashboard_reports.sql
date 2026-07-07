-- source: CRM.tq_crm.hte_tqc_dashboard_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_chrt_rpt_code') AS drpt_chrt_rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_dashboard_code') AS drpt_dashboard_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_id')   AS drpt_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_length') AS drpt_length,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_order') AS drpt_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'drpt_width') AS drpt_width,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_dashboard_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
