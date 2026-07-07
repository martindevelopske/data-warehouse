-- source: CRM.tq_crm.hte_tqc_sys_report_modules  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_code')  AS srm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_sys_code') AS srm_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srm_desc') AS srm_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srm_name') AS srm_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_sys_report_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
