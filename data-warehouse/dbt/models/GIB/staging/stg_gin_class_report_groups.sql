-- source: GIB.tq_gis.gin_class_report_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clgs_code') AS clgs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clgs_description') AS clgs_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clgs_sht_desc') AS clgs_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_report_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
