-- source: GIB.tq_gis.gin_cert_order_rcpt_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_code') AS cord_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_cor_code') AS cord_cor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_ctot_code') AS cord_ctot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_cert_no_from') AS cord_cert_no_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_cert_no_to') AS cord_cert_no_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_cert_no') AS cord_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cord_remarks') AS cord_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_price') AS cord_price,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cord_amount') AS cord_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_order_rcpt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
