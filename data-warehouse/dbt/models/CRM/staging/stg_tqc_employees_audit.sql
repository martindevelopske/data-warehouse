-- source: CRM.tq_crm.tqc_employees_audit  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_code') AS stafaud_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_staff_no') AS stafaud_staff_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_name') AS stafaud_staff_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_gender') AS stafaud_staff_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_national_id') AS stafaud_staff_national_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_dob') AS stafaud_staff_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_date_employed') AS stafaud_staff_date_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_exit_date') AS stafaud_staff_exit_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_status') AS stafaud_staff_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_authorized_by') AS stafaud_staff_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_authorized_date') AS stafaud_staff_authorized_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_staff_id') AS stafaud_staff_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_action_date') AS stafaud_staff_action_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_employees_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
