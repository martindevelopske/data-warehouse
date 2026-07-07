-- source: GIB.tq_gis.select_options_per_field  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sopf_field_id') AS sopf_field_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sopf_select_option_id') AS sopf_select_option_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'select_options_per_field'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
