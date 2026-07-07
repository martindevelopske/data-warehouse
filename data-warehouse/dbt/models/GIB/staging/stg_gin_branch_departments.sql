-- source: GIB.tq_gis.gin_branch_departments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bd_brn_code') AS bd_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_dept_code') AS bd_dept_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bd_head')  AS bd_head,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_branch_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
