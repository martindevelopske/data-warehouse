-- source: GIB.tq_gis.hte_gin_prem_rates_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grp_code')  AS grp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_col')  AS grp_col,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_column') AS grp_column,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_desc') AS grp_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_row')  AS grp_row,
  JSONExtractString(if(op = 'd', before_data, after_data), 'grp_type') AS grp_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_prem_rates_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
