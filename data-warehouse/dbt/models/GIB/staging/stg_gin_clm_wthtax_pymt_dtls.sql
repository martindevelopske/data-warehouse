-- source: GIB.tq_gis.gin_clm_wthtax_pymt_dtls  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_code') AS withtpdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_date') AS withtpdt_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_amt') AS withtpdt_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_paid') AS withtpdt_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_paid_chq_date') AS withtpdt_paid_chq_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_paid_chq_no') AS withtpdt_paid_chq_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_paid_vchr_no') AS withtpdt_paid_vchr_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_brn_code') AS withtpdt_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_prepared_by') AS withtpdt_prepared_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_authorized') AS withtpdt_authorized,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_authorized_by') AS withtpdt_authorized_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_authorize_date') AS withtpdt_authorize_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'withtpdt_payee') AS withtpdt_payee,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_cur_code') AS withtpdt_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_chq_amt') AS withtpdt_chq_amt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_apco_cor_code') AS withtpdt_apco_cor_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_voucher_no') AS withtpdt_voucher_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'withtpdt_scl_code') AS withtpdt_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_wthtax_pymt_dtls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
