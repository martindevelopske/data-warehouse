-- source: GIB.tq_gis.edm_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_function') AS ed_function,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_par_type') AS ed_par_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ed_doc_name') AS ed_doc_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'edm_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
