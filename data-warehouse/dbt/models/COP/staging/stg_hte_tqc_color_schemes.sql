-- source: COP.tq_crm.hte_tqc_color_schemes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COL_SCHEME_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'COL_SCHEME_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'col_scheme_code')) AS col_scheme_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COL_SCHEME_COLORS'), JSONExtractString(if(op = 'd', before_data, after_data), 'COL_SCHEME_COLORS'), JSONExtractString(if(op = 'd', before_data, after_data), 'col_scheme_colors')) AS col_scheme_colors,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COL_SCHEME_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'COL_SCHEME_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'col_scheme_name')) AS col_scheme_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_color_schemes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
