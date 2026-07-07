-- source: GIB.tq_gis.capitals_world  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'country')  AS country,
  JSONExtractString(if(op = 'd', before_data, after_data), 'capital')  AS capital,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'capitals_world'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
