-- source: CRM.tq_crm.tqc_emp_resourcestatus_map  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resm_code') AS resm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resm_res_code') AS resm_res_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resm_rest_code') AS resm_rest_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resm_rest_desc') AS resm_rest_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resm_done_by') AS resm_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resm_done_date') AS resm_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_emp_resourcestatus_map'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
