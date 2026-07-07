-- source: GIB.tq_gis.print_user_dept  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'dept_name') AS dept_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dept_usercd') AS dept_usercd,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'print_user_dept'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
