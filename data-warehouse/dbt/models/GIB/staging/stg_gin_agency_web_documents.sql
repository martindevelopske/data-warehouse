-- source: GIB.tq_gis.gin_agency_web_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'awd_code') AS awd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awd_pol_batch_no') AS awd_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awd_doc')  AS awd_doc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awd_doc_type') AS awd_doc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agency_web_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
