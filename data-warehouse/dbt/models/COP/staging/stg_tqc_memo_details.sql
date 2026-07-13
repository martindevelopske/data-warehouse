-- source: COP.tq_crm.tqc_memo_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMDET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdet_code')) AS memdet_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDET_CONTENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MEMDET_CONTENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'memdet_content')) AS memdet_content,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMDET_MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMDET_MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memdet_memo_code')) AS memdet_memo_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_memo_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
