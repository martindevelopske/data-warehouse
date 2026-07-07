-- source: CRM.tq_crm.tqc_sp_documents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_code') AS sdocr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_rdoc_code') AS sdocr_rdoc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_clnt_code') AS sdocr_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_submited') AS sdocr_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_date_s') AS sdocr_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_ref_no') AS sdocr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_rmrk') AS sdocr_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_user_receivd') AS sdocr_user_receivd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_docid') AS sdocr_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sp_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
