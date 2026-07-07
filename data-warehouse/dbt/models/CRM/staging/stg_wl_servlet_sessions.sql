-- source: CRM.tq_crm.wl_servlet_sessions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'wl_id')    AS wl_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wl_context_path') AS wl_context_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wl_is_new') AS wl_is_new,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_create_time') AS wl_create_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wl_is_valid') AS wl_is_valid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wl_session_values') AS wl_session_values,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_access_time') AS wl_access_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_max_inactive_interval') AS wl_max_inactive_interval,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'wl_servlet_sessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
