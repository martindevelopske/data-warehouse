-- source: GIB.tq_gis.gin_judgement_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gjd_code')  AS gjd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gjd_gcj_code') AS gjd_gcj_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_document_type') AS gjd_document_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_file_name') AS gjd_file_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_file_path') AS gjd_file_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_uploaded_by') AS gjd_uploaded_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_uploaded_on') AS gjd_uploaded_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gjd_alfresco_doc_id') AS gjd_alfresco_doc_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_judgement_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
