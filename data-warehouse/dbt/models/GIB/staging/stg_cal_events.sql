-- source: CRM.tq_crm.cal_events  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_id')   AS cal_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_summary') AS cal_summary,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_start_time') AS cal_start_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_end_time') AS cal_end_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_is_all_day_event') AS cal_is_all_day_event,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_location') AS cal_location,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_description') AS cal_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_category_id') AS cal_category_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_priority') AS cal_priority,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_community_id') AS cal_community_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_parent_event_id') AS cal_parent_event_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_is_recurring') AS cal_is_recurring,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_opt_attribute') AS cal_opt_attribute,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_opt_attribute1') AS cal_opt_attribute1,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_opt_attribute2') AS cal_opt_attribute2,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_create_date') AS cal_create_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_last_update_date') AS cal_last_update_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_create_user_name') AS cal_create_user_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cal_last_update_user_name') AS cal_last_update_user_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cal_version') AS cal_version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'cal_events'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
