-- source: GIB.tq_gis.gin_court_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_code')  AS gcd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcd_gcj_code') AS gcd_gcj_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_document_type') AS gcd_document_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_document_name') AS gcd_document_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_alfresco_id') AS gcd_alfresco_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_uploaded_by') AS gcd_uploaded_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_uploaded_date') AS gcd_uploaded_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_modified_by') AS gcd_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_modified_date') AS gcd_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcd_status') AS gcd_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
