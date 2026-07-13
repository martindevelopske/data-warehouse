-- source: COP.tq_crm.bank_blacklist  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BANK_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BANK_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bank_code')) AS bank_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BANK_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bank_name')) AS bank_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'bank_blacklist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
