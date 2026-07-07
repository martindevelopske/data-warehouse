-- source: GIB.tq_gis.gin_quake_zone_areas  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quza_code') AS quza_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quza_sht_desc') AS quza_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quza_name') AS quza_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quza_quz_code') AS quza_quz_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quza_twn_code') AS quza_twn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quake_zone_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
