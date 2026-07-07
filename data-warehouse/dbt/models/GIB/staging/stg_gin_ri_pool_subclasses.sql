-- source: GIB.tq_gis.gin_ri_pool_subclasses  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rps_code')  AS rps_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rps_pta_code') AS rps_pta_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rps_scl_code') AS rps_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ri_pool_subclasses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
