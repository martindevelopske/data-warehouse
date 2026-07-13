-- source: COP.tq_crm.tqc_users_temp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_name')) AS usr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')) AS usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_users_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
