-- source: GIB.tq_gis.temp_mpesa_statement  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tms_receipt_no') AS tms_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tms_time_stamp') AS tms_time_stamp,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tms_amount') AS tms_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tms_other_info') AS tms_other_info,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tms_acc_no') AS tms_acc_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tms_sender') AS tms_sender,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tms_phone_number') AS tms_phone_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_mpesa_statement'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
