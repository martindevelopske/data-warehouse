-- source: COP.tq_crm.tqc_user_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'user_code')) AS user_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'user_type')) AS user_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROLE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROLE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'role_code')) AS role_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_user_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
