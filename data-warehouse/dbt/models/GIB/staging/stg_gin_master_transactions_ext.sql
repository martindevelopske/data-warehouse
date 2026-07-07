-- source: GIB.tq_gis.gin_master_transactions_ext  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_col_ref_no') AS mtran_col_ref_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_col_mtran_no') AS mtran_col_mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_col_desc') AS mtran_col_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_col_value') AS mtran_col_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_col_code') AS mtran_col_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mtran_col_status') AS mtran_col_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_master_transactions_ext'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
