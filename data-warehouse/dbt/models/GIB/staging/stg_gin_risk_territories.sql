-- source: GIB.tq_gis.gin_risk_territories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grt_code')  AS grt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grt_terr_code') AS grt_terr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grt_ipu_code') AS grt_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_territories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
