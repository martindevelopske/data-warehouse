-- source: GIB.tq_gis.gin_mpesa_statmnt_upload  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_receipt_no') AS mps_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_completion_time') AS mps_completion_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_initiation_time') AS mps_initiation_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_details') AS mps_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_transaction_status') AS mps_transaction_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_paid_in') AS mps_paid_in,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_withdrawn') AS mps_withdrawn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mps_balance') AS mps_balance,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_balance_confirmed') AS mps_balance_confirmed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_reason_type') AS mps_reason_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_other_party_info') AS mps_other_party_info,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_linked_transaction_id') AS mps_linked_transaction_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mps_acc_no') AS mps_acc_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_mpesa_statmnt_upload'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
