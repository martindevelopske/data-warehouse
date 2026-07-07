-- source: GIB.tq_gis.gin_cert_order_received  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_code')  AS cor_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_date') AS cor_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_rcpt_no') AS cor_rcpt_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_rcpt_date') AS cor_rcpt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cor_cto_code') AS cor_cto_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_rcpt_by') AS cor_rcpt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_remarks') AS cor_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_authorized') AS cor_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_authorized_date') AS cor_authorized_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cor_authorized_by') AS cor_authorized_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_order_received'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
