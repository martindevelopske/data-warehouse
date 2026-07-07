-- source: GIB.tq_gis.api_error_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_request_id') AS eer_request_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eer_error_code') AS eer_error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_error_message') AS eer_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_backtrace') AS eer_backtrace,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_callstack') AS eer_callstack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_created_on') AS eer_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_created_by') AS eer_created_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eer_code')  AS eer_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eer_level') AS eer_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eer_debug_msg') AS eer_debug_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_error_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
