-- source: GIB.tq_gis.frontend_screens_register  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsr_id')    AS fsr_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_description') AS fsr_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_screen_fields') AS fsr_screen_fields,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_screen_name') AS fsr_screen_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_short_description') AS fsr_short_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'fsr_target_system') AS fsr_target_system,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_varies') AS fsr_varies,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fsr_applicable_level') AS fsr_applicable_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'frontend_screens_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
