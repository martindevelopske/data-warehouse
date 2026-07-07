-- source: GIB.tq_gis.gin_court_case_defendants  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccd_code') AS gccd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccd_gcc_code') AS gccd_gcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccd_clnt_code') AS gccd_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccd_insured_remarks') AS gccd_insured_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gccd_cdr_code') AS gccd_cdr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccd_driver_remarks') AS gccd_driver_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccd_insured') AS gccd_insured,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccd_driver') AS gccd_driver,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gccd_defendant_name') AS gccd_defendant_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_case_defendants'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
