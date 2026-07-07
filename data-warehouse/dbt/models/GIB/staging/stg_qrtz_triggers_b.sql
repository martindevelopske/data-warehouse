-- source: GIB.tq_gis.qrtz_triggers_b  topic: GIB_tq_gis_reference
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
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_job_template') AS qt_job_template,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_fail_notify_template') AS qt_fail_notify_template,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_succ_notify_template') AS qt_succ_notify_template,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qt_status') AS qt_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qrtz_triggers_b'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
