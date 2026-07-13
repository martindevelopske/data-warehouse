-- source: COP.tq_crm.tqc_employees  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFF_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_no')) AS staff_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_name')) AS staff_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_gender')) AS staff_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_NATIONAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_NATIONAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_national_id')) AS staff_national_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_dob')) AS staff_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DATE_EMPLOYEED'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DATE_EMPLOYEED'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_date_employeed')) AS staff_date_employeed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_pin')) AS staff_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFF_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_dep_code')) AS staff_dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_EXIT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_EXIT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_exit_date')) AS staff_exit_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_status')) AS staff_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_id')) AS staff_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_action')) AS staff_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_done_by')) AS staff_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_done_date')) AS staff_done_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_authorized_by')) AS staff_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_authorized_date')) AS staff_authorized_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_CONTRACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_CONTRACT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_contract_type')) AS staff_contract_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_PRD_EMAILNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_PRD_EMAILNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_prd_emailname')) AS staff_prd_emailname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_REPLACING'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_REPLACING'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_replacing')) AS staff_replacing,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_RANK'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_rank')) AS staff_rank,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DUTY_STATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DUTY_STATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_duty_station')) AS staff_duty_station,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_phone_number')) AS staff_phone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFF_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'staff_brn_code')) AS staff_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_DATE_EMPLOYED'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_DATE_EMPLOYED'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_date_employed')) AS staff_date_employed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_POSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_POSITION'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_position')) AS staff_position,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_ROLE_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_ROLE_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_role_comments')) AS staff_role_comments,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFF_NOTIFY_RES_ASSGNM'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFF_NOTIFY_RES_ASSGNM'), JSONExtractString(if(op = 'd', before_data, after_data), 'staff_notify_res_assgnm')) AS staff_notify_res_assgnm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_employees'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
