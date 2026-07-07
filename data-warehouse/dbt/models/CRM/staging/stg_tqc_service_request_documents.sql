-- source: CRM.tq_crm.tqc_service_request_documents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_code') AS serv_doc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_file_name') AS serv_doc_file_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_mime_type') AS serv_doc_mime_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_desc') AS serv_doc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_id') AS serv_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_name') AS serv_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_posted_by') AS serv_posted_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_posted_on') AS serv_posted_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_ref_no') AS serv_doc_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_remarks') AS serv_doc_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_tsr_code') AS serv_doc_tsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_srd_code') AS serv_doc_srd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_srd_desc') AS serv_doc_srd_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_request_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
