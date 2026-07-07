-- source: GIB.tq_gis.gin_notification_processes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_pro_code') AS not_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_pro_desc') AS not_pro_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_pro_module') AS not_pro_module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notification_processes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
