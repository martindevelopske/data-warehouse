-- source: COP.tq_crm.tqc_qrtz_cron_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name')) AS trigger_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group')) AS trigger_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRON_EXPRESSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRON_EXPRESSION'), JSONExtractString(if(op = 'd', before_data, after_data), 'cron_expression')) AS cron_expression,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TIME_ZONE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TIME_ZONE_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'time_zone_id')) AS time_zone_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_cron_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
