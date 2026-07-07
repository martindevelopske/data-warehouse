-- source: GIB.tq_gis.gin_email_reports  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_code') AS emrpt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'emrpt_rpt_code') AS emrpt_rpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_desc') AS emrpt_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'emrpt_level') AS emrpt_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_email_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
