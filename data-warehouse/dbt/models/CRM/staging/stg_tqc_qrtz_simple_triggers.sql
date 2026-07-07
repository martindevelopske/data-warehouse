-- source: CRM.tq_crm.tqc_qrtz_simple_triggers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name') AS trigger_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group') AS trigger_group,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeat_count') AS repeat_count,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeat_interval') AS repeat_interval,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'times_triggered') AS times_triggered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_qrtz_simple_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
