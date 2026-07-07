-- source: GIB.tq_gis.gin_case_reqrd_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrd_code') AS gcrd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcrd_doc_name') AS gcrd_doc_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcrd_gcc_code') AS gcrd_gcc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_case_reqrd_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
