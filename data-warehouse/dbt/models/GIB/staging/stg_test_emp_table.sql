-- source: GIB.tq_gis.test_emp_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'noq')       AS noq,
  JSONExtractString(if(op = 'd', before_data, after_data), 'beneficiary') AS beneficiary,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'test_emp_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
