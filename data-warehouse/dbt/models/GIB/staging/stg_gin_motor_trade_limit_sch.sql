-- source: GIB.tq_gis.gin_motor_trade_limit_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtl_code')  AS mtl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtl_ipu_code') AS mtl_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtl_limit_desc') AS mtl_limit_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtl_limit') AS mtl_limit,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_motor_trade_limit_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
