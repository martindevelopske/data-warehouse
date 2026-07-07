-- source: GIB.tq_gis.qrtz_fired_triggers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'entry_id') AS entry_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name') AS trigger_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group') AS trigger_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'instance_name') AS instance_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fired_time') AS fired_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sched_time') AS sched_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority')  AS priority,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state')    AS state,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_name') AS job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_group') AS job_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'is_nonconcurrent') AS is_nonconcurrent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'requests_recovery') AS requests_recovery,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qrtz_fired_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
