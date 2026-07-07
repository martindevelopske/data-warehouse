-- source: GIB.tq_gis.safaricom_transaction_status_callbacks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_id') AS transaction_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'conversation_id') AS conversation_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'originator_conversation_id') AS originator_conversation_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'result_type') AS result_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'result_code') AS result_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'result_desc') AS result_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'debit_party_name') AS debit_party_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'debit_account_type') AS debit_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'credit_party_name') AS credit_party_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'credit_party_charges') AS credit_party_charges,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'initiated_time') AS initiated_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'finalised_time') AS finalised_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amount')    AS amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_reason') AS transaction_reason,
  JSONExtractString(if(op = 'd', before_data, after_data), 'reason_type') AS reason_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_status') AS transaction_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'receipt_no') AS receipt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occasion') AS occasion,
  JSONExtractString(if(op = 'd', before_data, after_data), 'raw_body') AS raw_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'received_at') AS received_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'safaricom_transaction_status_callbacks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
