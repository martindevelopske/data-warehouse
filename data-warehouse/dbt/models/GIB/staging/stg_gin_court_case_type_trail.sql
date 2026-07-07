-- source: GIB.tq_gis.gin_court_case_type_trail  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcctt_code') AS gcctt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcctt_gcc_code') AS gcctt_gcc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gcctt_gcct_code') AS gcctt_gcct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcctt_wef') AS gcctt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gcctt_wet') AS gcctt_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_court_case_type_trail'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
