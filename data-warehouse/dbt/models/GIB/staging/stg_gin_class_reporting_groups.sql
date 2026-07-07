-- source: GIB.tq_gis.gin_class_reporting_groups  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crg_code')  AS crg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crg_desc') AS crg_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crg_app_level') AS crg_app_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_class_reporting_groups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
