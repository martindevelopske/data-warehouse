-- source: GIB.tq_gis.modules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mod_code')  AS mod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_type') AS mod_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_name') AS mod_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_desc') AS mod_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mod_menu_parent_name') AS mod_menu_parent_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
