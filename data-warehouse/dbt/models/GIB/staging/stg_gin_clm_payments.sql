-- source: GIB.tq_gis.gin_clm_payments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpmt_code') AS cpmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_payee_name') AS cpmt_payee_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpmt_paid_amt') AS cpmt_paid_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_date_paid') AS cpmt_date_paid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_cheque_no') AS cpmt_cheque_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_cheque_dt') AS cpmt_cheque_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_drawee_bnk') AS cpmt_drawee_bnk,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpmt_acpr_code') AS cpmt_acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_acpr_sht_desc') AS cpmt_acpr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_payment_type') AS cpmt_payment_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_cmb_claim_no') AS cpmt_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cpmt_claimant_corr_payment') AS cpmt_claimant_corr_payment,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpmt_cpv_voucher_no') AS cpmt_cpv_voucher_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_clm_payments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
