-- source: GIB.tq_gis.gin_marine_bindings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbind_code') AS mbind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbind_binder') AS mbind_binder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbind_packaging') AS mbind_packaging,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mbind_category') AS mbind_category,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbind_ipu_code') AS mbind_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mbind_qr_code') AS mbind_qr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_marine_bindings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
