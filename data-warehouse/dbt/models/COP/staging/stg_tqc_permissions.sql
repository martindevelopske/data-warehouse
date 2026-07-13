-- source: COP.tq_crm.tqc_permissions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PERMISSIONS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PERMISSIONS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'permissions_code')) AS permissions_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PERMISSIONS_GROUPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'PERMISSIONS_GROUPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'permissions_grouping')) AS permissions_grouping,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PERMISSIONS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PERMISSIONS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'permissions_name')) AS permissions_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
