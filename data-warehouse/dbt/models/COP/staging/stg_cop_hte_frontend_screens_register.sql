-- source: COP.tq_crm.hte_frontend_screens_register  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsr_id')) AS fsr_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_TARGET_SYSTEM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FSR_TARGET_SYSTEM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsr_target_system')) AS fsr_target_system,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSR_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_description')) AS fsr_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_SCREEN_FIELDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSR_SCREEN_FIELDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_screen_fields')) AS fsr_screen_fields,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_SCREEN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSR_SCREEN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_screen_name')) AS fsr_screen_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_SHORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSR_SHORT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_short_description')) AS fsr_short_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FSR_VARIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'FSR_VARIES'), JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_varies')) AS fsr_varies,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_frontend_screens_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
