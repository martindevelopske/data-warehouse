-- source: COP.tq_crm.hte_tqc_divisions_audit_trl  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DAUDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'daudt_code')) AS daudt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_created_date')) AS daudt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_date')) AS daudt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DAUDT_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'daudt_div_code')) AS daudt_div_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_modified_date')) AS daudt_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_created_by')) AS daudt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_CURR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_CURR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_curr_status')) AS daudt_curr_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_modified_by')) AS daudt_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_PREV_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_PREV_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_prev_status')) AS daudt_prev_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DAUDT_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'DAUDT_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'daudt_user')) AS daudt_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_divisions_audit_trl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
