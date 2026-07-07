-- source: CRM.tq_crm.tqc_c2bm_transactions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_code') AS c2bm_trans_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_id') AS c2bm_trans_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_type') AS c2bm_trans_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_time') AS c2bm_trans_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_amt') AS c2bm_trans_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_bussines_sht_code') AS c2bm_trans_bussines_sht_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_billref_no') AS c2bm_trans_billref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_invoice_no') AS c2bm_trans_invoice_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_msisdn') AS c2bm_trans_msisdn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'c2bm_trans_orgaccountbal') AS c2bm_trans_orgaccountbal,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_validated') AS c2bm_trans_validated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_confirmed') AS c2bm_trans_confirmed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_firstname') AS c2bm_trans_kyc_firstname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_middlename') AS c2bm_trans_kyc_middlename,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_kyc_lastname') AS c2bm_trans_kyc_lastname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'c2bm_trans_status') AS c2bm_trans_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_c2bm_transactions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
