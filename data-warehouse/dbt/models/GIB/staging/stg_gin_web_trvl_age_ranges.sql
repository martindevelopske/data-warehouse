-- source: GIB.tq_gis.gin_web_trvl_age_ranges  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtar_code') AS wtar_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtar_name') AS wtar_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtar_alb_from') AS wtar_alb_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtar_alb_to') AS wtar_alb_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wtar_label') AS wtar_label,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtar_order') AS wtar_order,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_trvl_age_ranges'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
