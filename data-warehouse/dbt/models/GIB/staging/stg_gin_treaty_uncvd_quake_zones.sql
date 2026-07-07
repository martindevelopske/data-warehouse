-- source: GIB.tq_gis.gin_treaty_uncvd_quake_zones  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tuqz_ta_code') AS tuqz_ta_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tuqz_ta_sht_desc') AS tuqz_ta_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tuqz_code') AS tuqz_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tuqz_as_code') AS tuqz_as_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tuqz_quz_code') AS tuqz_quz_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tuqz_quza_code') AS tuqz_quza_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaty_uncvd_quake_zones'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
