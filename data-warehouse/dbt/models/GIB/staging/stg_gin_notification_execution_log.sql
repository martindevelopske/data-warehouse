-- source: GIB.tq_gis.gin_notification_execution_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_log_id') AS not_log_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_log_last_date') AS not_log_last_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_log_status') AS not_log_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notification_execution_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
