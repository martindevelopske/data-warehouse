-- source: COP.tq_crm.tqc_security_questions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SECQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SECQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'secq_code')) AS secq_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SECQ_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SECQ_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'secq_sht_desc')) AS secq_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SECQ_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SECQ_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'secq_desc')) AS secq_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_security_questions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
