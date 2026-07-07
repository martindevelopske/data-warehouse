-- source: GIB.tq_gis.api_web_documents_rec  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'powd_code') AS powd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'powd_name') AS powd_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'powd_document') AS powd_document,
  JSONExtractString(if(op = 'd', before_data, after_data), 'powd_file_type') AS powd_file_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'powd_document_type') AS powd_document_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'powd_batch_no') AS powd_batch_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_web_documents_rec'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
