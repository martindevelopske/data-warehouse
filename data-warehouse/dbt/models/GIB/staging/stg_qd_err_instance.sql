-- source: GIB.tq_gis.qd_err_instance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'error_id')  AS error_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_stack') AS error_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'call_stack') AS call_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message')  AS message,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'system_error_code') AS system_error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'system_error_message') AS system_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'environment_info') AS environment_info,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_on') AS created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_on') AS changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_by') AS changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qd_err_instance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
