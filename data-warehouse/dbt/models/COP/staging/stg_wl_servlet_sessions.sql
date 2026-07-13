-- source: COP.tq_crm.wl_servlet_sessions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'WL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'wl_id')) AS wl_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_CONTEXT_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'WL_CONTEXT_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'wl_context_path')) AS wl_context_path,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_IS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'WL_IS_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'wl_is_new')) AS wl_is_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_CREATE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WL_CREATE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_create_time')) AS wl_create_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_IS_VALID'), JSONExtractString(if(op = 'd', before_data, after_data), 'WL_IS_VALID'), JSONExtractString(if(op = 'd', before_data, after_data), 'wl_is_valid')) AS wl_is_valid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_SESSION_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'WL_SESSION_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'wl_session_values')) AS wl_session_values,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_ACCESS_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WL_ACCESS_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_access_time')) AS wl_access_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WL_MAX_INACTIVE_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WL_MAX_INACTIVE_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wl_max_inactive_interval')) AS wl_max_inactive_interval,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'wl_servlet_sessions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
