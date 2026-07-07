-- source: GIB.tq_gis.gin_quotations_ext  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_col_code') AS quot_col_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'quot_col_quot_code') AS quot_col_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_col_quot_no') AS quot_col_quot_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_col_desc') AS quot_col_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_col_value') AS quot_col_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_col_status') AS quot_col_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_multiprod_no') AS quot_multiprod_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'quot_multiprod_no_desc') AS quot_multiprod_no_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotations_ext'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
