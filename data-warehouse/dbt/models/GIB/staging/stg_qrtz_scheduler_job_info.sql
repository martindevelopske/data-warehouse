-- source: GIB.tq_gis.qrtz_scheduler_job_info  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_id')    AS job_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_name') AS job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_group') AS job_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_status') AS job_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_class') AS job_class,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cron_expression') AS cron_expression,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_description') AS job_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_interface_name') AS job_interface_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_repeat_time') AS job_repeat_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_cron_job') AS job_cron_job,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qrtz_scheduler_job_info'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
