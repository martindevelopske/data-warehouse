-- source: GIB.tq_gis.mpesa_paymnt_analysis_tbl  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_receipt_no') AS mpc_receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_details') AS mpc_details,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_transaction_status') AS mpc_transaction_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpc_paid_in') AS mpc_paid_in,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpc_withdrawn') AS mpc_withdrawn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_reason_type') AS mpc_reason_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_other_party_info') AS mpc_other_party_info,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpc_linked_trans_id') AS mpc_linked_trans_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_paymnt_analysis_tbl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
