-- source: GIB.tq_gis.gin_quake_zones  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quz_code')  AS quz_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quz_sht_desc') AS quz_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quz_name') AS quz_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quz_areas_covered') AS quz_areas_covered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quake_zones'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
