-- source: CRM.tq_crm.qrtz_triggers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_job_name') AS qt_job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_description') AS qt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_next_fire_time') AS qt_next_fire_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_prev_fire_time') AS qt_prev_fire_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_start_time') AS qt_start_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_end_time') AS qt_end_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_code')   AS qt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_sys_code') AS qt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_recurrence') AS qt_recurrence,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_recurrence_type') AS qt_recurrence_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_job_assignee') AS qt_job_assignee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_notified_fail_user') AS qt_notified_fail_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_notified_succ_user') AS qt_notified_succ_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_reccurence_interval') AS qt_reccurence_interval,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_job_type') AS qt_job_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_job_template') AS qt_job_template,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_fail_notify_template') AS qt_fail_notify_template,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_succ_notify_template') AS qt_succ_notify_template,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_cron_expression') AS qt_cron_expression,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_status') AS qt_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_threshold_value') AS qt_threshold_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_threshold_type') AS qt_threshold_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'qrtz_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
