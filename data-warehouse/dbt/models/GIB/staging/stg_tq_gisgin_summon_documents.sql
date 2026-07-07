-- source: GIB.tq_gis.tq_gisgin_summon_documents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsd_code')  AS gsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_gcs_code') AS gsd_gcs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_document_type') AS gsd_document_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_file_name') AS gsd_file_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_file_path') AS gsd_file_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_uploaded_by') AS gsd_uploaded_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_uploaded_on') AS gsd_uploaded_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_alfresco_doc_id') AS gsd_alfresco_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_document_desc') AS gsd_document_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_status') AS gsd_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_created_by') AS gsd_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_created_on') AS gsd_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_modified_by') AS gsd_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsd_modified_on') AS gsd_modified_on,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tq_gisgin_summon_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
