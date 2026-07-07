-- source: GIB.tq_gis.hte_gin_road_conditions  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdc_code')  AS rdc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdc_organization_code') AS rdc_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdc_descn') AS rdc_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdc_sht_desc') AS rdc_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_road_conditions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
