-- source: CRM.tq_crm.hte_tqc_system_reports  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file') AS rpt_data_file,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_system_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
