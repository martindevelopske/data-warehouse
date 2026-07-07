-- source: CRM.tq_crm.tqc_client_documents  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_code') AS cdocr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_rdoc_code') AS cdocr_rdoc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_clnt_code') AS cdocr_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_submited') AS cdocr_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_date_s') AS cdocr_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_ref_no') AS cdocr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_rmrk') AS cdocr_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_user_receivd') AS cdocr_user_receivd,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_docid') AS cdocr_docid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cdoc_docid') AS cdoc_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_client_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
