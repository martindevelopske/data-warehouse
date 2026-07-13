-- source: COP.tq_crm.tqc_memos  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memo_code')) AS memo_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMO_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MEMO_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'memo_subject')) AS memo_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MEMO_MTYP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MEMO_MTYP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'memo_mtyp_code')) AS memo_mtyp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_memos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
