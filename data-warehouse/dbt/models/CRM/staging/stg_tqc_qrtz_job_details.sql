-- source: CRM.tq_crm.tqc_qrtz_job_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_name') AS job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_group') AS job_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_class_name') AS job_class_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'is_durable') AS is_durable,
  JSONExtractString(if(op = 'd', before_data, after_data), 'is_nonconcurrent') AS is_nonconcurrent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'is_update_data') AS is_update_data,
  JSONExtractString(if(op = 'd', before_data, after_data), 'requests_recovery') AS requests_recovery,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_data') AS job_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_qrtz_job_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
