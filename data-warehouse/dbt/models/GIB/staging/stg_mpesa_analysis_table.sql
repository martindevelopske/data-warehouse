-- source: GIB.tq_gis.mpesa_analysis_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_receipt_no') AS mat_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_completion_time') AS mat_completion_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_details') AS mat_details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_paid_in') AS mat_paid_in,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_withdrawn') AS mat_withdrawn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mat_balance') AS mat_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mat_reason_type') AS mat_reason_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_analysis_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
