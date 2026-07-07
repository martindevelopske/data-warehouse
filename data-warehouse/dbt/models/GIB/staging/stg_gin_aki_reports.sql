-- source: GIB.tq_gis.gin_aki_reports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'akrt_code') AS akrt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'akrt_report_name') AS akrt_report_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'akrt_appl_level') AS akrt_appl_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_aki_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
