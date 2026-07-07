-- source: GIB.tq_gis.gin_web_schedule  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gws_id')    AS gws_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gws_type') AS gws_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gws_type_code') AS gws_type_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_schedule'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
