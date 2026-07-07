-- source: GIB.tq_gis.tex_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'doc_code')  AS doc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_url')  AS doc_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_name') AS doc_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'doc_type')  AS doc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_document') AS doc_document,
  JSONExtractString(if(op = 'd', before_data, after_data), 'file_type') AS file_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
