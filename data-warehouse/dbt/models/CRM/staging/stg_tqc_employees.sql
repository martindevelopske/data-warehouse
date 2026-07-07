-- source: CRM.tq_crm.tqc_employees  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_no')  AS staff_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_name') AS staff_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_gender') AS staff_gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_national_id') AS staff_national_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_dob') AS staff_dob,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_date_employeed') AS staff_date_employeed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_pin') AS staff_pin,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_dep_code') AS staff_dep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_exit_date') AS staff_exit_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_status') AS staff_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_id')  AS staff_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_action') AS staff_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_done_by') AS staff_done_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_done_date') AS staff_done_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_authorized_by') AS staff_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_authorized_date') AS staff_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_contract_type') AS staff_contract_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_prd_emailname') AS staff_prd_emailname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_replacing') AS staff_replacing,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_rank') AS staff_rank,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_duty_station') AS staff_duty_station,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_phone_number') AS staff_phone_number,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_brn_code') AS staff_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_date_employed') AS staff_date_employed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_position') AS staff_position,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_role_comments') AS staff_role_comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staff_notify_res_assgnm') AS staff_notify_res_assgnm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_employees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
