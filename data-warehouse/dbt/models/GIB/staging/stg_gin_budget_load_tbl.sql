-- source: GIB.tq_gis.gin_budget_load_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bltl_code') AS bltl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bltl_class_code') AS bltl_class_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bltl_year') AS bltl_year,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bltl_month') AS bltl_month,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bltl_month_char') AS bltl_month_char,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bltl_amount') AS bltl_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bltl_trnt_type') AS bltl_trnt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_budget_load_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
