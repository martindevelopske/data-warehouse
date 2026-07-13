-- source: COP.tq_crm.cal_events  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_id')) AS cal_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_SUMMARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_SUMMARY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_summary')) AS cal_summary,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_START_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_START_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_start_time')) AS cal_start_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_END_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_END_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_end_time')) AS cal_end_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_IS_ALL_DAY_EVENT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CAL_IS_ALL_DAY_EVENT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_is_all_day_event')) AS cal_is_all_day_event,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_location')) AS cal_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_description')) AS cal_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_CATEGORY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_CATEGORY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_category_id')) AS cal_category_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CAL_PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_priority')) AS cal_priority,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_COMMUNITY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_COMMUNITY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_community_id')) AS cal_community_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_PARENT_EVENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_PARENT_EVENT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_parent_event_id')) AS cal_parent_event_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_IS_RECURRING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CAL_IS_RECURRING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_is_recurring')) AS cal_is_recurring,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_opt_attribute')) AS cal_opt_attribute,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE1'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_opt_attribute1')) AS cal_opt_attribute1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_OPT_ATTRIBUTE2'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_opt_attribute2')) AS cal_opt_attribute2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_CREATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_CREATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_create_date')) AS cal_create_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_LAST_UPDATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_LAST_UPDATE_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_last_update_date')) AS cal_last_update_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_CREATE_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_CREATE_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_create_user_name')) AS cal_create_user_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_LAST_UPDATE_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CAL_LAST_UPDATE_USER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cal_last_update_user_name')) AS cal_last_update_user_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CAL_VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CAL_VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_version')) AS cal_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'cal_events'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
