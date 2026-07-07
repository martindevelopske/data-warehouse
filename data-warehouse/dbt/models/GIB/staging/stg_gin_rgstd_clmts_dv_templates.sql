-- source: GIB.tq_gis.gin_rgstd_clmts_dv_templates  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcdt_code') AS rcdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rcdt_rgcld_code') AS rcdt_rgcld_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rcdt_template') AS rcdt_template,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_rgstd_clmts_dv_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
