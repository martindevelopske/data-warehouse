-- source: GIB.tq_gis.gin_report_months  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rm_month_code') AS rm_month_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rm_month_name') AS rm_month_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_report_months'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
