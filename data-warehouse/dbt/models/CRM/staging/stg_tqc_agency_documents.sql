-- source: CRM.tq_crm.tqc_agency_documents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_code') AS adocr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_rdoc_code') AS adocr_rdoc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_agn_code') AS adocr_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_submited') AS adocr_submited,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_date_s') AS adocr_date_s,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_ref_no') AS adocr_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_rmrk') AS adocr_rmrk,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_user_receivd') AS adocr_user_receivd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_docid') AS adocr_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agency_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
