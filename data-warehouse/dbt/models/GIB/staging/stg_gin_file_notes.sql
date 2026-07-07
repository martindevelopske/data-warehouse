-- source: GIB.tq_gis.gin_file_notes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gfn_id')    AS gfn_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_title') AS gfn_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_content') AS gfn_content,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_priority') AS gfn_priority,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_gcs_code') AS gfn_gcs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gfn_gcj_code') AS gfn_gcj_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_page_type') AS gfn_page_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_created_by') AS gfn_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_created_date') AS gfn_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_modified_by') AS gfn_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_modified_date') AS gfn_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_status') AS gfn_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_approved_rejected_date') AS gfn_approved_rejected_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_approved_by') AS gfn_approved_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_approved_comment') AS gfn_approved_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_rejected_by') AS gfn_rejected_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gfn_reject_comment') AS gfn_reject_comment,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_file_notes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
