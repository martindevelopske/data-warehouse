-- source: GIB.tq_gis.tbl_drp_trun_test_2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tbl_drp_trun_test_2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
