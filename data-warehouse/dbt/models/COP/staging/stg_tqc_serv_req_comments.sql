-- source: COP.tq_crm.tqc_serv_req_comments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'src_code')) AS src_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRC_TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRC_TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'src_tsr_code')) AS src_tsr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRC_CLIENT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRC_CLIENT_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'src_client_comment')) AS src_client_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRC_SOLUTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRC_SOLUTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'src_solution')) AS src_solution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_req_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
