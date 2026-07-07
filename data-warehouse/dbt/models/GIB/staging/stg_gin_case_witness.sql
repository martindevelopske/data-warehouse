-- source: GIB.tq_gis.gin_case_witness  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caw_code')  AS caw_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caw_gcc_code') AS caw_gcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'caw_ccw_code') AS caw_ccw_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_case_witness'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
