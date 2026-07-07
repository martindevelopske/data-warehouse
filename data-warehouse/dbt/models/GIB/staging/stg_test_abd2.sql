-- source: GIB.tq_gis.test_abd2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'address')  AS address,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_abd2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
