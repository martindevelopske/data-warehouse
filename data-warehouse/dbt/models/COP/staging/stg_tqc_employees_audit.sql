-- source: COP.tq_crm.tqc_employees_audit  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFAUD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_code')) AS stafaud_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_staff_no')) AS stafaud_staff_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_name')) AS stafaud_staff_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_gender')) AS stafaud_staff_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NATIONAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_NATIONAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_national_id')) AS stafaud_staff_national_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_dob')) AS stafaud_staff_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_DATE_EMPLOYED'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_DATE_EMPLOYED'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_date_employed')) AS stafaud_staff_date_employed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_EXIT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_EXIT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_exit_date')) AS stafaud_staff_exit_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_status')) AS stafaud_staff_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_authorized_by')) AS stafaud_staff_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_AUTHORIZED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_authorized_date')) AS stafaud_staff_authorized_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stafaud_staff_id')) AS stafaud_staff_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_ACTION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STAFAUD_STAFF_ACTION_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'stafaud_staff_action_date')) AS stafaud_staff_action_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_employees_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
