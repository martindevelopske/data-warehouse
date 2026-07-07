-- source: GIB.tq_gis.test_tmp_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'item_no')   AS item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sum_insured') AS sum_insured,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'maximum_limit_per_event') AS maximum_limit_per_event,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_tmp_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
