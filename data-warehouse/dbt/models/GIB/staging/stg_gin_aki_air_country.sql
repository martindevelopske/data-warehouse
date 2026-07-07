-- source: GIB.tq_gis.gin_aki_air_country  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'aac_id')    AS aac_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'aac_name') AS aac_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aki_air_country'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
