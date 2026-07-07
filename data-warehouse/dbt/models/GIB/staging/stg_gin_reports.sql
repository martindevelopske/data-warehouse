-- source: GIB.tq_gis.gin_reports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_module') AS rpt_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_title') AS rpt_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_parameters') AS rpt_parameters,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_status') AS rpt_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
