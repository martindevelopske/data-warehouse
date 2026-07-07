-- source: GIB.tq_gis.hte_gin_screen_dst_level  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsl_code')  AS dsl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsl_level_no') AS dsl_level_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dsl_screen_id') AS dsl_screen_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsl_level_name') AS dsl_level_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsl_table_fk_seq') AS dsl_table_fk_seq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsl_table_name') AS dsl_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsl_table_prefix') AS dsl_table_prefix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dsl_tbl_lvl_qry') AS dsl_tbl_lvl_qry,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_screen_dst_level'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
