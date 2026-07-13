-- source: GIB.tq_gis.hte_select_options  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'so_id')     AS so_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'so_enabled') AS so_enabled,
  JSONExtractString(if(op = 'd', before_data, after_data), 'so_hidden') AS so_hidden,
  JSONExtractString(if(op = 'd', before_data, after_data), 'so_selected') AS so_selected,
  JSONExtractString(if(op = 'd', before_data, after_data), 'so_text')  AS so_text,
  JSONExtractString(if(op = 'd', before_data, after_data), 'so_value') AS so_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_select_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
