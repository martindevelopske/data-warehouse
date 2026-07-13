-- source: COP.tq_crm.tqc_memo_header  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_code')) AS memh_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMH_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMH_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_comem_code')) AS memh_comem_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMH_MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMH_MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_memo_code')) AS memh_memo_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMH_MEMO_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MEMH_MEMO_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'memh_memo_subject')) AS memh_memo_subject,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_memo_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
