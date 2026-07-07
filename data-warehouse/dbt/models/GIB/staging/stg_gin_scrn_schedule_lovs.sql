-- source: GIB.tq_gis.gin_scrn_schedule_lovs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gssl_code') AS gssl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gssl_dsl_code') AS gssl_dsl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gssl_query') AS gssl_query,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gssl_ref_col') AS gssl_ref_col,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_scrn_schedule_lovs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
