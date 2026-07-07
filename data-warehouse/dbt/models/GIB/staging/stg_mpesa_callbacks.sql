-- source: GIB.tq_gis.mpesa_callbacks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'checkout_request_id') AS checkout_request_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'result_code') AS result_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'result_desc') AS result_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'callback_metadata') AS callback_metadata,
  JSONExtractString(if(op = 'd', before_data, after_data), 'raw_body') AS raw_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_at') AS created_at,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mpesa_amount') AS mpesa_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpesa_ref_no') AS mpesa_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mpesa_phone_number') AS mpesa_phone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'transaction_ref_no') AS transaction_ref_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'mpesa_callbacks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
