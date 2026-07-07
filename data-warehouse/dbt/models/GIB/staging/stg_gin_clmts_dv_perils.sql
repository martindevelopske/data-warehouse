-- source: GIB.tq_gis.gin_clmts_dv_perils  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdp_code')  AS cdp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdp_cmp_code') AS cdp_cmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clmts_dv_perils'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
