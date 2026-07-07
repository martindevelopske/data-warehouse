-- source: GIB.tq_gis.gin_cert_type_order_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_code') AS ctot_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_ct_code') AS ctot_ct_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_cto_code') AS ctot_cto_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_rownum') AS ctot_rownum,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_cert_no') AS ctot_cert_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_amount') AS ctot_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctot_status') AS ctot_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctot_date') AS ctot_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctot_date_receipt') AS ctot_date_receipt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_cert_no_from') AS ctot_cert_no_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_cert_no_to') AS ctot_cert_no_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctot_recieved_by') AS ctot_recieved_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctot_price') AS ctot_price,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_type_order_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
