-- source: COP.tq_crm.hibernate_sequences  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SEQUENCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SEQUENCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sequence_name')) AS sequence_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXT_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXT_VAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'next_val')) AS next_val,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hibernate_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
