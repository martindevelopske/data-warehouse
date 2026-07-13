-- source: COP.tq_crm.tqc_kb_content  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbc_id')) AS tkbc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBC_TKBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBC_TKBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbc_tkbt_id')) AS tkbc_tkbt_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBC_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TKBC_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tkbc_order')) AS tkbc_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TKBC_CONTENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TKBC_CONTENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tkbc_content')) AS tkbc_content,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_kb_content'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
