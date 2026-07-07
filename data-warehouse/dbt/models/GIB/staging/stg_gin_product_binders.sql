-- source: GIB.tq_gis.gin_product_binders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pb_code')   AS pb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pb_pro_code') AS pb_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pb_bind_code') AS pb_bind_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_product_binders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
