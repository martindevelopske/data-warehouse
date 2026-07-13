-- source: COP.tq_crm.tqc_qrtz_job_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_name')) AS job_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_group')) AS job_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'description')) AS description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_CLASS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_CLASS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_class_name')) AS job_class_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IS_DURABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'IS_DURABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'is_durable')) AS is_durable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IS_NONCONCURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'IS_NONCONCURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'is_nonconcurrent')) AS is_nonconcurrent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IS_UPDATE_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'IS_UPDATE_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'is_update_data')) AS is_update_data,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REQUESTS_RECOVERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'REQUESTS_RECOVERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'requests_recovery')) AS requests_recovery,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_data')) AS job_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_job_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
