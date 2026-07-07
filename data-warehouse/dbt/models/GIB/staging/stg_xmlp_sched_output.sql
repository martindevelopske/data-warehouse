-- source: GIB.tq_gis.xmlp_sched_output  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'deleted')  AS deleted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_updated') AS last_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created')  AS created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'document_data_available') AS document_data_available,
  JSONExtractString(if(op = 'd', before_data, after_data), 'document_data_compressed') AS document_data_compressed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'document_data_content_type') AS document_data_content_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'document_data') AS document_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xml_data_available') AS xml_data_available,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xml_data_compressed') AS xml_data_compressed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xml_data_content_type') AS xml_data_content_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'xml_data') AS xml_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message')  AS message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_detail') AS status_detail,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_id')    AS job_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'output_id') AS output_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'xmlp_sched_output'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
