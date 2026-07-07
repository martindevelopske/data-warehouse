-- source: GIB.tq_gis.act_ru_task_meter_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'assignee_hash_') AS assignee_hash_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_') AS timestamp_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_task_meter_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
