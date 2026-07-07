-- source: GIB.tq_gis.tex_ren_policies_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'renewal_pol_batch_no') AS renewal_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'documents_doc_code') AS documents_doc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_ren_policies_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
