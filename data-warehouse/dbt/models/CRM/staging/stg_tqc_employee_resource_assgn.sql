-- source: CRM.tq_crm.tqc_employee_resource_assgn  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_code') AS resa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_res_code') AS resa_res_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_staff_id') AS resa_staff_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resa_remarks') AS resa_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resa_action') AS resa_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resa_done_by') AS resa_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resa_done_date') AS resa_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resa_status') AS resa_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_employee_resource_assgn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
