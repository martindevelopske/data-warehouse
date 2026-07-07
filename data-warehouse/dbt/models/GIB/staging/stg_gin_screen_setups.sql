-- source: GIB.tq_gis.gin_screen_setups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_code')  AS scr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_name') AS scr_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_data_sets') AS scr_data_sets,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_type') AS scr_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_screen_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
