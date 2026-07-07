-- source: GIB.tq_gis.api_make_payments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amp_code')  AS amp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_ipayrefno') AS amp_ipayrefno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amp_amount') AS amp_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_sourceref') AS amp_sourceref,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_paid_by') AS amp_paid_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_request_id') AS amp_request_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_date') AS amp_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_result') AS amp_result,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_errmsg') AS amp_errmsg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_receiptno') AS amp_receiptno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'amp_batch_no') AS amp_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'amp_policyno') AS amp_policyno,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'api_make_payments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
