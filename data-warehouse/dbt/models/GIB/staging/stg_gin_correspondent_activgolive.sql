-- source: GIB.tq_gis.gin_correspondent_activgolive  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cac_code')  AS cac_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cac_cor_code') AS cac_cor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cac_cra_code') AS cac_cra_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_correspondent_activgolive'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
