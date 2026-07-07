-- source: CRM.tq_crm.tqc_employee_resassgn_aud  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_code') AS resad_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_resa_code') AS resad_resa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_res_code') AS resad_res_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_staff_id') AS resad_staff_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resad_remarks') AS resad_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resad_status') AS resad_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resad_done_by') AS resad_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resad_done_date') AS resad_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_employee_resassgn_aud'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
