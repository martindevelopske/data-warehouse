-- source: GIB.tq_gis.gin_agent_products  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agp_code')  AS agp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agp_agn_code') AS agp_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agp_pro_code') AS agp_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_agent_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
