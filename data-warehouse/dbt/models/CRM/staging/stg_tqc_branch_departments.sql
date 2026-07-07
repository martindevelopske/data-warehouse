-- source: CRM.tq_crm.tqc_branch_departments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_code') AS bdep_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_brn_code') AS bdep_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_dep_code') AS bdep_dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_dept_head') AS bdep_dept_head,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_wef') AS bdep_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_wet') AS bdep_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_branch_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
