-- source: GIB.tq_gis.gin_screen_help  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsh_screen_code') AS gsh_screen_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsh_level') AS gsh_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsh_help_content') AS gsh_help_content,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_screen_help'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
