-- source: GIB.tq_gis.reps1  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')  AS rpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code') AS rpt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name') AS rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description') AS rpt_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file') AS rpt_data_file,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'reps1'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
