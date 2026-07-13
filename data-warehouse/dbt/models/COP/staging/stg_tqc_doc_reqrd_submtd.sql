-- source: COP.tq_crm.tqc_doc_reqrd_submtd  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_code')) AS tqdocr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_DOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQDOCR_DOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_docr_code')) AS tqdocr_docr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_clnt_code')) AS tqdocr_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_submited')) AS tqdocr_submited,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_date_s')) AS tqdocr_date_s,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_ref_no')) AS tqdocr_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_rmrk')) AS tqdocr_rmrk,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_user_receivd')) AS tqdocr_user_receivd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_doc_reqrd_submtd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
