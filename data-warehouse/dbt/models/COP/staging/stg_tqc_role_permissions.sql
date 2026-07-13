-- source: COP.tq_crm.tqc_role_permissions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROLE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ROLE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'role_code')) AS role_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PERM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PERM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'perm_code')) AS perm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_role_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
