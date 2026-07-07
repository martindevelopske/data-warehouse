-- source: GIB.tq_gis.gin_web_uploaded_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_code') AS udoc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_ref_no') AS udoc_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_trans_type') AS udoc_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_doc_type') AS udoc_doc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_rdoc_code') AS udoc_rdoc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_path') AS udoc_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_active') AS udoc_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_doc_id') AS udoc_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_ref_no1') AS udoc_ref_no1,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_file_size') AS udoc_file_size,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_file_name') AS udoc_file_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_risk_id') AS udoc_risk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_upload_date') AS udoc_upload_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'udoc_upload_id') AS udoc_upload_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_clnt_code') AS udoc_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'udoc_qr_code') AS udoc_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_uploaded_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
