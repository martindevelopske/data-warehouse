-- source: COP.tq_crm.tqc_escalation_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_id')) AS tqel_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQEL_TQES_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQEL_TQES_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_tqes_id')) AS tqel_tqes_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQEL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQEL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqel_type')) AS tqel_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQEL_LEVEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQEL_LEVEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_level_id')) AS tqel_level_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQEL_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQEL_USER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqel_user_code')) AS tqel_user_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_escalation_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
