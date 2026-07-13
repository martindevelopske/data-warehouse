-- source: COP.tq_crm.tqc_client_complaints  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'COMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'comp_code')) AS comp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMP_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'COMP_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'comp_clnt_code')) AS comp_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMP_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMP_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'comp_subject')) AS comp_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COMP_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'COMP_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'comp_message')) AS comp_message,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_complaints'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
