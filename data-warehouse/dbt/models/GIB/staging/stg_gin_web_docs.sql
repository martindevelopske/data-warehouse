-- source: GIB.tq_gis.gin_web_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qwd_code')  AS qwd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_sys_module') AS qwd_sys_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_doc_name') AS qwd_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_doc_desc') AS qwd_doc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_date_added') AS qwd_date_added,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qwd_rdoc_id') AS qwd_rdoc_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qwd_quot_code') AS qwd_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qwd_web_claim_no') AS qwd_web_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_doc_url') AS qwd_doc_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qwd_added_by') AS qwd_added_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
