-- source: GIB.tq_gis.qrtz_fired_triggers_b  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qft_code')  AS qft_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qft_fired_time') AS qft_fired_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qft_state') AS qft_state,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qft_requests_recovery') AS qft_requests_recovery,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qft_qt_code') AS qft_qt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qrtz_fired_triggers_b'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
