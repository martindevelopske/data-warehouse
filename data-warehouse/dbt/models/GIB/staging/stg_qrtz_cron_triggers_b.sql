-- source: GIB.tq_gis.qrtz_cron_triggers_b  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'qct_code') AS qct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qct_qt_code') AS qct_qt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qct_cron_expression') AS qct_cron_expression,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qct_time_zone') AS qct_time_zone,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qrtz_cron_triggers_b'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
