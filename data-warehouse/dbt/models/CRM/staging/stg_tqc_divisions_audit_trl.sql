-- source: CRM.tq_crm.tqc_divisions_audit_trl  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'daudt_code') AS daudt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'daudt_div_code') AS daudt_div_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_date') AS daudt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_prev_status') AS daudt_prev_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_curr_status') AS daudt_curr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_user') AS daudt_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_created_by') AS daudt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_created_date') AS daudt_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_modified_by') AS daudt_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_modified_date') AS daudt_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_divisions_audit_trl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
