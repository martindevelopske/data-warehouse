-- source: GIB.tq_gis.gin_towns  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'town_name') AS town_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'country_name') AS country_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'county')   AS county,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'entryno')   AS entryno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_towns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
