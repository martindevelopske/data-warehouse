-- source: CRM.tq_crm.tqc_doc_reqrd_submtd  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_code') AS tqdocr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_docr_code') AS tqdocr_docr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqdocr_clnt_code') AS tqdocr_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_submited') AS tqdocr_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_date_s') AS tqdocr_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_ref_no') AS tqdocr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_rmrk') AS tqdocr_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqdocr_user_receivd') AS tqdocr_user_receivd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_doc_reqrd_submtd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
