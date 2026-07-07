-- source: GIB.tq_gis.gin_web_failed_quotations  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_fail_code') AS quot_fail_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_code') AS quot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_fail_count') AS quot_fail_count,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_failed_quotations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
