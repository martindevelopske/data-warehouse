-- source: GIB.tq_gis.gin_cert_ordr_paymt_vouchers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_code') AS copv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_date') AS copv_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_cto_code') AS copv_cto_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_amount') AS copv_amount,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_prepared_by') AS copv_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_prepared_date') AS copv_prepared_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_paid') AS copv_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_amt_paid') AS copv_amt_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_payee') AS copv_payee,
  JSONExtractString(if(op = 'd', before_data, after_data), 'copv_remarks') AS copv_remarks,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_spr_code') AS copv_spr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_payable') AS copv_payable,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'copv_vat_amount') AS copv_vat_amount,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_ordr_paymt_vouchers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
