-- source: GIB.tq_gis.gin_screen_data_sets  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dst_code')  AS dst_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dst_scr_code') AS dst_scr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dst_name') AS dst_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dst_levels') AS dst_levels,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_screen_data_sets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
