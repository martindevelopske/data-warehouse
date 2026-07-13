-- source: COP.tq_crm.tqc_web_product_categories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpc_code')) AS twpc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpc_sys_code')) AS twpc_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpc_name')) AS twpc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPC_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPC_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpc_description')) AS twpc_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_product_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
