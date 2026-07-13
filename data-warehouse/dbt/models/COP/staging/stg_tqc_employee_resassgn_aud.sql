-- source: COP.tq_crm.tqc_employee_resassgn_aud  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESAD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_code')) AS resad_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_RESA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESAD_RESA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_resa_code')) AS resad_resa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESAD_RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_res_code')) AS resad_res_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RESAD_STAFF_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'resad_staff_id')) AS resad_staff_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESAD_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'resad_remarks')) AS resad_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESAD_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'resad_status')) AS resad_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESAD_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'resad_done_by')) AS resad_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RESAD_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RESAD_DONE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'resad_done_date')) AS resad_done_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_employee_resassgn_aud'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
