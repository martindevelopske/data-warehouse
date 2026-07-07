-- source: GIB.tq_gis.gin_group_prod_map_binders  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpmp_gsp_code') AS gpmp_gsp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gpmp_bind_code') AS gpmp_bind_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_group_prod_map_binders'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
