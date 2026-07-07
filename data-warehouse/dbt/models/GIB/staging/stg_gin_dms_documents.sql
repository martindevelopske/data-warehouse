-- source: GIB.tq_gis.gin_dms_documents  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dd_code')   AS dd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_id') AS dd_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_date')  AS dd_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_by')    AS dd_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_processed') AS dd_processed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_name') AS dd_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_process_id') AS dd_process_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_trans_type') AS dd_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_trans_no') AS dd_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_doc_type') AS dd_doc_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_remarks') AS dd_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_group_tckt') AS dd_group_tckt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_assigned_by') AS dd_assigned_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dd_assigned_date') AS dd_assigned_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_dms_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
