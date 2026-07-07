-- source: GIB.tq_gis.test_tbl33  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'item')     AS item,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sum_insured') AS sum_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_tbl33'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
