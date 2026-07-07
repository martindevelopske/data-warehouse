-- source: GIB.tq_gis.gin_qrtz_cron_triggers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name') AS trigger_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group') AS trigger_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cron_expression') AS cron_expression,
  JSONExtractString(if(op = 'd', before_data, after_data), 'time_zone_id') AS time_zone_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_qrtz_cron_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
