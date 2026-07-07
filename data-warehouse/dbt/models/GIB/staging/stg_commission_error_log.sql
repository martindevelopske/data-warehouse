-- source: GIB.tq_gis.commission_error_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_code')  AS cel_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_mtran_cr_no') AS cel_mtran_cr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_mtran_dr_no') AS cel_mtran_dr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_cop_code') AS cel_cop_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_copdt_code') AS cel_copdt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cel_copdt_trans_no') AS cel_copdt_trans_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cel_date') AS cel_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cel_user') AS cel_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cel_errmsg') AS cel_errmsg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'commission_error_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
