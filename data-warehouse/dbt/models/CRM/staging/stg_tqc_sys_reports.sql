-- source: CRM.tq_crm.tqc_sys_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description') AS rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level') AS rpt_applctn_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active') AS rpt_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_sys_report') AS rpt_sys_report,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
