-- source: COP.tq_crm.tqc_employee_resource_assgn  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_code')) AS resa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESA_RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_res_code')) AS resa_res_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESA_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resa_staff_id')) AS resa_staff_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESA_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'resa_remarks')) AS resa_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESA_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'resa_action')) AS resa_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESA_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'resa_done_by')) AS resa_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESA_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'resa_done_date')) AS resa_done_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESA_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'resa_status')) AS resa_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_employee_resource_assgn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
