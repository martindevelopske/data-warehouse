-- source: GIB.tq_gis.tex_incoming_requests  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_id')     AS ic_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_request_number') AS ic_request_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_request_type') AS ic_request_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ic_relationship_id') AS ic_relationship_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_request_date') AS ic_request_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_succeeded') AS ic_succeeded,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_request_body') AS ic_request_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ic_response_body') AS ic_response_body,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_incoming_requests'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
