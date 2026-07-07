-- source: GIB.tq_gis.tex_schedules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awrd_code') AS awrd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awrd_brk_id') AS awrd_brk_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awrd_column_names') AS awrd_column_names,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awrd_column_values') AS awrd_column_values,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'awrd_ipu_code') AS awrd_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awrd_table_name') AS awrd_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awrd_table_prefix') AS awrd_table_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'awrd_table_seq') AS awrd_table_seq,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_schedules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
