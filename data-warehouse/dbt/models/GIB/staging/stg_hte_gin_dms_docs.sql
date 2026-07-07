-- source: GIB.tq_gis.hte_gin_dms_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'doc_code')  AS doc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_date_created') AS doc_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_rejected_date') AS doc_rejected_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_verify_date') AS doc_verify_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_alfresco_id') AS doc_alfresco_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_name') AS doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_process') AS doc_process,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_process_ref') AS doc_process_ref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_reject_reason') AS doc_reject_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_rejected_by') AS doc_rejected_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_status') AS doc_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_type') AS doc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_verified_by') AS doc_verified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'doc_version') AS doc_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_dms_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
