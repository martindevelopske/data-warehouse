-- source: CRM.tq_crm.tqc_sys_rpt_sub_modules  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsm_code')  AS rsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rsm_name') AS rsm_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rsm_desc') AS rsm_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsm_srm_code') AS rsm_srm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_rpt_sub_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
