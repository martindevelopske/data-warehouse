-- source: COP.tq_crm.tqc_communication_modes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'communication_mode_id')) AS communication_mode_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'communication_mode_name')) AS communication_mode_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMMUNICATION_MODE_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'communication_mode_desc')) AS communication_mode_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_communication_modes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
