-- source: COP.tq_crm.qrtz_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_job_name')) AS qt_job_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_description')) AS qt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_NEXT_FIRE_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_NEXT_FIRE_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_next_fire_time')) AS qt_next_fire_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_PREV_FIRE_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_PREV_FIRE_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_prev_fire_time')) AS qt_prev_fire_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_START_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_START_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_start_time')) AS qt_start_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_END_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_END_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_end_time')) AS qt_end_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_code')) AS qt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_sys_code')) AS qt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_RECURRENCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_RECURRENCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_recurrence')) AS qt_recurrence,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_RECURRENCE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_RECURRENCE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_recurrence_type')) AS qt_recurrence_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_JOB_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_JOB_ASSIGNEE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_job_assignee')) AS qt_job_assignee,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_NOTIFIED_FAIL_USER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_NOTIFIED_FAIL_USER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_notified_fail_user')) AS qt_notified_fail_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_NOTIFIED_SUCC_USER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_NOTIFIED_SUCC_USER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_notified_succ_user')) AS qt_notified_succ_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_RECCURENCE_INTERVAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_RECCURENCE_INTERVAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_reccurence_interval')) AS qt_reccurence_interval,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_JOB_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_JOB_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_job_type')) AS qt_job_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_JOB_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_JOB_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_job_template')) AS qt_job_template,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_FAIL_NOTIFY_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_FAIL_NOTIFY_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_fail_notify_template')) AS qt_fail_notify_template,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_SUCC_NOTIFY_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_SUCC_NOTIFY_TEMPLATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_succ_notify_template')) AS qt_succ_notify_template,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_CRON_EXPRESSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_CRON_EXPRESSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_cron_expression')) AS qt_cron_expression,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_status')) AS qt_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_THRESHOLD_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'QT_THRESHOLD_VALUE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'qt_threshold_value')) AS qt_threshold_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'QT_THRESHOLD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'QT_THRESHOLD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'qt_threshold_type')) AS qt_threshold_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'qrtz_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
