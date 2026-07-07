-- source: GIB.tq_gis.gin_related_classes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recl_scl_code') AS recl_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'recl_rel_scl_code') AS recl_rel_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_related_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
