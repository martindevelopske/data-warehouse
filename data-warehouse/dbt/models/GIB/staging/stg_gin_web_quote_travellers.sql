-- source: GIB.tq_gis.gin_web_quote_travellers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtrvl_code') AS gtrvl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qtrvl_quot_code') AS qtrvl_quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qtrvl_qp_code') AS qtrvl_qp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qtrvl_age_range') AS qtrvl_age_range,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qtrvl_gs_code') AS qtrvl_gs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qtrvl_count') AS qtrvl_count,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_quote_travellers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
