-- source: GIB.tq_gis.mpesa_analysis_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'completion_time') AS completion_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'initiation_time') AS initiation_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'details')  AS details,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paid_in')   AS paid_in,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withdrawn') AS withdrawn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reason_type') AS reason_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'linked_transaction_id') AS linked_transaction_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_analysis_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
