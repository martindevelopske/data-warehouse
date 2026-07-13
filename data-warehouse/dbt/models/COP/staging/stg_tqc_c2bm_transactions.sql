-- source: COP.tq_crm.tqc_c2bm_transactions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'C2BM_TRANS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_code')) AS c2bm_trans_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_id')) AS c2bm_trans_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_type')) AS c2bm_trans_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_time')) AS c2bm_trans_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'C2BM_TRANS_AMT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_amt')) AS c2bm_trans_amt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_BUSSINES_SHT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_BUSSINES_SHT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_bussines_sht_code')) AS c2bm_trans_bussines_sht_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_BILLREF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_BILLREF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_billref_no')) AS c2bm_trans_billref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_INVOICE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_INVOICE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_invoice_no')) AS c2bm_trans_invoice_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_MSISDN'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_MSISDN'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_msisdn')) AS c2bm_trans_msisdn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_ORGACCOUNTBAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'C2BM_TRANS_ORGACCOUNTBAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_orgaccountbal')) AS c2bm_trans_orgaccountbal,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_VALIDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_VALIDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_validated')) AS c2bm_trans_validated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_CONFIRMED'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_CONFIRMED'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_confirmed')) AS c2bm_trans_confirmed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_FIRSTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_firstname')) AS c2bm_trans_kyc_firstname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_MIDDLENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_MIDDLENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_middlename')) AS c2bm_trans_kyc_middlename,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_LASTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_KYC_LASTNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_lastname')) AS c2bm_trans_kyc_lastname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'C2BM_TRANS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'C2BM_TRANS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_status')) AS c2bm_trans_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_c2bm_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
